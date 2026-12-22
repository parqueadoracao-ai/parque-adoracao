// "Carteiro rápido" dos avisos do DM (Cifras Worship Pro).
// Roda no Google Apps Script, na conta Google dona do projeto do Firebase. Não tem chave nem senha aqui.
// O Editor chama este endereço logo depois de gravar a mensagem; o carteiro confere g/<código>/msg
// e manda a notificação aos aparelhos de nt/<código>. Faz o mesmo que .github/scripts/avisos_musicos.py (reserva).
const DB = 'https://cifras-worship-pro-default-rtdb.firebaseio.com';
const PROJETO = 'cifras-worship-pro';
const FCM = 'https://fcm.googleapis.com/v1/projects/' + PROJETO + '/messages:send';

// Rode esta função UMA vez: pede a autorização, testa tudo e liga a conferência a cada 5 minutos.
function ligar() {
  bd('get', '/nt', null, '?shallow=true');
  const r = fcm({ token: 'aparelho-falso-de-teste', data: { x: '1' } });
  if (r.codigo === 401 || r.codigo === 403) throw new Error('O Firebase não deixou enviar: ' + r.texto.slice(0, 400));
  ScriptApp.getProjectTriggers().forEach(t => { if (t.getHandlerFunction() === 'avisar') ScriptApp.deleteTrigger(t); });
  ScriptApp.newTrigger('avisar').timeBased().everyMinutes(5).create();
  console.log('TUDO CERTO: o carteiro está ligado.');
}

function doPost() { return responder(); }
function doGet() { return responder(); }
function responder() {
  let t = 'ok';
  try { avisar(); } catch (e) { console.error(e); t = 'erro'; }
  return ContentService.createTextOutput(t);
}

function avisar() {
  const trava = LockService.getScriptLock();
  if (!trava.tryLock(20000)) return;
  try {
    Object.keys(bd('get', '/g', null, '?shallow=true') || {}).forEach(c => {
      try { grupo(encodeURIComponent(c)); } catch (e) { console.error(e); }
    });
  } finally { trava.releaseLock(); }
}

function grupo(c) {
  const msg = bd('get', '/g/' + c + '/msg');
  if (!msg || !msg.t || msg.pz != null) return;
  if (Date.now() - (msg.d || 0) > 24 * 3600 * 1000) return;
  const aparelhos = bd('get', '/nt/' + c) || {};
  const corpo = msg.t.length <= 180 ? msg.t : msg.t.slice(0, 177) + '…';
  let ok = 0;
  Object.keys(aparelhos).forEach(k => {
    const token = (aparelhos[k] || {}).t;
    if (!token) return;
    const r = fcm({
      token: token,
      data: { title: '📨 Mensagem do DM', body: corpo, id: String(msg.id || '') },
      webpush: { headers: { Urgency: 'high', TTL: '86400', Topic: 'msgdm' } }
    });
    if (r.codigo === 200) { ok++; return; }
    if (r.codigo === 401 || r.codigo === 403) throw new Error('Sem permissão para enviar: ' + r.texto.slice(0, 300));
    if (r.codigo === 404 || r.texto.indexOf('UNREGISTERED') >= 0) bd('delete', '/nt/' + c + '/' + k); // aparelho não existe mais
    console.log('Falhou um aparelho: ' + r.codigo);
  });
  const agora = bd('get', '/g/' + c + '/msg'); // só marca se a mensagem não mudou enquanto enviava
  if (agora && agora.id === msg.id) bd('patch', '/g/' + c + '/msg', { pz: ok });
  console.log('Aviso enviado a ' + ok + ' de ' + Object.keys(aparelhos).length + ' aparelho(s).');
}

function cabecalho() { return { Authorization: 'Bearer ' + ScriptApp.getOAuthToken() }; }
function bd(metodo, caminho, dados, consulta) {
  const o = { method: metodo, headers: cabecalho(), muteHttpExceptions: true };
  if (dados) { o.contentType = 'application/json'; o.payload = JSON.stringify(dados); }
  const r = UrlFetchApp.fetch(DB + caminho + '.json' + (consulta || ''), o);
  if (r.getResponseCode() !== 200) throw new Error('Banco: ' + r.getResponseCode() + ' ' + r.getContentText().slice(0, 200));
  return JSON.parse(r.getContentText() || 'null');
}
function fcm(mensagem) {
  const h = cabecalho(); h['x-goog-user-project'] = PROJETO;
  const r = UrlFetchApp.fetch(FCM, { method: 'post', headers: h, contentType: 'application/json', payload: JSON.stringify({ message: mensagem }), muteHttpExceptions: true });
  return { codigo: r.getResponseCode(), texto: r.getContentText() };
}
