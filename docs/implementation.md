# Implementation

| File or function | Responsibility |
| --- | --- |
| `index.html` | Landmarks, branding, input, list container and script loading |
| `style.css` | Original background, list markers, checked style and narrow layout |
| `createTask` | Creates a list item with named native action buttons and announced checked state |
| `addTask` | Handles form submit by keyboard or pointer, rejects blank text, creates a row and saves |
| Delegated list click listener | Toggles a row or removes it using the event target |
| `saveData` | Serializes a separate old-format list to the `data` key; reports blocked writes |
| `showTask` | Reads stored markup in an inert template and reconstructs recognized task rows |

```mermaid
sequenceDiagram
    actor User
    participant Page
    participant Storage as localStorage
    User->>Page: Submit the task with Enter or Add Task
    Page->>Page: Validate and append a plain-text row
    Page->>Storage: Save compatible legacy list markup
    alt Storage unavailable
        Page-->>User: Warn that changes may not persist
    end
    User->>Page: Reopen page
    Page->>Storage: Read saved markup
    Storage-->>Page: Stored list
    Page->>Page: Rebuild task rows
```
