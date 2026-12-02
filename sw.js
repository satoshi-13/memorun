self.addEventListener('install', (event) => {
  self.skipWaiting();
});

self.addEventListener('activate', (event) => {
  event.waitUntil(clients.claim());
});

self.addEventListener('fetch', (event) => {
  // ネットワーク優先（オフライン時はキャッシュではなく通常エラー）
  event.respondWith(fetch(event.request));
});
