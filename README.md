![Taskora banner](assets/banner.svg)

# Taskora

[![Validation](https://github.com/brajesh31-dev/Taskora/actions/workflows/ci.yml/badge.svg)](https://github.com/brajesh31-dev/Taskora/actions/workflows/ci.yml)
[![GitHub Pages](https://github.com/brajesh31-dev/Taskora/actions/workflows/deploy-pages.yml/badge.svg)](https://github.com/brajesh31-dev/Taskora/actions/workflows/deploy-pages.yml)
[![Stars](https://img.shields.io/github/stars/brajesh31-dev/Taskora)](https://github.com/brajesh31-dev/Taskora/stargazers)

Taskora is a small to-do list for capturing tasks and tracking completion in one browser. It keeps the original application's yellow task panel and background, with keyboard access to task actions. Brajesh Kumar maintains the project. See [NOTICE](NOTICE.md) for original attribution.

[Open Taskora](https://brajesh31-dev.github.io/Taskora/) · [Read the user guide](docs/user-guide.md) · [Report an issue](https://github.com/brajesh31-dev/Taskora/issues)

## Contents

- [Overview and objectives](#-overview-and-objectives)
- [Features and usage](#-features-and-usage)
- [Architecture and data](#-architecture-and-data)
- [Repository structure](#-repository-structure)
- [Installation and configuration](#-installation-and-configuration)
- [Testing and deployment](#-testing-and-deployment)
- [Accessibility and security](#-accessibility-and-security)
- [Troubleshooting and limitations](#-troubleshooting-and-limitations)
- [Maintainer and contributions](#-maintainer-and-contributions)
- [Licensing](#-licensing)

## 🎯 Overview and objectives

A short list of pending tasks can get lost across notes or tabs. Taskora keeps entries and their completion state on one page. The project demonstrates DOM updates, event delegation and browser persistence with plain HTML, CSS and JavaScript. It opens in a current browser without package installation or a build.

## ✅ Features and usage

| Action | How it works |
| --- | --- |
| Add | Enter text and select **Add Task** or press Enter in the input. Blank input displays an alert. |
| Complete or reopen | Select the task row, or focus its task button and press Enter or Space. Completed text is struck through. |
| Delete | Select **×** at the right edge of a row, or focus the named remove button and press Enter or Space. |
| Restore | Reopen the page at the same origin in the same browser profile. |

![Taskora running in Chrome with one completed task and one open task](docs/images/taskora-desktop.png)

<details>
<summary>See the narrow browser layout</summary>

![Taskora in a narrow Chrome viewport](docs/images/taskora-narrow.png)

</details>

## 🧩 Architecture and data

| Layer | Technology | Responsibility |
| --- | --- | --- |
| Document | HTML | Input, task list, branding and page metadata |
| Presentation | CSS and local images | Layout, background and checked state |
| Behavior | Vanilla JavaScript | Add, toggle, remove, save and restore |
| Persistence | Web Storage | Saves task text and checked state under the `data` key in `localStorage` |

```mermaid
flowchart LR
    User --> Page["Taskora page"]
    Page --> JS["script.js"]
    JS --> DOM["Task list DOM"]
    JS --> Store["localStorage key data"]
    Store --> JS
```

On startup, JavaScript reads the stored list in an inert template and reconstructs task rows from text and completion state. Each add, toggle or removal serializes the resulting list back to the same key. Storage belongs to the browser origin and profile. Different ports and a local versus hosted URL can show different lists. If browser storage is blocked, the list still works in the current tab and warns that changes may be lost. See the [architecture](docs/architecture.md), [implementation](docs/implementation.md) and [storage guide](docs/storage.md).

## 📁 Repository structure

| Path | Contents |
| --- | --- |
| `index.html`, `style.css`, `script.js` | Original application entry points |
| `images/` | Original project images |
| `assets/` | Taskora visual identity and social metadata assets |
| `docs/` | User, developer and academic documentation, diagrams and screenshot |
| `scripts/` | Validation, Pages packaging and README status tooling |
| `.github/` | Workflows, templates and ownership configuration |

## 💻 Installation and configuration

Use a current browser with JavaScript and browser storage enabled. For a stable local origin, serve the repository root with a static server. For example, if Python 3 is installed:

```sh
python -m http.server 8000
```

Open `http://localhost:8000/`. The app has no environment variables or API credentials. Use the same host and port when returning to a local task list. See [installation](INSTALLATION.md) and [configuration](docs/configuration.md).

## 🚀 Testing and deployment

The repository checks source syntax, local references, metadata and browser behavior. Browser checks cover blank input, task creation, completion, reopening, removal, saved-list restoration, narrow layout and the task input's accessible name. See [testing](docs/testing.md).

GitHub Actions stages the original static application and publishes it directly to GitHub Pages. The deployment workflow checks the live entry point and application assets. See [deployment](docs/deployment.md).

<!-- taskora-status:start -->
| Stars | Forks | Documentation guides | CI | Pages |
| ---: | ---: | ---: | --- | --- |
| 0 | 0 | 11 | success | success |
<!-- taskora-status:end -->

## ♿ Accessibility and security

The task input and each task action have accessible names and visible keyboard focus. Use Enter to add, and Enter or Space on a task or its remove button. See [accessibility](ACCESSIBILITY.md).

Task text stays in browser storage. The hosted page does not use accounts, analytics or an application server. Clearing site data removes saved tasks. See [privacy](PRIVACY.md) and [security reporting](SECURITY.md).

## 🛠 Troubleshooting and limitations

If the list appears empty, check the browser profile, host and port. If tasks disappear after reopening, check whether your browser clears site data or blocks storage. See [troubleshooting](TROUBLESHOOTING.md) and [FAQ](FAQ.md).

The app has no task editing, deadlines, accounts, synchronization or backup/export feature. [Roadmap](ROADMAP.md) lists possible future work. [Academic presentation](docs/academic-presentation.md) includes a demonstration and viva questions.

## 👤 Maintainer and contributions

Brajesh Kumar, also known as **brajesh31** and **brajesh31-dev**, works across AI, full-stack engineering and developer experience.

[GitHub](https://github.com/brajesh31-dev) · [Portfolio and contact](https://brajesh31.com) · [LinkedIn](https://www.linkedin.com/in/brajesh-kumar-9b58651a8) · [Instagram](https://www.instagram.com/_brajesh31/) · [X](https://x.com/lord_Brajesh) · [Public contact channel](https://wa.me/919548797453)

Profile information and links are listed in the maintainer's [public profile repository](https://github.com/brajesh31-dev/brajesh31-dev). See [contributing](CONTRIBUTING.md), [authors](AUTHORS.md) and the [contribution report](CONTRIBUTION_REPORT.md).

## 📄 Licensing

The MIT license applies to authorized new contributions as described in [LICENSE](LICENSE). The supplied application's original copyright and asset provenance are recorded in [NOTICE](NOTICE.md) and [third-party licenses](THIRD_PARTY_LICENSES.md).
