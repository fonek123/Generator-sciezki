// Działanie offline: pokazuje zapisaną kopię, a w tle pobiera nowszą na następne uruchomienie
const C='katy-cnc-b06bb421',FILES=['./','manifest.webmanifest','icon-180.png','icon-192.png','icon-512.png'];
self.addEventListener('install',e=>e.waitUntil(caches.open(C).then(c=>c.addAll(FILES)).then(()=>self.skipWaiting())));
self.addEventListener('activate',e=>e.waitUntil(caches.keys().then(k=>Promise.all(k.filter(x=>x.startsWith('katy-cnc-')&&x!==C).map(x=>caches.delete(x)))).then(()=>self.clients.claim())));
self.addEventListener('fetch',e=>{if(e.request.method!=='GET'||new URL(e.request.url).origin!==location.origin)return;
  e.respondWith(caches.open(C).then(async c=>{const key=e.request.mode==='navigate'?'./':e.request,hit=await c.match(key),
    net=fetch(e.request).then(r=>{if(r.ok)c.put(key,r.clone());return r});
    if(hit){e.waitUntil(net.catch(()=>{}));return hit}return net}))});
