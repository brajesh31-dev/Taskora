# Task lifecycle

```mermaid
stateDiagram-v2
    [*] --> Open: Add nonempty text
    Open --> Completed: Select row
    Completed --> Open: Select row again
    Open --> Deleted: Select ×
    Completed --> Deleted: Select ×
    Deleted --> [*]
```

Each transition updates the list saved in browser storage. Reload restores open and completed rows. An empty task triggers an alert before a row is created.
