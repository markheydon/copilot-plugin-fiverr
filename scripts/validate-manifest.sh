#!/usr/bin/env bash
set -euo pipefail
ROOT="$(cd "$(dirname "$0")/.." && pwd)"
SCHEMA_URL="https://developer.microsoft.com/json-schemas/teams/v1.29/MicrosoftTeams.schema.json"
SCHEMA_CACHE="${TMPDIR:-/tmp}/teams-schema-1.29.json"
TOOL_PROJECT="$ROOT/tools/ManifestValidator/ManifestValidator.csproj"

if [[ ! -f "$SCHEMA_CACHE" ]]; then
  curl -sSL -o "$SCHEMA_CACHE" "$SCHEMA_URL"
fi

export SCHEMA_PATH="$SCHEMA_CACHE"
export MANIFEST_PATH="$ROOT/src/package/manifest.json"
dotnet run --project "$TOOL_PROJECT"
echo "Manifest: $MANIFEST_PATH"