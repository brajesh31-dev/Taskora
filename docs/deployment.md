# GitHub Pages deployment

Taskora uses GitHub Actions as the Pages source. The deployment packages the original HTML, CSS, JavaScript, images and public metadata. It checks the live page and required assets after publishing.

```mermaid
flowchart LR
    Main["Push app changes to main"] --> Package["Validate and stage static files"]
    Package --> Artifact["Upload Pages artifact"]
    Artifact --> Deploy["Deploy to GitHub Pages"]
    Deploy --> Health["Check hosted HTML and assets"]
```

To verify a deployment, open the [Pages workflow](https://github.com/brajesh31-dev/Taskora/actions/workflows/deploy-pages.yml) and inspect the run for the intended revision. Open the [live app](https://brajesh31-dev.github.io/Taskora/), add a disposable task and confirm it persists across reload. For a rollback, revert the relevant source commits on `main` and deploy again.

The Pages site sits under `/Taskora/`, so app assets use relative paths. On a shared GitHub Pages origin, the browser storage key is shared with other pages on that origin.
