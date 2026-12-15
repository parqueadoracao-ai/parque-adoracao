# Acrescenta as regras do app do músico (arquivos .github/scripts/regras-novas-*.json):
# su = Sugerir música, sh = Compartilhar cifra (2.5); nt = aparelhos que recebem avisos do DM (2.6)
# nas regras do Realtime Database, SEM mexer nas outras (Liturgia, g, av, cf...).
# Usa a conta de serviço que já existe no GitHub (segredo FIREBASE_SERVICE_ACCOUNT).
import glob, json, os, sys, requests
from google.oauth2 import service_account
from google.auth.transport.requests import Request
URL = 'https://cifras-worship-pro-default-rtdb.firebaseio.com/.settings/rules.json'
cred = service_account.Credentials.from_service_account_info(json.loads(os.environ['SA']), scopes=[
    'https://www.googleapis.com/auth/firebase.database', 'https://www.googleapis.com/auth/userinfo.email'])
cred.refresh(Request())
H = {'Authorization': 'Bearer ' + cred.token}
r = requests.get(URL, headers=H, timeout=30)
print('Ler regras:', r.status_code)
if r.status_code != 200:
    print(r.text[:500]); sys.exit(1)
open('regras-antes.json', 'w').write(r.text)
try:
    atual = json.loads(r.text)
except Exception as e:
    print('As regras atuais têm comentários ou formato que não sei ler com segurança. Nada foi mudado.', e); sys.exit(1)
novas = {}
for f in sorted(glob.glob('.github/scripts/regras-novas-*.json')):
    novas.update(json.load(open(f)))
print('Nós novos/conferidos:', list(novas))
regras = atual.setdefault('rules', {})
if all(regras.get(k) == v for k, v in novas.items()):
    print('As regras', list(novas), 'já estão iguais. Nada a fazer.'); sys.exit(0)
print('Nós que já existiam (ficam como estão):', [k for k in regras if k not in novas])
regras.update(novas)
r = requests.put(URL, headers=H, data=json.dumps(atual), timeout=30)
print('Gravar regras:', r.status_code, r.text[:300])
if r.status_code != 200: sys.exit(1)
r = requests.get(URL, headers=H, timeout=30)
open('regras-depois.json', 'w').write(r.text)
ok = all(json.loads(r.text)['rules'].get(k) == v for k, v in novas.items())
print('Conferido:', 'OK' if ok else 'DIFERENTE'); sys.exit(0 if ok else 1)
