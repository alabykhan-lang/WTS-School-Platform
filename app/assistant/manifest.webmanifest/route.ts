/**
 * The proprietor assistant as its own installable app: a standalone window at
 * /assistant. The scope is the whole origin, not just /assistant, because the
 * signed-out start URL redirects to /portal/sign-in; a scope of /assistant
 * alone made Chrome hand the redirect to a browser tab and close the app.
 */
export const dynamic = "force-static";

export function GET() {
  const manifest = {
    id: "/assistant",
    name: "WTS Proprietor Assistant",
    short_name: "WTS Assistant",
    description: "Private Way to Success school administration assistant.",
    start_url: "/assistant",
    scope: "/",
    display: "standalone",
    display_override: ["standalone"],
    orientation: "portrait",
    background_color: "#071d3b",
    theme_color: "#071d3b",
    icons: [
      { src: "/images/assistant-192.png", sizes: "192x192", type: "image/png", purpose: "any" },
      { src: "/images/assistant-512.png", sizes: "512x512", type: "image/png", purpose: "any" },
      { src: "/images/assistant-512.png", sizes: "512x512", type: "image/png", purpose: "maskable" },
    ],
  };
  return Response.json(manifest, {
    headers: {
      "Content-Type": "application/manifest+json",
      "Cache-Control": "public, max-age=3600",
    },
  });
}
