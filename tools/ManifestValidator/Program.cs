using CopilotPlugin.Fiverr.Tools.ManifestValidator;
using NJsonSchema.Validation;

var schemaPath = Environment.GetEnvironmentVariable("SCHEMA_PATH")
    ?? throw new InvalidOperationException("SCHEMA_PATH is not set");
var manifestPath = Environment.GetEnvironmentVariable("MANIFEST_PATH")
    ?? throw new InvalidOperationException("MANIFEST_PATH is not set");

var errors = await ManifestSchemaValidator.ValidateFilesAsync(schemaPath, manifestPath);
if (errors.Count > 0)
{
    Console.Error.WriteLine("Schema validation FAILED");
    foreach (ValidationError error in errors)
        Console.Error.WriteLine($"  {error.Path}: {error}");
    Environment.Exit(1);
}

Console.WriteLine("PASS: manifest validates against Microsoft Teams schema v1.29");
