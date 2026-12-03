using Godot;
using ZeroTrace.Domain;

namespace ZeroTrace.Nex;

public partial class RecoveryFlowBridge : Node
{
    [Export] public bool SessionOnly { get; set; }

    private LocalPrototypeFlow? flow;

    public string Status { get; private set; } = "idle";

    public override void _Ready()
    {
        try
        {
            ILocalPrototypeProgressStore store = SessionOnly
                ? new SessionProgressStore()
                : new RecoveryProgressStore(ProjectSettings.GlobalizePath("user://recovery-progress-v1.json"));
            flow = new LocalPrototypeFlow(store);
        }
        catch (LocalPrototypePersistenceException)
        {
            // Keep the existing save available for repair. The player gets a localized failure state.
            Status = "load_failed";
        }
    }

    public bool Boot()
    {
        if (flow is null || !flow.BeginBoot() || !flow.CompleteBoot())
        {
            return false;
        }

        Status = "idle";
        return true;
    }

    public void PowerOff() => flow?.PowerOff();

    public bool OpenApp(string app)
    {
        var selection = app switch
        {
            "mail" => LocalPrototypeApp.Mail,
            "files" => LocalPrototypeApp.FileManager,
            "academy" => LocalPrototypeApp.Academy,
            _ => LocalPrototypeApp.None
        };

        return flow?.OpenApp(selection) ?? false;
    }

    public void Submit(string fileId)
    {
        if (flow is not null)
        {
            Status = flow.SubmitExerciseFile(fileId) switch
            {
                ExerciseSubmissionResult.Correct => "correct",
                ExerciseSubmissionResult.Incorrect => "incorrect",
                ExerciseSubmissionResult.AlreadyComplete => "already_complete",
                ExerciseSubmissionResult.PersistenceFailed => "save_failed",
                ExerciseSubmissionResult.AttemptLimitReached => "attempt_limit",
                _ => "invalid_selection"
            };
        }
    }

    public void Restart()
    {
        if (flow is not null)
        {
            Status = flow.RestartExercise() ? "idle" : "save_failed";
        }
    }

    public string ReadStatus() => Status;
    public int ReadAttempts() => flow?.AttemptCount ?? 0;
    public bool IsComplete() => flow?.ExerciseComplete ?? false;

    private sealed class SessionProgressStore : ILocalPrototypeProgressStore
    {
        private LocalPrototypeProgress progress = new();
        public LocalPrototypeProgress Load() => progress.Copy();
        public void Save(LocalPrototypeProgress next) => progress = next.Copy();
    }
}
