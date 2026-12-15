# User guide

1. Open Taskora and enter a task description.
2. Select **Add Task** or press Enter in the input.
3. Select the task row to mark it complete. Select again to reopen it. With a keyboard, focus the task name and press Enter or Space.
4. Use **×** on the right of the row to remove it, or focus that task’s remove button and press Enter or Space.
5. Reopen the same URL in the same browser profile to return to the saved list. If the browser cannot store changes, the page warns you; continue in the current tab and do not assume the list will survive a reload.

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
