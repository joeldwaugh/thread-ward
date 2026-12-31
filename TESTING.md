# Testing

Wardthread suites run from `thread-ward/`. Each suite has its own pass or fail result. CI also lints the workflow files with zizmor.

The zizmor job and the CI summary job call the shared composite actions in [thread-architecture](https://github.com/joeldwaugh/thread-architecture), pinned to a full commit SHA. The job names stay `zizmor` and `CI summary`.

| Suite | What it proves | Artifact |
|---|---|---|
| zizmor | GitHub Actions workflows pass offline zizmor audits | `zizmor-results` |
| OPA runtime | Runtime Rego policies pass `opa check --strict` and `opa test` | `opa-runtime-results` |
| OPA admission | Admission Rego policies pass `opa check --strict` and `opa test` | `opa-admission-results` |
| pytest | Wardthread pytest suite | `pytest-results` |
| PEP both gates | Runtime and admission cases through OPA and Cedar together | `pep-both-results` |
| import smoke | Build the `thread-ward` wheel and sdist, install `thread-ward` alone, and fail if it imports Proofthread | `import-smoke-results` |
| CI summary | Combined result of the suites above | `ci-summary` |

Published test counts are valid only when they cite a GitHub Actions run URL for that commit.

```sh
pip install -e "./thread-ward[test]"
cd thread-ward
pytest
```

The architecture paper and Proofthread suites stay in their own repositories: [thread-architecture](https://github.com/joeldwaugh/thread-architecture) and [thread-proof](https://github.com/joeldwaugh/thread-proof).
