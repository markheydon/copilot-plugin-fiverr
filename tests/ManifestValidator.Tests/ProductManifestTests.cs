using CopilotPlugin.Fiverr.Tools.ManifestValidator;

namespace CopilotPlugin.Fiverr.Tests.ManifestValidator;

public sealed class ProductManifestTests
{
    private const string SchemaUrl =
        "https://developer.microsoft.com/json-schemas/teams/v1.29/MicrosoftTeams.schema.json";

    [Fact]
    public async Task Product_manifest_validates_against_teams_schema_v1_29()
    {
        var repoRoot = RepoPaths.FindRepositoryRoot();
        var manifestPath = Path.Combine(repoRoot, "src", "package", "manifest.json");
        var schemaPath = Path.Combine(
            Path.GetTempPath(),
            "copilot-plugin-fiverr",
            "teams-schema-1.29.json");
        Directory.CreateDirectory(Path.GetDirectoryName(schemaPath)!);

        if (!File.Exists(schemaPath))
        {
            using var client = new HttpClient();
            var schemaJson = await client.GetStringAsync(SchemaUrl, TestContext.Current.CancellationToken);
            await File.WriteAllTextAsync(schemaPath, schemaJson, TestContext.Current.CancellationToken);
        }

        var errors = await ManifestSchemaValidator.ValidateFilesAsync(
            schemaPath,
            manifestPath,
            TestContext.Current.CancellationToken);
        Assert.Empty(errors);
    }
}
