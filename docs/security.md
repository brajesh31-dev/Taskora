# Security design

User input is assigned through `textContent`. The loader only uses an inert HTML template to read the existing storage format. It creates new list items and controls and transfers plain text and completion state. Stored DOM nodes are never inserted into the active page.

The Pages workflow deploys an explicit allowlist of files. CI runs with read-only repository access. The Pages deployment job requests only Pages and OpenID Connect permissions. The README status workflow has content write access for its generated section and uses the repository token, whose pushes do not trigger further workflows.

See [SECURITY](../SECURITY.md) to report a vulnerability.
