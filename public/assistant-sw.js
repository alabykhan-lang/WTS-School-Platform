/* Shows phone notices for the assistant: answer ready, and school changes. */

const FALLBACK_TAG = "wts-assistant-v3";

self.addEventListener("install", () => self.skipWaiting());

self.addEventListener("activate", (event) => event.waitUntil(self.clients.claim()));

// A real push, so the notice arrives with the app closed.
self.addEventListener("push", (event) => {
  let data = {};
  try { data = event.data ? event.data.json() : {}; } catch { data = {}; }
  const title = data.title || "WTS Assistant";
  const options = {
    body: data.body || "",
    tag: data.notification_id || data.tag || FALLBACK_TAG,
    icon: "/images/assistant-192.png",
    badge: "/images/assistant-192.png",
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
    // An absolute assistant link: Chrome hands it to the installed app.
    await self.clients.openWindow(new URL(url, self.location.origin).href);
  })());
});
