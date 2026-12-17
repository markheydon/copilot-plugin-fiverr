# Validating the manifest

Run [`scripts/validate-manifest.sh`](../scripts/validate-manifest.sh) **before** packaging when you change `src/package/manifest.json`:

```bash
./scripts/validate-manifest.sh
```

On success you should see:

```text
PASS: manifest validates against Microsoft Teams schema v1.29
Manifest: .../src/package/manifest.json
```

## What it does

1. **Loads the official schema** - [Microsoft Teams app manifest v1.29](https://developer.microsoft.com/json-schemas/teams/v1.29/MicrosoftTeams.schema.json). On first run it downloads the schema to `$TMPDIR/teams-schema-1.29.json` (or `/tmp/teams-schema-1.29.json`) and reuses that file afterward.
2. **Validates** [`src/package/manifest.json`](../src/package/manifest.json) against that schema using [`tools/ManifestValidator/`](../tools/ManifestValidator/) (NJsonSchema). The same rules are covered by `dotnet test` in CI.

This catches common upload failures early, for example:

- Unknown root-level properties (`additionalProperties: false` on the plugin manifest)
- Missing required fields (`id`, `developer`, `agentConnectors`, HTTPS `mcpServerUrl`, and so on)
- Invalid `authorization` shape (such as `referenceId` present when `type` is `None`)

## Prerequisites

- **.NET SDK** - the dev container image includes it; locally you need a SDK that can build `tools/ManifestValidator` (targets `net10.0`).
- **Network** - only on the first run, to download the schema JSON (or preplace the file at the cache path above).
- **`curl`** - used to fetch the schema if the cache file is missing.

## What it does not do

| Check | Covered by this script? |
| --- | --- |
| JSON schema for `manifest.json` (v1.29) | Yes |
| Icon files exist or are 192×192 / 32×32 | No - packaging only includes paths named in the manifest; fix icons manually |
| Zip layout inside `dist/*.zip` | No - run `package.sh` and inspect `unzip -l` |
| Fiverr MCP server reachable / `tools/list` | No - optional manual curl; see README |
| Microsoft hosted validation (`wiqd plugin validate --mode package`) | No - needs interactive M365 sign-in; see [Test and validate your plugin](https://learn.microsoft.com/en-us/plugins/validate-plugin) |
| Admin center accepts the zip after policy review | No - tenant-specific |

Treat this script as **local schema validation**. It improves odds of a valid package but is not a substitute for uploading to a test tenant or running Microsoft’s full package validation if your organization requires it.

## Running the validator directly

Equivalent to the shell script:

```bash
export SCHEMA_PATH=/tmp/teams-schema-1.29.json   # after schema is cached or downloaded
export MANIFEST_PATH=src/package/manifest.json
dotnet run --project tools/ManifestValidator/ManifestValidator.csproj
```