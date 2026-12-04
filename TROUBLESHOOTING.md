# Troubleshooting

| Symptom | Check |
| --- | --- |
| Page has no background or controls | Open the repository root and verify that `style.css`, `script.js` and `images/` are accessible. |
| Add shows an alert | Enter text before selecting **Add Task**. |
| Tasks are missing after reload | Check the origin, profile and site storage settings. |
| Pages serves an older build | Inspect the deployment workflow and verify the deployed revision. |
| Storage throws a browser error | Check private browsing and site-data policies. The interface has no storage-error message. |

See [deployment](docs/deployment.md) for hosted diagnostics and [support](SUPPORT.md) for reporting.
