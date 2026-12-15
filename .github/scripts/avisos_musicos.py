# "Carteiro" dos avisos do DM (app do músico 2.6 + Editor 2.9).
# Roda no GitHub a cada ~5 minutos. Para cada grupo, se há mensagem do DM em g/<código>/msg
# que ainda não foi avisada (sem "pz"), manda uma notificação a cada aparelho de nt/<código>
# pelo Firebase Cloud Messaging e grava pz = quantos aparelhos receberam.
# Aparelhos que não existem mais são apagados de nt/. Só existe uma mensagem por vez.
import json, os, time, requests
from google.oauth2 import service_account
from google.auth.transport.requests import Request

DB = 'https://cifras-worship-pro-default-rtdb.firebaseio.com'
FCM = 'https://fcm.googleapis.com/v1/projects/cifras-worship-pro/messages:send'
cred = service_account.Credentials.from_service_account_info(json.loads(os.environ['SA']), scopes=[
    'https://www.googleapis.com/auth/firebase.database', 'https://www.googleapis.com/auth/userinfo.email',
    'https://www.googleapis.com/auth/firebase.messaging'])
cred.refresh(Request())
H = {'Authorization': 'Bearer ' + cred.token}

def db(method, path, **kw):
    r = requests.request(method, DB + path + '.json', headers=H, timeout=30, **kw)
    r.raise_for_status()
    return r.json()

def rodar():
  codigos = db('GET', '/g', params={'shallow': 'true'}) or {}
  for c in codigos:
      msg = db('GET', f'/g/{c}/msg')
      if not isinstance(msg, dict) or not msg.get('t') or msg.get('pz') is not None:
          continue
      if time.time() * 1000 - (msg.get('d') or 0) > 24 * 3600 * 1000:
          print(c[:2] + '…: mensagem com mais de 24 h, sem aviso.')
          continue
      aparelhos = db('GET', f'/nt/{c}') or {}
      corpo = msg['t'] if len(msg['t']) <= 180 else msg['t'][:177] + '…'
      ok = 0
      for k, a in aparelhos.items():
          tok = (a or {}).get('t')
          if 'github.io' in str((a or {}).get('o', '')):
              db('DELETE', f'/nt/{c}/{k}')  # aparelho da cópia de teste (já apagada)
              print('  aparelho da cópia de teste apagado de nt.')
              continue
          if not tok:
              continue
          r = requests.post(FCM, headers=H, timeout=30, json={'message': {
              'token': tok,
              'data': {'title': '📨 Mensagem do DM', 'body': corpo, 'id': str(msg.get('id', ''))},
              'webpush': {'headers': {'Urgency': 'high', 'TTL': '86400', 'Topic': 'msgdm'}}}})
          if r.ok:
              ok += 1
          else:
              erro = r.text[:300]
              print('Falhou um aparelho:', r.status_code, erro)
              if r.status_code == 404 or 'UNREGISTERED' in erro or ('INVALID_ARGUMENT' in erro and 'token' in erro.lower()):
                  db('DELETE', f'/nt/{c}/{k}')
                  print('  aparelho apagado de nt (não existe mais).')
              elif r.status_code in (401, 403):
                  print('Sem permissão para enviar avisos (o serviço Cloud Messaging pode estar desligado). Nada marcado; tenta de novo na próxima rodada.')
                  return
      # só marca se a mensagem não mudou enquanto enviávamos
      agora = db('GET', f'/g/{c}/msg')
      if isinstance(agora, dict) and agora.get('id') == msg.get('id'):
          db('PATCH', f'/g/{c}/msg', json={'pz': ok})
      print(f'{c[:2]}…: aviso enviado a {ok} de {len(aparelhos)} aparelho(s).')
if os.environ.get('TESTE') == 'true':
    # só confere se o serviço de avisos está ligado (manda para um aparelho falso)
    r = requests.post(FCM, headers=H, timeout=30, json={'message': {'token': 'aparelho-falso-de-teste', 'data': {'x': '1'}}})
    print('Teste do Cloud Messaging:', r.status_code, r.text[:400])
    print('=> LIGADO (o erro de aparelho falso é esperado)' if r.status_code in (400, 404) and 'SERVICE_DISABLED' not in r.text else '=> PROBLEMA')
    raise SystemExit(0)
try:
    rodar()
except Exception as e:
    print('ERRO (a ação não falha para não mandar e-mail a cada 5 min):', repr(e)[:500])
print('Fim.')
