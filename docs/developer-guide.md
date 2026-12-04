# Developer guide

Use a static development server as described in [installation](../INSTALLATION.md). Inspect task rows in browser developer tools. In the Application or Storage panel, inspect the `data` key for the active site. Use a disposable profile when exercising storage migration or removal.

Before publishing, run the checks in [testing](testing.md). Keep app assets relative and preserve the shape of saved task rows. See [implementation](implementation.md) for the current behavior.
