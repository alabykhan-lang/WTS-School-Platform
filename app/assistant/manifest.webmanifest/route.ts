/**
 * The proprietor assistant as its own installable app: a standalone window at
 * /assistant, scoped to the assistant, so a tapped notice opens the app rather
 * than a browser tab.
 */
export const dynamic = "force-static";

export function GET() {
  const manifest = {
    id: "/assistant",
    name: "WTS Proprietor Assistant",
    short_name: "WTS Assistant",
    description: "Private Way to Success school administration assistant.",
    start_url: "/assistant",
    scope: "/assistant",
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
