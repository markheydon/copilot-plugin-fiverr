# Security

## Reporting vulnerabilities

Report security issues in **this repository** through [GitHub private vulnerability reporting](https://github.com/markheydon/copilot-plugin-fiverr/security/advisories/new). Do not open a public issue for exploitable defects.

If private reporting is unavailable on your fork, contact the repository maintainer through a private channel and allow time for a fix before public disclosure.

## Secrets and credentials

- Do **not** commit API keys, tenant secrets, or personal access tokens.
- The Fiverr MCP connector in this package uses `authorization.type` `None`; the manifest should not contain vault `referenceId` values or OAuth client secrets.
- CI and local validation download the public Teams manifest schema URL; no Microsoft sign-in is required for `scripts/validate-manifest.sh`.

## Threat model (brief)

The shipped artifact is a static zip (`manifest.json` plus icons) pointing at `https://mcp.fiverr.com/mcp`. Tenant admins choose whether to install it. Users interact with Fiverr's hosted MCP over HTTPS after install; that trust boundary is Fiverr's infrastructure and Microsoft Copilot's connector runtime, not code in this repo.