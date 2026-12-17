using NJsonSchema;
using NJsonSchema.Validation;

namespace CopilotPlugin.Fiverr.Tools.ManifestValidator;

public static class ManifestSchemaValidator
{
    public static async Task<IReadOnlyList<ValidationError>> ValidateFilesAsync(
        string schemaFilePath,
        string manifestFilePath,
        CancellationToken cancellationToken = default)
    {
        var schemaJson = await File.ReadAllTextAsync(schemaFilePath, cancellationToken);
        var manifestJson = await File.ReadAllTextAsync(manifestFilePath, cancellationToken);
        return await ValidateJsonAsync(schemaJson, manifestJson, cancellationToken);
    }

    public static async Task<IReadOnlyList<ValidationError>> ValidateJsonAsync(
        string schemaJson,
        string manifestJson,
        CancellationToken cancellationToken = default)
    {
        cancellationToken.ThrowIfCancellationRequested();
        var schema = await JsonSchema.FromJsonAsync(schemaJson, cancellationToken);
        return [.. schema.Validate(manifestJson)];
    }
}
