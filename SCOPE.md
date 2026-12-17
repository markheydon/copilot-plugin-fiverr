# Scope

**Project:** copilot-plugin-fiverr
**Last updated:** 2026-12-17

---

## In scope

- Microsoft 365 app package under [`src/package/`](src/package/) (`manifest.json`, icons).
- Packaging and validation scripts in [`scripts/`](scripts/).
- Maintainer docs in [`docs/`](docs/).
- Schema validation tool: [`tools/ManifestValidator/`](tools/ManifestValidator/) and [`tests/ManifestValidator.Tests/`](tests/ManifestValidator.Tests/).
- GitHub Actions CI, optional tag releases with zip asset ([plan/RELEASE.md](plan/RELEASE.md)).
- Governance and agent assets from [csharp-oss-template](https://github.com/markheydon/csharp-oss-template): [AGENTS.md](AGENTS.md), [.agents/skills/](.agents/skills/), [.cursor/](.cursor/), [adr/](adr/).
- Dev Container ([.devcontainer/](.devcontainer/)) with .NET SDK for the validator tool.

---

## Out of scope

Do not implement without an explicit scope change.

- Fiverr MCP server implementation or hosting changes.
- Declarative agents, Cowork skills, or `ai-plugin.json` API plugin manifests (this package uses app-manifest `agentConnectors` only).
- OAuth vault configuration in Developer Portal (Fiverr MCP search uses anonymous access).
- Official Microsoft marketplace / Partner Center publication as Fiverr.
- NuGet publishing of the validator tool.

---

## Revision history

| Date | Change | Reason |
| --- | --- | --- |
| 2026-12-17 | Initial product scope | Template alignment |
| 2026-12-17 | Documentation pass | Product-specific CONVENTIONS, SUPPORT, docs index |