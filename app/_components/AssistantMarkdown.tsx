
"use client";

import type { ReactNode } from "react";

/**
 * Safe markdown rendering for assistant bubbles: headings, bold, italic,
 * lists, tables, code, quotes, rules and links. Everything is built as
 * React nodes from plain text — no raw HTML ever reaches the DOM, so
 * model output cannot inject markup. Long answers render in full;
 * the message list scrolls, bubbles never clip.
 */

function safeHref(href: string): string | null {
  const trimmed = href.trim();
  if (/^(https?:\/\/|mailto:)/i.test(trimmed)) return trimmed;
  if (/^\/(?!\/)/.test(trimmed)) return trimmed;
  return null;
}

function renderInline(text: string, keyPrefix: string): ReactNode[] {
  const pattern = /(\*\*\*[^*]+\*\*\*|\*\*[^*]+\*\*|__[^_]+__|~~[^~]+~~|`[^`]+`|\*[^*\n]+\*|(?<![A-Za-z0-9])_[^_\n]+_(?![A-Za-z0-9])|\[[^\]]+\]\([^)\s]+\))/g;
  return text.split(pattern).filter(Boolean).map((part, index) => {
    const key = `${keyPrefix}-${index}`;
    if (part.startsWith("***") && part.endsWith("***")) return <strong key={key}><em>{renderInline(part.slice(3, -3), key)}</em></strong>;
    if ((part.startsWith("**") && part.endsWith("**")) || (part.startsWith("__") && part.endsWith("__"))) {
      return <strong key={key}>{renderInline(part.slice(2, -2), key)}</strong>;
    }
    if (part.startsWith("~~") && part.endsWith("~~")) return <s key={key}>{renderInline(part.slice(2, -2), key)}</s>;
    if (part.startsWith("`") && part.endsWith("`")) return <code key={key}>{part.slice(1, -1)}</code>;
    if ((part.startsWith("*") && part.endsWith("*")) || (part.startsWith("_") && part.endsWith("_"))) {
      return <em key={key}>{renderInline(part.slice(1, -1), key)}</em>;
    }
    const link = part.match(/^\[([^\]]+)\]\(([^)\s]+)\)$/);
    if (link) {
      const href = safeHref(link[2]);
      if (href) return <a key={key} href={href} target="_blank" rel="noopener noreferrer">{renderInline(link[1], key)}</a>;
      return <span key={key}>{link[1]}</span>;
    }
    return <span key={key}>{part}</span>;
  });
}

function splitCells(line: string): string[] {
  return line.trim().replace(/^\|/, "").replace(/\|$/, "").split("|").map((cell) => cell.trim());
}

export function AssistantMarkdown({ content }: { content: string }) {
  const lines = String(content || "").split("\n");
  const blocks: ReactNode[] = [];
  let index = 0;
  while (index < lines.length) {
    const line = lines[index];
    const trimmed = line.trim();
    if (!trimmed) { index += 1; continue; }
    if (/^```/.test(trimmed)) {
      const code: string[] = [];
      index += 1;
      while (index < lines.length && !/^```/.test(lines[index].trim())) { code.push(lines[index]); index += 1; }
      index += 1;
      blocks.push(<pre key={`code-${index}`} className="assistant-md-code"><code>{code.join("\n")}</code></pre>);
      continue;
    }
    if (line.includes("|") && index + 1 < lines.length && /^\s*\|?[\s:|-]*-[\s:|-]*\|[\s:|-]*$/.test(lines[index + 1])) {
      const rows: string[][] = [];
      while (index < lines.length && lines[index].includes("|")) { rows.push(splitCells(lines[index])); index += 1; }
      const body = rows.filter((row) => !row.every((cell) => /^:?-+:?$/.test(cell)));
      const [head, ...rest] = body;
      if (head) {
        blocks.push(
          <div className="assistant-md-tablewrap" key={`table-${index}`}>
            <table className="assistant-md-table">
              <thead><tr>{head.map((cell, cellIndex) => <th key={cellIndex}>{renderInline(cell, `th-${index}-${cellIndex}`)}</th>)}</tr></thead>
              <tbody>{rest.map((row, rowIndex) => (
                <tr key={rowIndex}>{row.map((cell, cellIndex) => <td key={cellIndex}>{renderInline(cell, `td-${index}-${rowIndex}-${cellIndex}`)}</td>)}</tr>
              ))}</tbody>
            </table>
          </div>,
        );
      }
      continue;
    }
    const heading = trimmed.match(/^(#{1,6})\s+(.*)$/);
    if (heading) {
      const level = Math.min(6, heading[1].length + 2);
      const Tag = `h${level}` as "h3" | "h4" | "h5" | "h6";
      blocks.push(<Tag key={`h-${index}`} className="assistant-md-heading">{renderInline(heading[2], `h-${index}`)}</Tag>);
      index += 1;
      continue;
    }
    if (/^(-{3,}|\*{3,}|_{3,})$/.test(trimmed)) {
      blocks.push(<hr key={`hr-${index}`} className="assistant-md-hr" />);
      index += 1;
      continue;
    }
    if (/^>\s?/.test(trimmed)) {
      const quote: string[] = [];
      while (index < lines.length && /^>\s?/.test(lines[index].trim())) {
        quote.push(lines[index].trim().replace(/^>\s?/, ""));
        index += 1;
      }
      blocks.push(<blockquote key={`q-${index}`} className="assistant-md-quote">{renderInline(quote.join(" "), `q-${index}`)}</blockquote>);
      continue;
    }
    if (/^[-*+]\s+/.test(trimmed)) {
      const items: string[] = [];
      while (index < lines.length && /^[-*+]\s+/.test(lines[index].trim())) {
        items.push(lines[index].trim().replace(/^[-*+]\s+/, ""));
        index += 1;
      }
      blocks.push(<ul key={`ul-${index}`} className="assistant-md-list">{items.map((item, itemIndex) => <li key={itemIndex}>{renderInline(item, `ul-${index}-${itemIndex}`)}</li>)}</ul>);
      continue;
    }
    if (/^\d+[.)]\s+/.test(trimmed)) {
      const items: string[] = [];
      while (index < lines.length && /^\d+[.)]\s+/.test(lines[index].trim())) {
        items.push(lines[index].trim().replace(/^\d+[.)]\s+/, ""));
        index += 1;
      }
      blocks.push(<ol key={`ol-${index}`} className="assistant-md-list">{items.map((item, itemIndex) => <li key={itemIndex}>{renderInline(item, `ol-${index}-${itemIndex}`)}</li>)}</ol>);
      continue;
    }
    blocks.push(<p key={`p-${index}`}>{renderInline(line, `p-${index}`)}</p>);
    index += 1;
  }
  return <div className="assistant-md">{blocks}</div>;
}
