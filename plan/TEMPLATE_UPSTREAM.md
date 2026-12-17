# Template upstream

This repo inherits governance patterns from [markheydon/csharp-oss-template](https://github.com/markheydon/csharp-oss-template) (basic .NET OSS template). It is a **product** repo (Copilot plugin package), not a template fork, but keeps compatible agent skills, CI shape, and documentation conventions.

## Syncing governance from the template

Use the Cursor command [sync-from-oss-template](../.cursor/commands/sync-from-oss-template.md) or manually compare:

| Area | Upstream path | This repo |
| --- | --- | --- |
| Agent skills | `.agents/skills/` | Same layout |
| Cursor rules | `.cursor/rules/` | Prefer `markdown.mdc`, `adr.mdc`; omit or lightly adapt `csharp.mdc` / `testing.mdc` if unused |
| CI patterns | `.github/workflows/ci.yml` | Adapted: adds manifest validate + zip package |
| MSBuild / SDK | `Directory.Build.props`, `global.json`, `Directory.Packages.props` | Same pattern; fewer packages |
| Em dash check | `scripts/verify-no-em-dash.sh` | Same |

Do not copy Aspire, Spec Kit, or sample `src/Acme.Project` from the template into this repo.

## Product-specific paths (keep local)

- `src/package/` - Microsoft 365 app manifest and icons
- `docs/` - packaging and admin upload
- `scripts/package.sh`, `scripts/validate-manifest.sh`
- `tools/ManifestValidator/`