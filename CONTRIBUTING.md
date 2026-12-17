# Contributing

Read [GOALS.md](GOALS.md), [SCOPE.md](SCOPE.md), [CONVENTIONS.md](CONVENTIONS.md), and [VERSIONING.md](VERSIONING.md).

Governance alignment with [csharp-oss-template](https://github.com/markheydon/csharp-oss-template): [plan/TEMPLATE_UPSTREAM.md](plan/TEMPLATE_UPSTREAM.md) and [.cursor/commands/sync-from-oss-template.md](.cursor/commands/sync-from-oss-template.md).

## Development

Use the [Dev Container](.devcontainer/devcontainer.json) for .NET 10 and `zip`/`curl`, or install the same locally.

```bash
bash scripts/verify-no-em-dash.sh
dotnet format Repo.slnx --verify-no-changes
dotnet build Repo.slnx -c Release -warnaserror
dotnet test Repo.slnx -c Release --no-build
bash scripts/validate-manifest.sh
bash scripts/package.sh
```

After `package.sh`, the upload artifact is `dist/fiverr-mcp-copilot.zip` (gitignored; also produced as a CI artifact).

## Pull requests

Follow [plan/PULL_REQUEST_POLICY.md](plan/PULL_REQUEST_POLICY.md) and [plan/LABEL_STRATEGY.md](plan/LABEL_STRATEGY.md).

By participating, you agree to [CODE_OF_CONDUCT.md](CODE_OF_CONDUCT.md).