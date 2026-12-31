# Security

## Reporting a vulnerability

Report suspected vulnerabilities privately. Do not open a public GitHub issue
for a security report.

Use GitHub private vulnerability reporting on this repository:

https://github.com/joeldwaugh/thread-ward/security/advisories/new

Include the affected path, the commit SHA, and a short description of the
impact. Do not include live credentials, customer data, or exploit payloads
beyond what is needed to reproduce the issue.

## Scanning

This repository scans every pull request and every push to `main`. A weekly
schedule repeats the ingest scans and adds a full-history secret scan.
OpenSSF Scorecard runs in its own workflow.

The gate fails on:

- a new high or critical finding that is not in [`security/baseline.json`](security/baseline.json)
- any secret finding that is not a documented fixture exclusion or a triaged baseline entry

The Semgrep Telegram-key hits in `thread-ward/policies/admission/cases.json`
and `thread-ward/policies/admission/admission_test.rego` are triaged false
positives: the matches are sha256 digest fixtures used to test digest
pinning, not Telegram tokens.

Published finding counts are valid only when they cite a GitHub Actions run
URL for that commit. See [TESTING.md](TESTING.md) and
[docs/security-scanning.md](docs/security-scanning.md).

The architecture paper, THREAD specification, and shared contracts stay in
[Agentic-AI-Control-Plane](https://github.com/joeldwaugh/Agentic-AI-Control-Plane).
Proofthread stays in [joeldwaugh/thread-proof](https://github.com/joeldwaugh/thread-proof).
