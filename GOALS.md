# Goals

**Project:** copilot-plugin-fiverr (unofficial Fiverr MCP Microsoft 365 plugin)
**Owner:** Mark Heydon
**Last updated:** 2026-12-17

---

## Why this exists

Provide a valid, maintainable **Microsoft 365 app package** that registers [Fiverr's official MCP server](https://www.fiverr.com/mcp/documentation) until an official Copilot plugin exists. The repo is mostly manifest, icons, and documentation; a small .NET tool validates `manifest.json` against the Teams app manifest schema.

---

## Documentation audience

| Reader | Primary entry |
| --- | --- |
| Admins installing the connector | [README.md](README.md), [docs/admin-upload.md](docs/admin-upload.md) |
| Maintainers changing the package | [docs/README.md](docs/README.md), [docs/packaging.md](docs/packaging.md), [docs/validation.md](docs/validation.md) |
| Contributors | [CONTRIBUTING.md](CONTRIBUTING.md) |
| Coding agents | [AGENTS.md](AGENTS.md), [CONVENTIONS.md](CONVENTIONS.md) |

---

## Goals

- **G1:** Keep `src/package/manifest.json` valid for manifest schema **1.29** with `agentConnectors` pointing at `https://mcp.fiverr.com/mcp` and `authorization.type` `None`.
- **G2:** Produce `dist/fiverr-mcp-copilot.zip` via [scripts/package.sh](scripts/package.sh) with root-level zip layout required for admin upload.
- **G3:** Automate checks in CI: documentation style, `dotnet format`, tests, manifest validation, and packaging.
- **G4:** Stay aligned with [csharp-oss-template](https://github.com/markheydon/csharp-oss-template) governance where it fits this non-library repo ([plan/TEMPLATE_UPSTREAM.md](plan/TEMPLATE_UPSTREAM.md)).

---

## Success looks like

- CI is green on `main`.
- An admin can upload the release or CI artifact zip to **Agents > Tools > Registry** without schema surprises.
- Manifest `version` and git tags (`v*.*.*`) stay in sync for published releases.

---

## Kill criteria

Retire this repository when Fiverr or Microsoft ship an official equivalent plugin and tenants no longer need the stop-gap package.