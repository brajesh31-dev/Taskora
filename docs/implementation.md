# Implementation

| File or function | Responsibility |
| --- | --- |
| `index.html` | Landmarks, branding, input, list container and script loading |
| `style.css` | Original background, list markers, checked style and narrow layout |
| `createTask` | Creates a list item, applies checked state and appends the remove control |
| `addTask` | Rejects empty input, creates a row, clears input and saves |
| Delegated list click listener | Toggles a row or removes it using the event target |
| `saveData` | Serializes the current list to the `data` key |
| `showTask` | Reads stored markup in an inert template and reconstructs recognized task rows |

```mermaid
sequenceDiagram
    actor User
    participant Page
    participant Storage as localStorage
    User->>Page: Enter text and select Add Task
    Page->>Page: Validate and append a plain-text row
    Page->>Storage: Save list markup
    User->>Page: Reopen page
    Page->>Storage: Read saved markup
    Storage-->>Page: Stored list
    Page->>Page: Rebuild task rows
```
