# Scripts

| Script | Purpose |
| --- | --- |
| [`package.sh`](package.sh) | Build `dist/fiverr-mcp-copilot.zip` from `src/package/` |
| [`sync-tool-description.sh`](sync-tool-description.sh) | Refresh `src/package/toolDescription.json` from Fiverr `tools/list` |
| [`validate-manifest.sh`](validate-manifest.sh) | Validate `src/package/manifest.json` against Teams schema 1.29 |
| [`verify-no-em-dash.sh`](verify-no-em-dash.sh) | CI and local check for em dashes in scoped markdown |
| [`remove-no-em-dash-ci.sh`](remove-no-em-dash-ci.sh) | Remove the em-dash GitHub Actions workflow if undesired |

See [docs/README.md](../docs/README.md), [docs/packaging.md](../docs/packaging.md), and [docs/validation.md](../docs/validation.md).