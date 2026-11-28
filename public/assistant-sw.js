/* Shows phone notices for the assistant: answer ready, and school changes. */

const TAG = "wts-assistant-v2";

self.addEventListener("install", () => self.skipWaiting());

self.addEventListener("activate", (event) => event.waitUntil(self.clients.claim()));

// A real push, so the notice arrives with the app closed.
self.addEventListener("push", (event) => {
  let data = {};
  try { data = event.data ? event.data.json() : {}; } catch { data = {}; }
  const title = data.title || "WTS Assistant";
  const options = {
    body: data.body || "",
    tag: data.tag || TAG,
    icon: "/images/logo.webp",
    badge: "/images/logo.webp",
    renotify: true,
    data: { url: data.url || "/assistant" },
  };
  event.waitUntil(self.registration.showNotification(title, options));
});

self.addEventListener("notificationclick", (event) => {
  event.notification.close();
  const data = event.notification.data || {};
  const url = data.url || "/assistant";
  event.waitUntil((async () => {
    const tabs = await self.clients.matchAll({ type: "window", includeUncontrolled: true });
    const open = tabs.find((client) => client.url.includes("/assistant"));
    if (open) {
      if (open.navigate) await open.navigate(url).catch(() => {});
      await open.focus().catch(() => {});
      return;
    }
    await self.clients.openWindow(url);
  })());
});
