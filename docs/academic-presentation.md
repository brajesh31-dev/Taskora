# Academic presentation

## Abstract

Taskora demonstrates a personal checklist using HTML, CSS, vanilla JavaScript and Web Storage. Users add, complete, reopen and remove tasks in one browser. The implementation uses DOM events to update and persist the list without a backend.

## Objectives and methodology

- Capture a task from one text field and display it immediately.
- Model two task states using the checked CSS class.
- Preserve list state across navigation at the same origin.
- Demonstrate behavior through repeatable browser checks.

The original application supplies the interface, interaction model and browser storage. Repository enhancements provide branding, safer text rendering, documentation, browser checks and a static deployment pipeline. Individual original contributions cannot be recovered from the supplied checkout. See [attribution](../CONTRIBUTION_REPORT.md).

## Demo

Open the deployed app. Add two entries, mark one complete and reload to demonstrate persistence. Reopen the completed entry and remove the other. Walk through the [architecture](architecture.md), [task lifecycle](task-lifecycle.md) and [implementation](implementation.md).

## Viva questions

| Question | Answer |
| --- | --- |
| Why does the list survive a reload? | JavaScript reads the list from origin-scoped browser storage at startup. |
| Why use an event listener on the list? | Newly created rows can share the same delegated click handler. |
| How does the app render a checked task? | A CSS class controls the marker and strikethrough. |
| How does it restore legacy entries safely? | It reads saved markup in an inert template and rebuilds each row as text. |
| Why can Pages host it? | Runtime behavior needs only static files and browser APIs. |

## Limitations and future work

The app has no synchronization or task editing. Completion and removal require a pointer. Potential next steps are described in the [roadmap](../ROADMAP.md).
