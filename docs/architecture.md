# Architecture

Taskora runs inside one document. HTML provides a text input, a button and the list. CSS supplies the original visual layout and task markers. JavaScript owns the native form and list actions. It serializes the current task values into a compatible browser-storage snapshot rather than saving the DOM buttons.

![Taskora component and data-flow diagram](taskora-architecture.svg)

```mermaid
flowchart LR
    Browser["Web browser"]
    subgraph Document["Static document"]
      HTML["index.html"] --> CSS["style.css and images"]
      HTML --> JS["script.js"]
      JS --> Rows["Task rows and checked class"]
    end
    Browser --> HTML
    JS <--> Local["localStorage data key"]
```

A static server serves files when the browser opens the page. Task updates stay in the browser and do not call the host. If saving fails, the current view continues to accept actions and explains that the list may not persist. A failed initial read prevents the tab from replacing an unread list.
