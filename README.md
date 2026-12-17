# Fiverr MCP - Microsoft 365 Copilot plugin (unofficial)

Stop-gap **Microsoft 365 app package** that registers [Fiverr’s official remote MCP server](https://www.fiverr.com/mcp/documentation) (`https://mcp.fiverr.com/mcp`) for supported Copilot experiences via `agentConnectors`. This package is **not** published or endorsed by Fiverr International Ltd.

When Microsoft or Fiverr ship an official Copilot plugin, retire this connector in your tenant to avoid duplicate tools pointing at the same endpoint.

## Package artifact

| Item | Value |
| --- | --- |
| Upload this file | [`dist/fiverr-mcp-copilot.zip`](dist/fiverr-mcp-copilot.zip) |
| App ID (stable across versions) | `a3f7c2e1-8b4d-4a9e-9c1f-2d6e8a0b5c3d` |
| Manifest version | `1.29` |
| Connector ID | `fiverr` |
| MCP URL | `https://mcp.fiverr.com/mcp` |
| Authentication | `None` (no API key; sign-in on Fiverr when taking a brief there) |

The ZIP contains only root-level files: `manifest.json`, `toolDescription.json`, `color.png`, and `outline.png`. No nested folder.

Source layout:

```text
src/package/                 # ZIP contents (edit here)
tools/ManifestValidator/     # Teams schema validation (.NET)
tests/ManifestValidator.Tests/
scripts/                     # package.sh, validate-manifest.sh
docs/                        # packaging, validation, admin upload
dist/                        # fiverr-mcp-copilot.zip (build locally or from CI)
```

Governance and agent assets follow [csharp-oss-template](https://github.com/markheydon/csharp-oss-template): see [CONTRIBUTING.md](CONTRIBUTING.md), [AGENTS.md](AGENTS.md).

## Quick start

| Goal | Command / doc |
| --- | --- |
| Build the upload zip | `./scripts/package.sh` → [`docs/packaging.md`](docs/packaging.md) |
| Check manifest JSON schema | `./scripts/validate-manifest.sh` → [`docs/validation.md`](docs/validation.md) |
| Install in a tenant | [`docs/admin-upload.md`](docs/admin-upload.md) |
| All guides (index) | [`docs/README.md`](docs/README.md) |

After admin install, users may still need to enable the connector in their Copilot experience. Searching, comparing, and scoping with Mira work through the MCP tools; **hiring and payment happen only on Fiverr**.

## Limits

- **Admin upload required** - building the ZIP does not install anything in a tenant.
- **Unofficial** - `developer.name` in the manifest identifies this as a community connector, not Fiverr.
- **Copilot Cowork** - custom plugins are not supported on mobile ([Cowork plugin development](https://learn.microsoft.com/en-us/copilot/cowork/cowork-plugin-development)).
- **Packaged tool definitions** - `toolDescription.json` in the zip is generated from Fiverr's `tools/list` (`scripts/sync-tool-description.sh`). Microsoft 365 admin center and many Copilot hosts still need this file; omitting `mcpToolDescription` shows *This server doesn't support tool discovery* and can leave Copilot with no tools until dynamic discovery is supported end to end.
- **No OAuth in this package** - appropriate because Fiverr MCP allows anonymous search/vetting per [Fiverr MCP docs](https://www.fiverr.com/mcp/documentation).

## MCP health check (optional)

The endpoint was probed successfully with `initialize` (HTTP 200) and `tools/list` over Streamable HTTP. Example:

```bash
curl -sS -X POST "https://mcp.fiverr.com/mcp" \
  -H "Content-Type: application/json" \
  -H "Accept: application/json, text/event-stream" \
  -d '{"jsonrpc":"2.0","id":1,"method":"initialize","params":{"protocolVersion":"2024-11-05","capabilities":{},"clientInfo":{"name":"probe","version":"1.0"}}}'
```

## References

- [Microsoft 365 Copilot plugins overview](https://learn.microsoft.com/en-us/plugins/overview)
- [Configure remote MCP servers for plugins](https://learn.microsoft.com/en-us/plugins/configure-plugin-mcp-servers)
- [Package your plugin](https://learn.microsoft.com/en-us/plugins/package-plugin)
- [Fiverr MCP documentation](https://www.fiverr.com/mcp/documentation)