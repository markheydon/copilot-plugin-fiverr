> Coding and design conventions for this repository.

# Conventions

**Project:** copilot-plugin-fiverr
**Last updated:** 2026-12-17

When in doubt, follow this file. Significant architecture changes need an ADR.

---

## Project structure

This repository ships a **Microsoft 365 app package**, not a NuGet library. .NET exists only for manifest schema validation and CI.

```text
src/package/                  # manifest.json and icons (ZIP contents)
tools/ManifestValidator/      # Teams app manifest 1.29 validator (console)
tests/ManifestValidator.Tests/
docs/                         # Packaging, validation, admin upload
scripts/                      # package.sh, validate-manifest.sh, verify-no-em-dash.sh
plan/                         # Releases, PR policy, template upstream notes
adr/                          # Architectural decision records
dist/                         # fiverr-mcp-copilot.zip (gitignored build output)
```

Governance for agents and contributors: [AGENTS.md](AGENTS.md), [GOALS.md](GOALS.md), [SCOPE.md](SCOPE.md).

---

## Microsoft 365 package

- Manifest schema **1.29**; remote MCP via `agentConnectors[].toolSource.remoteMcpServer`.
- Fiverr endpoint: `https://mcp.fiverr.com/mcp` with `authorization.type` `None` (omit `referenceId` for `None`).
- Include `mcpToolDescription` pointing at `toolDescription.json`; regenerate with `scripts/sync-tool-description.sh` when Fiverr changes tools.
- Do not add undeclared root manifest properties (`additionalProperties: false` on the schema).
- Bump `version` in [`src/package/manifest.json`](src/package/manifest.json) when releasing; keep git tags `v*.*.*` aligned per [VERSIONING.md](VERSIONING.md).

---

## Target framework

- **`net10.0`** on the validator and tests; pin the SDK band in [`global.json`](global.json) with `rollForward: latestPatch`.

---

## C# patterns (validator tool)

- **Async/await** for I/O; propagate `CancellationToken` on public async APIs.
- **Nullable reference types** enabled ([`Directory.Build.props`](Directory.Build.props)).
- **Treat warnings as errors** in all projects.
- Keep [`tools/ManifestValidator/Program.cs`](tools/ManifestValidator/Program.cs) thin; put validation logic in `ManifestSchemaValidator`.
- **NuGet:** central versions in [`Directory.Packages.props`](Directory.Packages.props) only; do not add packages without maintainer intent (validator depends on NJsonSchema only).

---

## Testing

- **xUnit v3** with Microsoft.Testing.Platform ([`global.json`](global.json)).
- **NSubstitute** when mocks are required.
- **Built-in `Assert` only** - no FluentAssertions, Shouldly, Moq, NUnit, or MSTest.
- Test classes: `[ClassName]Tests`. Test methods: `Method_State_Expected`.
- Product manifest validation: [`tests/ManifestValidator.Tests/`](tests/ManifestValidator.Tests/).

---

## Documentation

- UK English in docs and comments.
- Do not use the em dash (Unicode U+2014) in user-facing text, code comments, or documentation in product scope (`src/`, `tests/`, `tools/`, `docs/`, `adr/`, and related root markdown). Use spaced ASCII hyphen ` - ` for prose breaks; use a single `-` for empty or missing UI values (for example table placeholders). Run [`scripts/verify-no-em-dash.sh`](scripts/verify-no-em-dash.sh) before large doc edits. To drop the CI check, delete [`.github/workflows/no-em-dash.yml`](.github/workflows/no-em-dash.yml).
- User-facing operational guides live in [`docs/`](docs/); see [docs/README.md](docs/README.md) and the `project-documentation` skill in [`.agents/skills/`](.agents/skills/).