# Agent instructions

Repository-specific rules for AI coding agents working on the Fiverr MCP Copilot plugin package.

## Core context

Read before non-trivial changes:

- [GOALS.md](GOALS.md)
- [SCOPE.md](SCOPE.md)
- [CONVENTIONS.md](CONVENTIONS.md)
- [adr/](adr/) for accepted decisions

## Language

UK English in documentation and comments. Do not use the em dash (U+2014); see [CONVENTIONS.md](CONVENTIONS.md).

## What this repo is

| Area | Location | Notes |
| --- | --- | --- |
| Upload package sources | `src/package/` | Edited manifest and icons; zipped by `scripts/package.sh` |
| Product docs | `docs/` | Index in `docs/README.md`; packaging, validation, admin upload |
| Manifest schema tool | `tools/ManifestValidator/` | .NET console; NJsonSchema against Teams 1.29 |
| Tests | `tests/ManifestValidator.Tests/` | Ensures product manifest validates |

The Copilot plugin is **not** a .NET library. .NET exists only for manifest validation and CI.

## Skills

[`.cursor/settings.json`](.cursor/settings.json) enables **dotnet-agent-skills** plugin bundles for the validator and tests.

| Source | In this repo |
| --- | --- |
| Project skills | [`.agents/skills/`](.agents/skills/) |
| .NET plugin bundles | `dotnet`, `dotnet-test`, `dotnet-nuget` (see settings) |

Use `project-documentation` for README and `docs/` changes. Use `update-dependencies` for NuGet central versions when explicitly asked.

## Central package management

- Package versions live only in [Directory.Packages.props](Directory.Packages.props).
- Do not add packages without user instruction; the validator intentionally depends on NJsonSchema only.

## Task routing

- **Manifest / icons / zip layout:** `src/package/`, [docs/packaging.md](docs/packaging.md). Bump `version` in `manifest.json` when releasing.
- **Validation tool:** `tools/ManifestValidator/`; keep `Program.cs` thin; put logic in `ManifestSchemaValidator`.
- **Documentation:** `**/*.md` (except `adr/`): `project-documentation` skill, [CONVENTIONS.md](CONVENTIONS.md).
- **ADRs:** `create-architectural-decision-record` skill.

## Verification (run before PR)

```bash
bash scripts/verify-no-em-dash.sh
dotnet format Repo.slnx --verify-no-changes
dotnet build Repo.slnx -c Release -warnaserror
dotnet test Repo.slnx -c Release --no-build
bash scripts/validate-manifest.sh
bash scripts/package.sh
```

## Microsoft 365 specifics

- App manifest schema **1.29**; remote MCP via `agentConnectors[].toolSource.remoteMcpServer`.
- Ship `mcpToolDescription` + `toolDescription.json` (static `tools/list` snapshot); run `scripts/sync-tool-description.sh` when tools change.
- For `authorization.type` `None`, do **not** include `referenceId`.
- Do not add undeclared root manifest properties (`additionalProperties: false`).

Official references: [Configure remote MCP servers](https://learn.microsoft.com/en-us/plugins/configure-plugin-mcp-servers), [Package your plugin](https://learn.microsoft.com/en-us/plugins/package-plugin).