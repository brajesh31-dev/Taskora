# Security

Report vulnerabilities privately through [GitHub's private advisory form](https://github.com/brajesh31-dev/Taskora/security/advisories/new). If unavailable, contact the [maintainer](MAINTAINERS.md) privately. Include the affected revision, browser and relevant observations. Omit real task contents and credentials.

Taskora renders input as text. Restore parses the existing stored list in an inert template and creates fresh DOM nodes from task text and completion state. Browser storage is accessible to scripts on the same origin. Keep confidential information out of shared browser profiles.
