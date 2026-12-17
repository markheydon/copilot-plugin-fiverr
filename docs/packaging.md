# Building the upload ZIP

**Run [`scripts/package.sh`](../scripts/package.sh)** to produce the admin-center upload artifact. That is the only packaging step in this repo.

```bash
./scripts/package.sh
```

Output:

- **File:** `dist/fiverr-mcp-copilot.zip` (gitignored; build locally or download from CI / GitHub Release)
- **Contents:** `manifest.json`, `toolDescription.json`, `color.png`, and `outline.png` at the **root** of the archive (no wrapping folder). Microsoft’s upload flow expects that layout.

## What the script does

1. Reads sources from [`src/package/`](../src/package/).
2. Deletes any existing `dist/fiverr-mcp-copilot.zip`.
3. Runs `zip -j` so the three files are stored at the zip root.
4. Prints `unzip -l` so you can confirm the layout.

Edit the manifest or icons under `src/package/`, then run the script again before upload.

## Prerequisites

- **`zip`** - usually preinstalled on Linux/macOS and in typical dev containers.
- Nothing else: no Node, npm, or Work IQ Dev Tools required for this stop-gap package.

## Suggested workflow before upload

1. Change files in `src/package/` if needed (bump `version` in `manifest.json` when you release a new build).
2. If Fiverr's MCP tool surface may have changed, run `./scripts/sync-tool-description.sh`.
3. Run `./scripts/validate-manifest.sh` - see [validation.md](validation.md).
4. Run `./scripts/package.sh`.
5. Upload `dist/fiverr-mcp-copilot.zip` in Microsoft 365 admin center - see [admin upload](admin-upload.md).

## What this script does not do

- It does **not** install the plugin in a tenant.
- It does **not** run Microsoft’s hosted package validation service.
- It does **not** modify `manifest.json` for you (GUID, connector URL, and so on stay whatever you put in `src/package/manifest.json`).

If you add optional package files later (for example `skills/`), extend `scripts/package.sh` to include those paths in the zip command.