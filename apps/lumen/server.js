// =============================================================
//  Servidor do Lumen — Retorno, Outra tela e Live (OBS) pela rede
//  Não precisa de internet nem de instalar pacotes: só o Node.js.
//  Uso:  node server.js        (porta padrão 3000)
// =============================================================
const http = require('http');
const fs   = require('fs');
const path = require('path');
const os   = require('os');

const PORT = Number(process.env.PORT) || 3000;
const SCREENS = { ret: 'Retorno', out: 'Outra tela', live: 'Live (OBS)' };
const last = {};                                   // último estado de cada tela
const clients = { ret: new Set(), out: new Set(), live: new Set() };// TVs e o OBS conectados
let lastApp = 0;                                   // última vez que a Tela 1 falou
let lock = { id: null, t: 0 };                     // qual Lumen está ligado (para não ter dois, em qualquer navegador)

function ips(){
  const out = [];
  for (const list of Object.values(os.networkInterfaces()))
    for (const a of list || [])
      if (a.family === 'IPv4' && !a.internal) out.push(a.address);
  return out;
}
// nome do computador na rede (ex.: MacBook-Air.local): não muda quando o roteador troca o número
function hostName(){ const h = (os.hostname() || '').split('.')[0]; return h ? h + '.local' : ''; }

// Página da live (o OBS abre como fonte "Navegador"): fundo transparente e só a faixa com a letra.
// O visual (HTML e CSS da faixa) vem pronto do Lumen; aqui só aparece com um fade suave.
const LIVE = `<!doctype html><html lang="pt-BR"><head><meta charset="utf-8"><title>Lumen · Live</title>
<link href="https://fonts.googleapis.com/css2?family=Inter:wght@500;600;700&display=swap" rel="stylesheet">
<style>html,body{margin:0;height:100%;background:transparent!important;overflow:hidden}
#fit{position:absolute;left:0;top:0;width:1920px;height:1080px;transform-origin:0 0}
.slot{position:absolute;inset:0;opacity:0;transition:opacity .35s ease}.slot.on{opacity:1}</style><style id="lcss"></style></head>
<body><div id="fit"><div class="slot" id="a"></div><div class="slot" id="b"></div></div>
<script>
(function(){
  var f=document.getElementById('fit'), A=document.getElementById('a'), B=document.getElementById('b'), cur=A, html='', fitSrc='';
  function fit(){ var s=Math.min(innerWidth/1920, innerHeight/1080); f.style.transform='translate('+(innerWidth-1920*s)/2+'px,'+(innerHeight-1080*s)/2+'px) scale('+s+')'; }
  addEventListener('resize',fit); fit();
  function show(m){
    if(m.css && document.getElementById('lcss').textContent!==m.css) document.getElementById('lcss').textContent=m.css;
    if(m.fit && m.fit!==fitSrc){ fitSrc=m.fit; try{ (0,eval)(m.fit); }catch(e){} }
    var h=m.html||''; if(h===html) return; html=h;
    var nx = cur===A ? B : A; nx.innerHTML=h; try{ if(window.lvFit) lvFit(nx); }catch(e){}
    cur.classList.remove('on'); if(h) nx.classList.add('on'); cur=nx;
  }
  function go(){ var es=new EventSource('/events?k=live'); es.onmessage=function(e){ try{ show(JSON.parse(e.data)); }catch(x){} }; }
  if(document.fonts && document.fonts.ready) document.fonts.ready.then(go); else go();
})();
<\/script></body></html>`;

const CORS = {
  'Access-Control-Allow-Origin': '*',
  'Access-Control-Allow-Methods': 'GET, POST, OPTIONS',
  'Access-Control-Allow-Headers': 'Content-Type',
  'Access-Control-Allow-Private-Network': 'true'
};
function send(res, code, body, type='text/plain; charset=utf-8'){
  res.writeHead(code, { 'Content-Type': type, 'Cache-Control': 'no-store', ...CORS });
  res.end(body);
}
function broadcast(k, msg){
  const data = `data: ${JSON.stringify(msg)}\n\n`;
  for (const c of clients[k]) { try { c.write(data); } catch (e) {} }
}

const TELA = fs.readFileSync(path.join(__dirname, 'tela.html'), 'utf8');

