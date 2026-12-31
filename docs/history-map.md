# History map

This file records how `joeldwaugh/thread-ward` history was split from Control Plane.

## Source

| Field | Value |
|---|---|
| Source repository | `https://github.com/joeldwaugh/Agentic-AI-Control-Plane` (now `https://github.com/joeldwaugh/thread-architecture`) |
| Source branch | `main` |
| Source commit | `db42646a17c45ff64c1f632ed30c704bcf888e41` |
| Source commit subject | Move Proofthread out of the Control Plane and keep required checks. (#65) |
| Filter tool | `git-filter-repo` 2.47.0 |
| Final tree rule | Keep the `thread-ward/` directory so package paths stay stable |
| Seed `main` | `139cade3610220242d50f75ededb95a35b388491` |

The clone used for the split was:

```sh
git clone --no-local --single-branch --branch main https://github.com/joeldwaugh/Agentic-AI-Control-Plane.git cp-github
# The source repository is now https://github.com/joeldwaugh/thread-architecture. The old URL redirects.
```

That clone contained 25 commits, all on `main`, and `HEAD` was `db42646a17c45ff64c1f632ed30c704bcf888e41`.

## Path list

History before Phase 4 lived under `proofing-testbed/`. The filter kept both current and former Wardthread paths.

Current path:

- `thread-ward/`

Former paths:

- `proofing-testbed/policies/`
- `proofing-testbed/tests/test_policies.py`
- `proofing-testbed/src/proofing/{thread,gateway,audit_ref,nhi,delegation,signing,jws,policy,attestation,graph}.py`
- `proofing-testbed/src/thread_proof/{thread,gateway,audit_ref,nhi,delegation,signing,jws,policy,attestation,graph,schema_ids}.py`

## Path-list adjustments after #63

Verified against Control Plane `a52343136561c612527195069e354d944dd6b2dd` (`Extract Wardthread into a standalone thread-ward package (#63)`):

| Requested path | What #63 actually did | Filter decision |
|---|---|---|
| `thread-ward/` | Added the standalone package | Kept |
| `proofing-testbed/policies/` | Ten files renamed `R100` into `thread-ward/policies/` | Kept |
| listed modules except `util.py` | Renamed into `thread-ward/src/thread_ward/` (`R095`–`R100`) | Kept, including both `proofing/` and `thread_proof/` names |
| `schema_ids.py` | `R100` from `proofing-testbed/src/thread_proof/schema_ids.py`. First appeared in Control Plane #60. Never lived under `proofing/`. | Kept. It is Wardthread's identifier helper. |
| `util.py` | Not renamed. #63 added `thread-ward/src/thread_ward/util.py` and modified `proofing-testbed/src/thread_proof/util.py`. After #63 the old file stayed Proofthread's helper. | Excluded historical `proofing-testbed/src/proofing/util.py` and `proofing-testbed/src/thread_proof/util.py`. Wardthread `util.py` history starts at the rewritten #63 under `thread-ward/`. |
| `proofing-testbed/tests/test_policies.py` | Renamed `R069` into `thread-ward/tests/test_policies.py` | Kept |
| `test_signing.py`, `test_thread_identity.py` | #63 modified the Proofthread copies and added new Wardthread tests. The old files imported Proofthread harness code. | Excluded |

## Commit counts

| History | Commits |
|---|---|
| Control Plane `main` before filter | 25 |
| Filtered `thread-ward` history | 7 |
| Dropped as empty after path filter | 18 |

`git-filter-repo` rewrote every kept commit, so every SHA changed. Source `main` tip `db42646a17c45ff64c1f632ed30c704bcf888e41` is dropped because that commit did not change any kept path. Filtered `HEAD` is `139cade3610220242d50f75ededb95a35b388491`, the rewrite of `a52343136561c612527195069e354d944dd6b2dd`.

## Mapping summary

Kept commits, oldest first:

| Control Plane SHA | Filtered SHA | Subject |
|---|---|---|
| `6f3c739c3ffde872fed22ed764f47573917e5a47` | `84b7add69fed8f0531cc40659be67f64100b0e53` | Upgrade the Control Plane to Public Draft 0.3. (#2) |
| `32591d9d54e19c7fe2764e815b3128cd4db81850` | `5d434f879365f6d9d9031d7b9954760816889a6b` | Integrated Agentic SOC Phase 2: Tool Card registry, OpenAI/MCP runners, Ed25519/Sigstore signing, SOC blueprints (#3) |
| `2ce471076851862c34ba12510caed9a0e0d08efe` | `9783e13183e7ff4caca767e1c112aaef16aa97b7` | Add the Wardthread THREAD identity spine. (#5) |
| `bdb4739c27899177d844937711bcefc0fa280547` | `674e32121b8e5add327be75464ae45707d456bdc` | Record THREAD design answers and enforce production-safe profiles. (#7) |
| `cccdafa432a248e40d138e9e4b10f4a0256cf575` | `239ea276c26e93f116fe2259a00889895253b052` | Move Proofthread implementation to thread_proof with compatibility aliases. (#58) |
| `a7828740d8b32e95ccb8f9b6e5b9b854d7746fd9` | `dcc7df6219da4619a33f1790c5fe34bb19f81ac2` | Give shared THREAD contracts one canonical home. (#60) |
| `a52343136561c612527195069e354d944dd6b2dd` | `139cade3610220242d50f75ededb95a35b388491` | Extract Wardthread into a standalone thread-ward package (#63) |

The complete old-to-new map is [`docs/commit-map`](commit-map).

## Historical pin `bdb4739`

Guardloom still cites Control Plane `bdb4739` as THREAD Draft 0.1 provenance.

| Field | Value |
|---|---|
| Control Plane SHA | `bdb4739c27899177d844937711bcefc0fa280547` |
| Subject | Record THREAD design answers and enforce production-safe profiles. (#7) |
| Filtered thread-ward SHA | `674e32121b8e5add327be75464ae45707d456bdc` |

`bdb4739` → `674e321` is provenance. Current Wardthread code lives at `thread-ward/src/thread_ward/`. At filtered `674e321`, gateway and THREAD helpers still live at `proofing-testbed/src/proofing/gateway.py` and `proofing-testbed/src/proofing/thread.py`.

## Final seed tree

Filtered seed `HEAD` contains 31 files, all under `thread-ward/`. Historical commits before the rewritten #63 still contain earlier Wardthread modules and policies under `proofing-testbed/`. Those files are history only.

## Frozen wire identifiers

The seed keeps these identifiers unchanged, including Rego package `proofing.runtime`, `thread_profile`, `thread_required`, `THREAD_PROFILE`, `THREAD_MAX_DELEGATION_DEPTH`, `THREAD_RUN_ID`, `thread.run_id`, `gen_ai.run.id`, and graph format `atlas-jsonl/1`. Admission Rego stays `supplychain.admission`.
