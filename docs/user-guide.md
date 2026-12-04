# User guide

1. Open Taskora and enter a task description.
2. Select **Add Task**.
3. Select the task row to mark it complete. Select it again to reopen it.
4. Use **×** on the right of the row to remove it.
5. Reopen the same URL in the same browser profile to return to the saved list.

```mermaid
flowchart LR
    User(["User"]) --> Add(["Add a task"])
    User --> Toggle(["Complete or reopen a task"])
    User --> Remove(["Remove a task"])
    User --> Restore(["Reopen the saved list"])
    Add --> Store[("Browser storage")]
    Toggle --> Store
    Remove --> Store
    Store --> Restore
```
