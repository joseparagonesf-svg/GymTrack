// Keeps a copy of the app so it opens with no connection. The data itself is handled in index.html.
const CACHE = 'gymtrack-1';
const SHELL = ['./', 'config.js', 'manifest.json', 'icon.png', 'icon.svg', 'https://cdn.jsdelivr.net/npm/@supabase/supabase-js@2.119.2/dist/umd/supabase.js'];
const CDN = ['cdn.jsdelivr.net', 'fonts.googleapis.com', 'fonts.gstatic.com'];

self.addEventListener('install', e => { self.skipWaiting(); e.waitUntil(caches.open(CACHE).then(c => c.addAll(SHELL))); });
self.addEventListener('activate', e => e.waitUntil(self.clients.claim()));

async function fetchAndKeep(req) {
  const res = await fetch(req);
  if (res.ok || res.type === 'opaque') (await caches.open(CACHE)).put(req, res.clone());
  return res;
}
self.addEventListener('fetch', e => {
  const req = e.request, url = new URL(req.url);
  if (req.method !== 'GET') return;
  const saved = () => caches.match(req, { ignoreSearch: true });
  if (url.origin === location.origin) { // newest version first; the copy if there is no answer in 3 s
    const net = fetchAndKeep(req);
    const slow = new Promise(ok => setTimeout(ok, 3000));
    e.respondWith(Promise.race([net, slow]).catch(() => null)
      .then(async res => res || await saved() || (req.mode === 'navigate' && await caches.match('./')) || net));
  } else if (CDN.includes(url.hostname)) e.respondWith(caches.match(req).then(res => res || fetchAndKeep(req))); // fixed versions: the copy is always good
});
