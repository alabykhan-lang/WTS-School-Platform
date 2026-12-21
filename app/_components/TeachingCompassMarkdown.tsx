import { Fragment, type ReactNode } from "react";

function inline(text: string): ReactNode[] {
  const out: ReactNode[] = [];
  const pattern = /(\*\*[^*]+\*\*|`[^`]+`|\*[^*\n]+\*)/g;
  let last = 0;
  let match: RegExpExecArray | null;
  let key = 0;
  while ((match = pattern.exec(text))) {
    if (match.index > last) out.push(text.slice(last, match.index));
    const token = match[0];
    if (token.startsWith("**")) out.push(<strong key={key++}>{token.slice(2, -2)}</strong>);
    else if (token.startsWith("`")) out.push(<code key={key++}>{token.slice(1, -1)}</code>);
    else out.push(<em key={key++}>{token.slice(1, -1)}</em>);
    last = match.index + token.length;
  }
  if (last < text.length) out.push(text.slice(last));
  return out;
}

function cells(line: string) {
  return line.trim().replace(/^\|/, "").replace(/\|$/, "").split("|").map((cell) => cell.trim());
}

function isTableSeparator(line: string) {
  return /^\s*\|?[\s:|-]+\|[\s:|-]*$/.test(line) && line.includes("-");
}

export function stripWeekLead(text: string, weekNo: number) {
  const source = String(text || "").trim();
  if (!source) return "";
  const heading = new RegExp(`^###\\s*Week\\s*${weekNo}\\b[^\\n]*\\n?`, "i");
  if (heading.test(source)) return source.replace(heading, "").trim();
  const bullet = new RegExp(`^-\\s*\\*\\*Week\\s*${weekNo}\\b.*?\\*\\*:?\\s*`, "i");
  if (bullet.test(source)) return source.replace(bullet, "").trim();
  return source;
}

export function TeachingCompassMarkdown({ text, className = "" }: { text: string; className?: string }) {
  const lines = String(text || "").replace(/\r/g, "").split("\n");
  const blocks: ReactNode[] = [];
  let i = 0;
  let key = 0;

  while (i < lines.length) {
    const raw = lines[i];
    const line = raw.trim();
    if (!line) { i += 1; continue; }

    if (line.startsWith("```")) {
      i += 1;
      const code: string[] = [];
      while (i < lines.length && !lines[i].trim().startsWith("```")) { code.push(lines[i]); i += 1; }
      i += 1;
      blocks.push(<pre className="tc-code" key={key++}><code>{code.join("\n")}</code></pre>);
      continue;
    }

    if (line.startsWith("|") && i + 1 < lines.length && isTableSeparator(lines[i + 1])) {
      const head = cells(line);
      i += 2;
      const rows: string[][] = [];
      while (i < lines.length && lines[i].trim().startsWith("|")) { rows.push(cells(lines[i])); i += 1; }
      blocks.push(
        <div className="tc-table-wrap" key={key++}>
          <table className="tc-table tc-md-table">
            <thead><tr>{head.map((h, idx) => <th key={idx}>{inline(h)}</th>)}</tr></thead>
            <tbody>
              {rows.map((row, r) => (
                <tr key={r}>{head.map((_, c) => <td key={c}>{inline(row[c] || "")}</td>)}</tr>
              ))}
            </tbody>
          </table>
        </div>
      );
      continue;
    }

    const heading = /^(#{1,4})\s+(.*)$/.exec(line);
    if (heading) {
      const level = heading[1].length;
      const content = inline(heading[2]);
      if (level <= 1) blocks.push(<h3 key={key++}>{content}</h3>);
      else if (level === 2) blocks.push(<h4 key={key++}>{content}</h4>);
      else blocks.push(<h5 key={key++}>{content}</h5>);
      i += 1; continue;
    }

    if (/^\d+\.\s+/.test(line)) {
      const start = Number(line.match(/^\d+/)![0]);
      const items: string[] = [];
      while (i < lines.length && /^\d+\.\s+/.test(lines[i].trim())) {
        items.push(lines[i].trim().replace(/^\d+\.\s+/, "")); i += 1;
      }
      blocks.push(<ol key={key++} start={start}>{items.map((item, idx) => <li key={idx}>{inline(item)}</li>)}</ol>);
      continue;
    }

    if (/^[-•]\s+/.test(line)) {
      const items: string[] = [];
      while (i < lines.length && /^[-•]\s+/.test(lines[i].trim())) {
        items.push(lines[i].trim().replace(/^[-•]\s+/, "")); i += 1;
      }
      blocks.push(<ul key={key++}>{items.map((item, idx) => <li key={idx}>{inline(item)}</li>)}</ul>);
      continue;
    }

    if (line.startsWith(">")) {
      const quote: string[] = [];
      while (i < lines.length && lines[i].trim().startsWith(">")) {
        quote.push(lines[i].trim().replace(/^>\s?/, "")); i += 1;
      }
      blocks.push(<blockquote key={key++}>{inline(quote.join(" "))}</blockquote>);
      continue;
    }

    const paragraph: string[] = [line];
    i += 1;
    while (i < lines.length) {
      const next = lines[i].trim();
      if (!next || next.startsWith("|") || next.startsWith("```") || /^(#{1,4})\s+/.test(next) || /^\d+\.\s+/.test(next) || /^[-•]\s+/.test(next) || next.startsWith(">")) break;
      paragraph.push(next); i += 1;
    }
    blocks.push(<p key={key++}>{inline(paragraph.join(" "))}</p>);
  }

  return <div className={`tc-md ${className}`.trim()} dir="auto">{blocks.map((block, idx) => <Fragment key={idx}>{block}</Fragment>)}</div>;
}
