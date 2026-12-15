# Task lifecycle

```mermaid
stateDiagram-v2
    [*] --> Open: Add nonempty text
    Open --> Completed: Select or activate task
    Completed --> Open: Activate the task again
    Open --> Deleted: Select ×
    Completed --> Deleted: Select ×
    Deleted --> [*]
```

Each transition updates the screen immediately. When browser storage is available, changes are also saved and reload restores open and completed rows. A storage warning means the visible list may be temporary. Blank input triggers an alert before a row is created.