// ---- vídeos e imagens para as TVs (cópia temporária, apagada ao reiniciar) ----
const MEDIA_DIR = path.join(os.tmpdir(), 'projecao-midia');
try { fs.rmSync(MEDIA_DIR, { recursive: true, force: true }); } catch (e) {}
fs.mkdirSync(MEDIA_DIR, { recursive: true });
const media = {};                                  // id -> { file, type, size }
const okId = id => /^[a-z0-9_-]{3,80}$/i.test(id || '');
function serveMedia(req, res, m){
  const size = m.size, base = { 'Content-Type': m.type, 'Accept-Ranges': 'bytes', 'Cache-Control': 'no-store', ...CORS };
  const range = req.headers.range && /bytes=(\d*)-(\d*)/.exec(req.headers.range);
  if (range) {
    let start = range[1] ? +range[1] : 0, end = range[2] ? +range[2] : size - 1;
    if (!range[1] && range[2]) { start = Math.max(0, size - +range[2]); end = size - 1; }
    if (start >= size) { res.writeHead(416, { 'Content-Range': `bytes */${size}`, ...CORS }); return res.end(); }
    end = Math.min(end, size - 1);
    res.writeHead(206, { ...base, 'Content-Range': `bytes ${start}-${end}/${size}`, 'Content-Length': end - start + 1 });
    fs.createReadStream(m.file, { start, end }).on('error', () => res.end()).pipe(res);
  } else {
    res.writeHead(200, { ...base, 'Content-Length': size });
    fs.createReadStream(m.file).on('error', () => res.end()).pipe(res);
  }
}

