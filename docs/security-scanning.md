# Security scanning

This repository scans every pull request and every push to `main`. A weekly
schedule repeats the same ingest scans and adds a full-history secret scan.
OpenSSF Scorecard runs in its own `scorecard` workflow on pull requests,
pushes to `main`, the weekly schedule, and `workflow_dispatch`.

Published finding counts are valid only when they cite a GitHub Actions run
URL for that commit. See [TESTING.md](../TESTING.md).

## What blocks and what is advisory

The gate fails only on:

- a **new** high or critical finding that is not in [`security/baseline.json`](../security/baseline.json)
- any secret finding that is not a documented fixture exclusion or a triaged baseline entry

Everything else is advisory and is uploaded to GitHub code scanning as SARIF
when the tool can emit SARIF. Each tool also stores its raw report as a
90-day workflow artifact.

A baseline entry is allowed only after triage, and each entry has a one-line
justification. Rules are never disabled globally.

## Baseline

The Semgrep Telegram-key hits in `thread-ward/policies/admission/cases.json`
and `thread-ward/policies/admission/admission_test.rego` are false positives.
The matches are sha256 digest fixtures used to test digest pinning, not
Telegram tokens.

## Tools

| Tool | What it catches | Blocks |
|---|---|---|
| CodeQL `security-extended` | Python and GitHub Actions bugs | New high/critical |
| Semgrep CE | Python, secrets, OWASP Top 10, and Actions patterns | New high/critical and secret-rule hits |
| Bandit | Python AST issues | New high |
| OSV-Scanner | Known vulns in the resolved Python extras | New high/critical |
| pip-audit | PyPI advisories in the same resolved extras | New high/critical |
| dependency-review | New vulnerable dependencies on pull requests | High or critical |
| gitleaks | Secrets in the PR diff or current tree; weekly full history | Any remaining secret hit |
| Trivy | Filesystem vulns/secrets and config misconfig | New high/critical and secrets |
| OpenSSF Scorecard | Supply-chain posture | Never; SARIF only |

Python dependencies are version ranges in `thread-ward/pyproject.toml`.
`thread-ward/requirements.txt` is the hashed lockfile for all supported extras.
CI installs it with `pip --require-hashes`. OSV-Scanner reads the lockfile.
pip-audit reads pins exported from the lockfile.

## Language coverage guard

The `language-coverage` job detects languages and package manifests and
compares that set to [`security/language-coverage.yml`](../security/language-coverage.yml).
Today the map covers Python, GitHub Actions, Open Policy Agent, Cedar, and
Shell. A fixture under `security/fixtures/language-coverage/uncovered-rust/`
proves that adding a `Cargo.toml` and `.rs` file trips the guard. That
fixture is ignored by the live repository scan.

## How to triage

1. Open the **security-scan summary** job for the commit and download the
   90-day artifacts.
2. Read the tool job summary. It lists severity, rule id, path, and line.
3. If the finding is a true positive in production code, fix it.
4. If it is a false positive, add one baseline row with a one-line justification. Do not disable the rule.
5. Re-run the workflow and cite the new run URL.
