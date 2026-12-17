#!/usr/bin/env bash
# Regenerate src/package/toolDescription.json from Fiverr's live tools/list.
# Microsoft 365 admin center and some Copilot hosts require this file (mcpToolDescription)
# instead of runtime dynamic discovery.
set -euo pipefail
ROOT="$(cd "$(dirname "$0")/.." && pwd)"
OUT="$ROOT/src/package/toolDescription.json"
MCP_URL="${MCP_URL:-https://mcp.fiverr.com/mcp}"

tmp="$(mktemp)"
trap 'rm -f "$tmp"' EXIT

curl -sS -f -X POST "$MCP_URL" \
  -H "Content-Type: application/json" \
  -H "Accept: application/json, text/event-stream" \
  -d '{"jsonrpc":"2.0","id":1,"method":"tools/list","params":{}}' \
  -o "$tmp"

python3 - "$tmp" "$OUT" <<'PY'
import json
import sys

src_path, out_path = sys.argv[1], sys.argv[2]
with open(src_path, encoding="utf-8") as f:
    payload = json.load(f)

if "error" in payload:
    raise SystemExit(f"MCP tools/list error: {payload['error']}")

tools = payload.get("result", {}).get("tools")
if not isinstance(tools, list) or not tools:
    raise SystemExit("MCP tools/list returned no tools")

stripped = []
for tool in tools:
    name = tool.get("name")
    description = tool.get("description")
    schema = tool.get("inputSchema")
    if not name or not description or not isinstance(schema, dict):
        raise SystemExit(f"Unexpected tool shape: {tool!r}")
    # Repo policy: no U+2014 in src/ (see CONVENTIONS.md); Fiverr copy may include em dashes.
    if "\u2014" in description:
        description = description.replace("\u2014", " - ")
    stripped.append(
        {"name": name, "description": description, "inputSchema": schema}
    )

stripped.sort(key=lambda t: t["name"])
document = {"tools": stripped}
with open(out_path, "w", encoding="utf-8", newline="\n") as f:
    json.dump(document, f, indent=2, ensure_ascii=False)
    f.write("\n")

print(f"Wrote {len(stripped)} tools to {out_path}")
PY