# Testing

Use PowerShell 7 and a Chromium-based browser. Run these commands from the repository root.

```powershell
pwsh -NoProfile -File scripts/validate.ps1
pwsh -NoProfile -File scripts/browser-test.ps1
node --check script.js
node --check scripts/browser-test.js
```

The validator checks local links and app assets, parses indexed metadata and verifies the staged Pages inventory. The browser suite runs on a temporary copy with a disposable Chrome profile. It checks blank and whitespace-only input, task behavior, announced toggle state, reload persistence, legacy saved data, literal text, non-fatal storage write failure, the accessible input name, visible keyboard focus, and narrow-screen overflow.

For a manual check, run the [installation](../INSTALLATION.md) procedure and follow the [user guide](user-guide.md). Complete and remove a test entry, then reload the page. Review [known accessibility limits](../ACCESSIBILITY.md) with a keyboard and assistive technology as applicable.
