# Versioning policy

**Project:** copilot-plugin-fiverr
**Last updated:** 2026-12-17

---

## Overview

Two version surfaces matter:

| Surface | Field / tag | Purpose |
| --- | --- | --- |
| App package | `version` in [src/package/manifest.json](src/package/manifest.json) | What admins see in the plugin package |
| Git / GitHub | Tags `v*.*.*` | Releases and attached `fiverr-mcp-copilot.zip` |

Follow [Semantic Versioning 2.0.0](https://semver.org/) for git tags. Keep manifest `version` aligned with the tag (without the `v` prefix), for example tag `v1.0.1` and manifest `"version": "1.0.1"`.

---

## Publishing

See [plan/RELEASE.md](plan/RELEASE.md). Pushing a `v*.*.*` tag runs the Release workflow, which tests, packages, creates a GitHub Release, and uploads `dist/fiverr-mcp-copilot.zip`.

---

## Revision history

| Date | Change | Reason |
| --- | --- | --- |
| 2026-12-17 | Initial policy | Product repo |