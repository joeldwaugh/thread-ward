# Third-party notices

This file inventories every third-party dependency, vendored file, dataset, and referenced framework used or cited by this repository. Every reuse of someone else's open source is credited here.

This repository does **not** vendor MITRE ATLAS, ATT&CK, D3FEND, OCSF, OpenTelemetry, NIST, CoSAI, OWASP, SPIRE, or Chartthread data or code. Technique identifiers, control names, and short citations appear where Wardthread implements THREAD Run ID identity and gateway behaviour.

There is no `sources/` directory in this repository.

Licenses below were read from the publishers' repositories or package metadata on 29 December 2026. **This is a working note, not legal advice. Re-check the publisher's current terms before redistributing.**

The repository itself stays dual-licensed: Apache-2.0 for code, policies, and schemas; CC BY-NC 4.0 for prose. See [LICENSE](LICENSE).

## Vendored files

None. No third-party source, schema dump, or dataset is committed.

## Runtime and test dependencies (`thread-ward/pyproject.toml`)

| Component | Role | License | Attribution |
|---|---|---|---|
| [jsonschema](https://github.com/python-jsonschema/jsonschema) | Declared JSON Schema dependency | MIT | Copyright jsonschema contributors |
| [cedarpy](https://github.com/k9securityio/cedar-py) | Cedar policy evaluation | Apache-2.0 | k9securityio; Cedar engine from [cedar-policy/cedar](https://github.com/cedar-policy/cedar) (Apache-2.0) |
| [cryptography](https://github.com/pyca/cryptography) | Ed25519 signing, JWT-SVID and token-exchange JWS | Apache-2.0 OR BSD-3-Clause | PyCA |
| [PyYAML](https://pyyaml.org/) | YAML loading | MIT | Copyright Kirill Simonov and PyYAML contributors |
| [pytest](https://github.com/pytest-dev/pytest) | Test runner (`[test]` extra) | MIT | pytest-dev |
| [hatchling](https://github.com/pypa/hatch) | Build backend | MIT | PyPA |

## Optional extras (not installed by default, not vendored)

| Component | Role | License | Attribution |
|---|---|---|---|
| [sigstore](https://github.com/sigstore/sigstore-python) | Optional keyless signature verification | Apache-2.0 | Sigstore project |

## External tools invoked by tests or CI

| Component | Role | License | Attribution |
|---|---|---|---|
| [Open Policy Agent](https://github.com/open-policy-agent/opa) | Runtime and admission policy tests (`1.23.3`) | Apache-2.0 | Styra / CNCF OPA project |
| [zizmor](https://github.com/zizmorcore/zizmor) | Offline lint of GitHub Actions workflows in CI (`v1.34.0`) | MIT | zizmor contributors |
| [CodeQL Action](https://github.com/github/codeql-action) | SAST for Python and GitHub Actions (`v4.39.7`) | MIT | GitHub |
| [Semgrep CE](https://github.com/semgrep/semgrep) | Pattern SAST in CI (`1.190.0`) with public registry rulesets | LGPL-2.1 | Semgrep contributors. Registry rules keep their publisher terms. |
| [Bandit](https://github.com/PyCQA/bandit) | Python SAST in CI (`1.9.4`) | Apache-2.0 | PyCQA |
| [OSV-Scanner](https://github.com/google/osv-scanner) and [osv-scanner-action](https://github.com/google/osv-scanner-action) | Dependency vulnerability scan (`v2.8.1`) | Apache-2.0 | Google LLC |
| [pip-audit](https://github.com/pypa/pip-audit) | PyPI advisory scan of resolved extras (`2.10.1`) | Apache-2.0 | PyPA |
| [dependency-review-action](https://github.com/actions/dependency-review-action) | Pull-request dependency review (`v5.0.1`) | MIT | GitHub |
| [gitleaks](https://github.com/gitleaks/gitleaks) | Secret scan of diffs and weekly full history (`v8.30.1`) | MIT | Gitleaks contributors |
| [Trivy](https://github.com/aquasecurity/trivy) and [trivy-action](https://github.com/aquasecurity/trivy-action) | Filesystem and config scan (`trivy-action v0.36.0`, Trivy `v0.77.0`) | Apache-2.0 | Aqua Security |
| [OpenSSF Scorecard Action](https://github.com/ossf/scorecard-action) | Supply-chain posture scan (`v2.6.0`) | Apache-2.0 | OpenSSF |
| [OSV.dev](https://osv.dev) | Alias lookup used to group dependency advisories into one GitHub Issue | CC-BY-4.0 data; API terms apply | Open Source Vulnerabilities project |
| [PyYAML](https://github.com/yaml/pyyaml) | Reads `security/language-coverage.yml` in the language-coverage job (`6.0.3`) | MIT | PyYAML contributors |
| [Cedar](https://github.com/cedar-policy/cedar) | Policy language used by `.cedar` files | Apache-2.0 | Cedar Policy project |
| [Cosign](https://github.com/sigstore/cosign) | Optional Sigstore verification path | Apache-2.0 | Sigstore project |
| Python 3.11+ | Runtime | PSF License | Python Software Foundation |

## Referenced frameworks and standards

These works are cited. Their texts and datasets are not redistributed here.

| Work | Publisher | License or terms | How this repo uses it |
|---|---|---|---|
| OpenTelemetry GenAI semantic conventions | OpenTelemetry | Apache-2.0 | Trace attribute names, including `gen_ai.run.id` |
| SPIFFE / SPIRE JWT-SVID | CNCF | Apache-2.0 | Workload identity shape. This repo does not vendor SPIRE |
| W3C Trace Context and W3C Baggage | W3C | W3C Document License | Trace identity and correlation-only propagation of `gen_ai.run.id` |
| IETF RFC 9334, RFC 8693, RFC 8707, RFC 8785, RFC 7515 | IETF | IETF Trust Legal Provisions | Citations; RFC 8693 token exchange; RFC 7515 compact JWS; RFC 8785 names the digest canonicalization |
| OAuth Actor Profile for Delegation; Transaction Tokens | IETF drafts | IETF Trust Legal Provisions | Nested `act` chains and per-request `txn` context in THREAD Run ID |
| Keylime | Keylime project | Apache-2.0 | Cited as the planned TPM attestation verifier. This package ships a stub only and does not vendor Keylime |
| Chartthread `atlas-jsonl/1` | joeldwaugh/thread-chart | Same dual license as that repository | Graph export format consumed by `thread_ward.graph` |

## Companion repositories

| Repository | Relationship | License |
|---|---|---|
| [thread-architecture](https://github.com/joeldwaugh/thread-architecture) | Architecture paper, THREAD Run ID specification, shared contracts, and source of this split at `db42646a17c45ff64c1f632ed30c704bcf888e41`. Formerly Agentic-AI-Control-Plane. | Apache-2.0 for code; CC BY-NC 4.0 for docs |
| [thread-proof](https://github.com/joeldwaugh/thread-proof) | Proofthread proofing framework and testbed; depends on this package | Apache-2.0 for code; CC BY-NC 4.0 for docs |
| [Cyber-Knowledge-Graph](https://github.com/joeldwaugh/thread-chart) | Chartthread graph; consumes signed `gateway_audit_ref` records | Apache-2.0 for code; CC BY-NC 4.0 for docs |
| [Guardloom](https://github.com/joeldwaugh/thread-loom) | Guardloom SOC; consumes THREAD Run ID field names. Historical provenance pin `bdb4739` | See that repository |

## Marks

OWASP, OCSF, OpenTelemetry, CoSAI, NIST, CISA, and MCP names belong to their owners. This project is not affiliated with or endorsed by any of them.
