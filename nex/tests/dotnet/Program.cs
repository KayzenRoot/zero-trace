using System;
using System.IO;
using ZeroTrace.Domain;
using ZeroTrace.Nex;

var temp = Directory.CreateTempSubdirectory("zero-trace-nex-smoke-");
try
{
    var path = Path.Combine(temp.FullName, "progress.json");
    var flow = Boot(path);
    Require(flow.AttemptCount == 0 && !flow.ExerciseComplete, "fresh progress");
    Require(flow.SubmitExerciseFile("briefing") == ExerciseSubmissionResult.Incorrect, "retryable attempt");
    Require(flow.SubmitExerciseFile("recovery_manifest") == ExerciseSubmissionResult.Correct, "correct attempt");

    var second = Boot(path);
    Require(second.ExerciseComplete && second.AttemptCount == 2, "new instance round trip");
    Require(second.SubmitExerciseFile("briefing") == ExerciseSubmissionResult.AlreadyComplete, "repeat submission");
    Require(second.AttemptCount == 2, "idempotent repeat");

    // Fail a real replacement on Windows by leaving the previous save open without delete sharing.
    if (OperatingSystem.IsWindows())
    {
        using var retained = File.Open(path, FileMode.Open, FileAccess.Read, FileShare.Read);
        Require(!second.RestartExercise() && second.LastPersistenceFailed, "rejected replacement");
        Require(second.ExerciseComplete && Boot(path).ExerciseComplete, "last committed save preserved");
    }

    Require(second.RestartExercise(), "replacement after failure");
    var reset = Boot(path);
    Require(!reset.ExerciseComplete && reset.AttemptCount == 0, "reset persisted");

    var obstructed = Path.Combine(temp.FullName, "obstructed.json");
    var first = Boot(obstructed);
    Directory.CreateDirectory(obstructed);
    Require(first.SubmitExerciseFile("recovery_manifest") == ExerciseSubmissionResult.PersistenceFailed,
        "real first save failure");
    Require(!first.ExerciseComplete && first.AttemptCount == 0, "failed save leaves in-memory state unchanged");
    Directory.Delete(obstructed);
    File.WriteAllText(obstructed + ".orphan.pending", """{"version":1,"complete":true,"attempts":1}""");
    var retry = Boot(obstructed);
    Require(!retry.ExerciseComplete && retry.AttemptCount == 0, "pending candidate ignored after reopen");
    Require(retry.SubmitExerciseFile("recovery_manifest") == ExerciseSubmissionResult.Correct, "first-save retry");

    var damaged = Path.Combine(temp.FullName, "damaged.json");
    File.WriteAllText(damaged, """{"version":99,"complete":true,"attempts":1}""");
    try
    {
        _ = Boot(damaged);
        throw new InvalidOperationException("incompatible progress was accepted");
    }
    catch (LocalPrototypePersistenceException)
    {
        Require(File.ReadAllText(damaged).Contains("\"version\":99"), "original damaged bytes retained");
    }

    Require(StableIdentifier.TryParse("8b7f3081-79c1-4ebe-a17c-4ab7007a1cd2", out var id) && id.IsValid,
        "existing domain identifier linked");
    Console.WriteLine("ZT_NEX_DOTNET_SMOKE_OK domain, rejection, retry, replacement, reopen, schema");
}
finally
{
    foreach (var file in temp.EnumerateFiles())
    {
        file.Delete();
    }

    // All fixtures are sibling files. Never recurse through a path created by a fixture.
    foreach (var obstruction in temp.EnumerateDirectories())
    {
        obstruction.Delete();
    }

    temp.Delete();
}

static LocalPrototypeFlow Boot(string path)
{
    var flow = new LocalPrototypeFlow(new RecoveryProgressStore(path));
    Require(flow.BeginBoot() && flow.CompleteBoot() && flow.OpenApp(LocalPrototypeApp.FileManager), "boot");
    return flow;
}

static void Require(bool condition, string check)
{
    if (!condition)
    {
        throw new InvalidOperationException(check);
    }
}
