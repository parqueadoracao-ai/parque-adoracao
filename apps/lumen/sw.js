/* Lumen · modo offline do app instalado.
   Guarda o próprio app no computador. Ao abrir, tenta a versão nova na internet
   (espera no máximo 4 segundos); sem internet, abre a versão guardada.
   O servidor das TVs (localhost) e as fontes do Google não passam por aqui. */
const CACHE='lumen-v2.13.2';
const FILES=['./','manifest.webmanifest','icons/any-192.png','icons/any-512.png','icons/maskable-192.png','icons/maskable-512.png','icons/apple-180.png','icons/favicon-32.png'];
self.addEventListener('install',e=>{e.waitUntil(caches.open(CACHE).then(c=>c.addAll(FILES.map(f=>new Request(f,{cache:'reload'})))).then(()=>self.skipWaiting()));});
self.addEventListener('activate',e=>{e.waitUntil(caches.keys().then(ks=>Promise.all(ks.filter(k=>k.startsWith('lumen-')&&k!==CACHE).map(k=>caches.delete(k)))).then(()=>self.clients.claim()));});
self.addEventListener('fetch',e=>{
  const r=e.request;if(r.method!=='GET')return;
  const u=new URL(r.url);if(u.origin!==location.origin)return;
  const app=new URL('./',self.registration.scope).pathname;
  if(r.mode==='navigate'&&(u.pathname===app||u.pathname===app+'index.html')){
    e.respondWith((async()=>{
      const cache=await caches.open(CACHE);
      const rede=fetch(r,{cache:'no-store'}).then(res=>{if(res.ok)cache.put('./',res.clone());return res;});
      rede.catch(()=>{});
      const guardada=await cache.match('./');
      if(!guardada)return rede;
      /* internet lenta no culto: depois de 4 s abre a guardada (a nova fica para a próxima vez) */
      return Promise.race([rede.catch(()=>guardada),new Promise(ok=>setTimeout(()=>ok(guardada),4000))]);
    })());
    return;
  }
  /* manifesto: sempre o da internet (o Chrome decide o "Instalar" por ele); sem internet, o guardado */
  if(u.pathname.endsWith('/manifest.webmanifest')){
    e.respondWith(fetch(r,{cache:'no-store'}).then(res=>{if(res.ok){const c=res.clone();caches.open(CACHE).then(k=>k.put(r,c));}return res;}).catch(()=>caches.match(r,{ignoreSearch:true})));
    return;
  }
  e.respondWith(caches.match(r,{ignoreSearch:true}).then(hit=>hit||fetch(r)));
});
