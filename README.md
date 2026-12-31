# Wardthread

[![CI](https://github.com/joeldwaugh/thread-ward/actions/workflows/ci.yml/badge.svg)](https://github.com/joeldwaugh/thread-ward/actions/workflows/ci.yml)

Wardthread is the Agentic AI Control Plane runtime: THREAD Run ID identity, the tool gateway, signing, and the runtime and admission policies.

**Author:** Joel D. Waugh

**Licence:** Dual-licensed. Prose, specifications, and documentation are under Creative Commons Attribution-NonCommercial 4.0 International (CC BY-NC 4.0). Code, policies, JSON schemas, scripts, and tests are under Apache License 2.0. See [LICENSE](LICENSE).

This repository was split from Agentic-AI-Control-Plane (now [thread-architecture](https://github.com/joeldwaugh/thread-architecture)) at commit `db42646a17c45ff64c1f632ed30c704bcf888e41`. That repository remains the home of the architecture paper, the THREAD Run ID specification, and the shared THREAD Run ID contracts. Proofthread is the proofing framework and testbed in [joeldwaugh/thread-proof](https://github.com/joeldwaugh/thread-proof). Chartthread is the Cyber Knowledge Graph (`joeldwaugh/thread-chart`). THREAD Run ID is the workflow-ID and delegation-chain specification.

**THREAD Architecture names.** Public names are Wardthread, Proofthread, Chartthread, Guardloom, and Lurethread. Code names are `thread_ward`, `thread_proof`, `thread_chart`, `thread_loom`, and `thread_lure`. The Wardthread distribution is `thread-ward` and the import package is `thread_ward`. Compatibility aliases `proofing.<module>` and `thread_proof.<module>` ship only in the Proofthread distribution.

## Contents

| Path | What it covers |
|---|---|
| [thread-ward/](thread-ward/README.md) | Wardthread runtime package, policies, and tests |
| [docs/history-map.md](docs/history-map.md) | How this repository's history was split from Control Plane |
| [docs/security-scanning.md](docs/security-scanning.md) | Open-source vulnerability scanning, gating, and triage |
| [TESTING.md](TESTING.md) | How to verify a claimed test result against a GitHub Actions run |
| [THIRD-PARTY-NOTICES.md](THIRD-PARTY-NOTICES.md) | Third-party dependencies and referenced frameworks |
| [NOTICE.md](NOTICE.md) | Short third-party credit list |
| [SECURITY.md](SECURITY.md) | Private vulnerability reporting and scanning summary |

The Control Plane architecture paper, THREAD Run ID specification, Chartthread audit-ref contract, and canonical `contracts/` schemas remain in [thread-architecture](https://github.com/joeldwaugh/thread-architecture). Proofthread consumes this package.

## Install

Requires Python 3.11+ and [OPA](https://www.openpolicyagent.org/) 1.x on `PATH`.

```sh
python3 -m venv .venv
. .venv/bin/activate
pip install -e "./thread-ward[test]"
cd thread-ward
pytest
```

## Frozen wire identifiers

These identifiers stay unchanged: `thread.run_id`, `thread.parent_run_id`, `thread.*` OpenTelemetry attributes, `THREAD_PROFILE`, `THREAD_MAX_DELEGATION_DEPTH`, `THREAD_RUN_ID`, `thread.baggage.run.id`, Rego package `proofing.runtime`, Cedar and Rego rule IDs including `thread_profile` and `thread_required`, `thread-workflow-id`, documented module path `proofing.thread`, `PROOFING_HOME` as a Proofthread identifier, and graph format `atlas-jsonl/1`.

## Third-party components

This repository does not vendor third-party source. Runtime and test dependencies, and the external tools CI invokes, are credited in [THIRD-PARTY-NOTICES.md](THIRD-PARTY-NOTICES.md).

| Component | Role | License |
|---|---|---|
| [jsonschema](https://github.com/python-jsonschema/jsonschema) | Declared JSON Schema dependency | MIT |
| [cedarpy](https://github.com/k9securityio/cedar-py) | Cedar policy evaluation | Apache-2.0 |
| [Cedar](https://github.com/cedar-policy/cedar) | Policy language used by `.cedar` files | Apache-2.0 |
| [cryptography](https://github.com/pyca/cryptography) | Ed25519 signing and JWS | Apache-2.0 OR BSD-3-Clause |
| [PyYAML](https://pyyaml.org/) | YAML loading | MIT |
| [pytest](https://github.com/pytest-dev/pytest) | Test runner | MIT |
| [hatchling](https://github.com/pypa/hatch) | Build backend | MIT |
| [sigstore](https://github.com/sigstore/sigstore-python) | Optional keyless signature verification | Apache-2.0 |
| [Open Policy Agent](https://github.com/open-policy-agent/opa) | Runtime and admission policy tests | Apache-2.0 |
| [zizmor](https://github.com/zizmorcore/zizmor) | Offline workflow lint | MIT |
| [gitleaks](https://github.com/gitleaks/gitleaks) | Secret scan | MIT |
| OpenSSF Scorecard, CodeQL, Semgrep, Bandit, OSV-Scanner, pip-audit, Trivy | CI scanning | See THIRD-PARTY-NOTICES.md |

Cited, not vendored: SPIFFE / SPIRE JWT-SVID, IETF RFC 7515, RFC 8693, RFC 8785, and RFC 9334, OpenTelemetry GenAI attribute names, and the Chartthread `atlas-jsonl/1` export format.
