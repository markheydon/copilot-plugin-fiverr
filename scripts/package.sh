#!/usr/bin/env bash
set -euo pipefail
ROOT="$(cd "$(dirname "$0")/.." && pwd)"
APP="$ROOT/src/package"
OUT="$ROOT/dist/fiverr-mcp-copilot.zip"
mkdir -p "$ROOT/dist"
rm -f "$OUT"
(cd "$APP" && zip -j "$OUT" manifest.json toolDescription.json color.png outline.png)
unzip -l "$OUT"
echo "Wrote $OUT"