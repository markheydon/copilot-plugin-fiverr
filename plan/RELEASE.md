# Release runbook

Maintainer guide for tag-based GitHub Releases with the plugin zip. Policy: [VERSIONING.md](../VERSIONING.md).

## Steps

1. Ensure `main` is green on CI.
2. Bump `version` in `src/package/manifest.json` to match the release (for example `1.0.1`).
3. Merge release changes.
4. Tag and push: `git tag v1.0.1 && git push origin v1.0.1`
5. Confirm the Release workflow on GitHub Actions.
6. Download `fiverr-mcp-copilot.zip` from the GitHub Release assets (or run `scripts/package.sh` locally from the tag).
7. Upload to Microsoft 365 admin center if deploying to a tenant ([docs/admin-upload.md](../docs/admin-upload.md)).

The Release workflow runs tests, `validate-manifest.sh`, `package.sh`, creates the GitHub Release, and attaches the zip.