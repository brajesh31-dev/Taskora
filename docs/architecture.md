# Architecture

Taskora runs inside one document. HTML provides a text input, a button and the list. CSS supplies the original visual layout and task markers. JavaScript owns the list's behavior and serializes its current state into browser storage.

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

A static server serves files when the browser opens the page. Task updates stay in the browser and do not call the host.
