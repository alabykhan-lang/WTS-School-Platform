// Display labels only. Never use this output as a stored key or scope value.
export function classDisplayLabel(key?: string | null, fallback?: string | null) {
  const identity = String(key || fallback || "").trim().toLowerCase().replace(/[_\s]+/g, "");
  if (identity === "ss1-general") return "SS 1";
  if (identity === "ss1-commercial") return "SS 1 Business";
  if (identity === "creche") return "Creche";
  const match = identity.match(/^(kg|nursery|primary|jss|ss)-?(\d)(?:-?(arts|science|business|general))?$/);
  if (match) {
    const prefix: Record<string, string> = { kg: "KG", nursery: "Nursery", primary: "Primary", jss: "JSS", ss: "SS" };
    const stream = match[3] ? ` ${match[3][0].toUpperCase()}${match[3].slice(1)}` : "";
    return `${prefix[match[1]]} ${match[2]}${stream}`;
  }
  return String(fallback || key || "Class not on file").trim().replace(/[-_]+/g, " ").replace(/\b\w/g, letter => letter.toUpperCase());
}