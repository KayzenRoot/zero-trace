using System;
using System.IO;
using System.Text.Json;
using ZeroTrace.Domain;

namespace ZeroTrace.Nex;

public sealed class RecoveryProgressStore(string destination) : ILocalPrototypeProgressStore
{
    private const int SchemaVersion = 1;
    private const int MaximumSaveBytes = 4096;
    private readonly string path = Path.GetFullPath(destination);

    public LocalPrototypeProgress Load()
    {
        try
        {
            using var stream = File.Open(path, FileMode.Open, FileAccess.Read, FileShare.Read);
            if (stream.Length is <= 0 or > MaximumSaveBytes)
            {
                throw new LocalPrototypePersistenceException("Invalid NEX progress size.");
            }

            using var document = JsonDocument.Parse(stream);
            var root = document.RootElement;
            if (root.ValueKind != JsonValueKind.Object ||
                !root.TryGetProperty("version", out var version) ||
                version.ValueKind != JsonValueKind.Number ||
                !version.TryGetInt32(out var schema) || schema != SchemaVersion ||
                !root.TryGetProperty("complete", out var completion) ||
                completion.ValueKind is not (JsonValueKind.True or JsonValueKind.False) ||
                !root.TryGetProperty("attempts", out var attempts) ||
                attempts.ValueKind != JsonValueKind.Number ||
                !attempts.TryGetInt32(out var count))
            {
                throw new LocalPrototypePersistenceException("Invalid NEX progress format or version.");
            }

            var progress = new LocalPrototypeProgress { exerciseComplete = completion.GetBoolean(), attemptCount = count };
            Validate(progress);
            return progress;
        }
        catch (FileNotFoundException)
        {
            return new LocalPrototypeProgress();
        }
        catch (DirectoryNotFoundException)
        {
            return new LocalPrototypeProgress();
        }
        catch (Exception exception) when (exception is IOException or UnauthorizedAccessException or JsonException)
        {
            throw new LocalPrototypePersistenceException("NEX progress could not be read.", exception);
        }
    }

    public void Save(LocalPrototypeProgress progress)
    {
        ArgumentNullException.ThrowIfNull(progress);
        Validate(progress);
        var pending = $"{path}.{Guid.NewGuid():N}.pending";
        var staged = false;
        try
        {
            Directory.CreateDirectory(Path.GetDirectoryName(path)!);
            using (var stream = new FileStream(pending, FileMode.CreateNew, FileAccess.Write, FileShare.None))
            {
                staged = true;
                JsonSerializer.Serialize(stream, new
                {
                    version = SchemaVersion,
                    complete = progress.exerciseComplete,
                    attempts = progress.attemptCount
                });
                stream.Flush(flushToDisk: true);
            }

            // Only the destination is read. A failed or interrupted write never promotes a pending file.
            File.Move(pending, path, overwrite: true);
            staged = false;
        }
        catch (Exception exception) when (exception is IOException or UnauthorizedAccessException)
        {
            throw new LocalPrototypePersistenceException("NEX progress could not be committed.", exception);
        }
        finally
        {
            if (staged)
            {
                try { File.Delete(pending); }
                catch (Exception exception) when (exception is IOException or UnauthorizedAccessException) { }
            }
        }
    }

    private static void Validate(LocalPrototypeProgress progress)
    {
        if (progress.attemptCount < 0 || (progress.exerciseComplete && progress.attemptCount == 0))
        {
            throw new LocalPrototypePersistenceException("Invalid NEX progress values.");
        }
    }
}