const server = http.createServer((req, res) => {
  const u = new URL(req.url, 'http://x');
  if (req.method === 'OPTIONS') { res.writeHead(204, CORS); return res.end(); }

  // Um Lumen só: cada Lumen avisa a cada 3 s que está ligado ("beat").
  // Uma cópia nova pergunta ("ask") e, se outra estiver ligada há menos de 9 s, não liga.
  if (u.pathname === '/lock') {
    const id = (u.searchParams.get('id') || '').slice(0, 40), now = Date.now();
    const fresh = lock.id && now - lock.t < 9000;
    const J = o => send(res, 200, JSON.stringify(o), 'application/json');
    if (u.searchParams.has('release')) { if (lock.id === id) lock = { id: null, t: 0 }; return J({ ok: true }); }
    if (u.searchParams.has('ask')) return J({ busy: !!(fresh && lock.id !== id) });
    if (!fresh || lock.id === id || u.searchParams.get('force') === '1') { lock = { id, t: now }; return J({ ok: true }); }
    return J({ ok: false });
  }

  // A Tela 1 pergunta se o servidor está ligado
  if (u.pathname === '/ping') {
    return send(res, 200, JSON.stringify({ ok: true, port: PORT, ips: ips(), host: hostName(),
      clients: { ret: clients.ret.size, out: clients.out.size, live: clients.live.size } }), 'application/json');
  }

  // A Tela 1 manda o que deve aparecer nas TVs
  if (u.pathname === '/state' && req.method === 'POST') {
    let body = '';
    req.on('data', c => { body += c; if (body.length > 2e6) req.destroy(); });
    req.on('end', () => {
      try {
        const m = JSON.parse(body);
        if (!SCREENS[m.k]) return send(res, 400, 'tela inválida');
        last[m.k] = m; lastApp = Date.now();
        broadcast(m.k, m);
        send(res, 204, '');
      } catch (e) { send(res, 400, 'json inválido'); }
    });
    return;
  }

  // A Tela 1 pergunta se a TV já tem esse vídeo/imagem
  if (u.pathname === '/media-has') {
    const id = u.searchParams.get('id');
    return send(res, 200, JSON.stringify({ has: okId(id) && !!media[id] }), 'application/json');
  }
  // A Tela 1 envia um vídeo/imagem (uma vez só)
  if (u.pathname === '/media' && req.method === 'POST') {
    const id = u.searchParams.get('id'); if (!okId(id)) return send(res, 400, 'id inválido');
    const type = u.searchParams.get('type') || 'application/octet-stream';
    const tmp = path.join(MEDIA_DIR, id + '.part'), fin = path.join(MEDIA_DIR, id);
    const out = fs.createWriteStream(tmp); let size = 0;
    req.on('data', c => { size += c.length; });
    req.pipe(out);
    out.on('finish', () => { try { fs.renameSync(tmp, fin); media[id] = { file: fin, type, size }; send(res, 204, ''); } catch (e) { send(res, 500, 'erro ao salvar'); } });
    out.on('error', () => send(res, 500, 'erro ao salvar'));
    return;
  }
  // As TVs buscam o vídeo/imagem aqui
  if (u.pathname.startsWith('/media/')) {
    const id = decodeURIComponent(u.pathname.slice(7)); const m = media[id];
    if (!okId(id) || !m) return send(res, 404, 'não encontrado');
    return serveMedia(req, res, m);
  }

  // A TV fica "escutando" aqui
  if (u.pathname === '/events') {
    const k = SCREENS[u.searchParams.get('k')] ? u.searchParams.get('k') : 'ret';
    res.writeHead(200, { 'Content-Type': 'text/event-stream', 'Cache-Control': 'no-store',
      'Connection': 'keep-alive', ...CORS });
    res.write('retry: 1500\n\n');
    clients[k].add(res);
    if (last[k]) res.write(`data: ${JSON.stringify(last[k])}\n\n`);
    const ka = setInterval(() => { try { res.write(`: ok ${Date.now() - lastApp}\n\n`); } catch (e) {} }, 15000);
    req.on('close', () => { clearInterval(ka); clients[k].delete(res); });
    console.log(`  + ${SCREENS[k]} conectada (${req.socket.remoteAddress})`);
    return;
  }

  // Páginas das TVs
  if (u.pathname === '/retorno') return send(res, 200, TELA.replace('__KIND__', 'ret'), 'text/html; charset=utf-8');
  if (u.pathname === '/live' || u.pathname === '/obs') return send(res, 200, LIVE, 'text/html; charset=utf-8');
  if (u.pathname === '/outra' || u.pathname === '/salinha') return send(res, 200, TELA.replace('__KIND__', 'out'), 'text/html; charset=utf-8');

  // Página inicial com os links
  if (u.pathname === '/') {
    const links = ips().map(ip => `<li><a href="http://${ip}:${PORT}/retorno">http://${ip}:${PORT}/retorno</a> — Retorno<br>
      <a href="http://${ip}:${PORT}/outra">http://${ip}:${PORT}/outra</a> — Outra tela (salinha)<br>
      <a href="http://${ip}:${PORT}/live">http://${ip}:${PORT}/live</a> — Live (fonte Navegador do OBS)</li>`).join('');
    return send(res, 200, `<!doctype html><meta charset="utf-8"><title>Servidor do Lumen</title>
      <body style="font:16px system-ui;background:#0a0b0e;color:#e9ebee;padding:40px;line-height:1.7">
      <h2 style="color:#d7ff3a">Servidor do Lumen ligado</h2><p>Abra um destes endereços no Chrome da TV box:</p><ul>${links}</ul></body>`,
      'text/html; charset=utf-8');
  }
  send(res, 404, 'não encontrado');
});

server.on('error', e => {
  if (e.code === 'EADDRINUSE') console.log(`\n  A porta ${PORT} já está em uso. O servidor provavelmente já está aberto em outra janela.\n`);
  else console.log('\n  Erro no servidor:', e.message, '\n');
});
server.listen(PORT, '0.0.0.0', () => {
  const list = ips();
  console.log('\n  ==============================================');
  console.log('   SERVIDOR DA PROJEÇÃO LIGADO');
  console.log('  ==============================================');
  if (!list.length) console.log('\n  Atenção: este computador não está em nenhuma rede (Wi-Fi/cabo).');
  for (const ip of list) {
    console.log(`\n  Retorno (TV box do palco):  http://${ip}:${PORT}/retorno`);
    console.log(`  Outra tela (salinha):       http://${ip}:${PORT}/outra`);
    console.log(`  Live (OBS):                 http://${ip}:${PORT}/live`);
  }
  if (hostName()) console.log(`\n  Live pelo nome do computador: http://${hostName()}:${PORT}/live`);
  console.log('\n  Deixe esta janela aberta durante o culto.');
  console.log('  Para desligar: feche esta janela.\n');
});
