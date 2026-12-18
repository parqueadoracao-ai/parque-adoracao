# Acrescenta as regras do app do músico (arquivos .github/scripts/regras-novas-*.json):
# su = Sugerir música, sh = Compartilhar cifra (2.5); nt = aparelhos que recebem avisos do DM (2.6);
# dm = e-mails dos DMs de cada grupo (grupos com DM próprio, 12/2026).
# Também troca, em g, av e cf, a regra "só o e-mail do Edson" por "o Edson OU um DM de dm/<código>".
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
# Regra antiga (só o DM do Parque) e a nova (o Edson OU um e-mail de dm/<código>).
SO_EDSON = "auth != null && auth.token.email === 'edson4krn@gmail.com' && auth.token.email_verified === true"
COM_DM = ("auth != null && auth.token.email_verified === true && (auth.token.email === 'edson4krn@gmail.com' || "
          "root.child('dm').child($code).child(auth.token.email.toLowerCase().replace('.', ',')).val() === true)")
def trocar(no):
    if isinstance(no, dict): return {k: trocar(v) for k, v in no.items()}
    return COM_DM if no == SO_EDSON else no
antes = json.dumps(regras, sort_keys=True)
for k in ('g', 'av', 'cf'):
    if k in regras:
        filhos = [c for c in regras[k] if c.startswith('$')]
        if filhos != ['$code']:
            print('O nó', k, 'não usa $code como esperado:', filhos, '- nada foi mudado.'); sys.exit(1)
        regras[k] = trocar(regras[k])
regras.update(novas)
if json.dumps(regras, sort_keys=True) == antes:
    print('As regras já estão iguais. Nada a fazer.'); sys.exit(0)
print('Nós que já existiam (ficam como estão):', [k for k in regras if k not in novas and k not in ('g', 'av', 'cf')])
r = requests.put(URL, headers=H, data=json.dumps(atual), timeout=30)
print('Gravar regras:', r.status_code, r.text[:300])
if r.status_code != 200: sys.exit(1)
r = requests.get(URL, headers=H, timeout=30)
open('regras-depois.json', 'w').write(r.text)
ok = json.dumps(json.loads(r.text)['rules'], sort_keys=True) == json.dumps(regras, sort_keys=True)
print('Conferido:', 'OK' if ok else 'DIFERENTE'); sys.exit(0 if ok else 1)
