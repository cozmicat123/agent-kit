# KNOWLEDGE.md — Verified Ground Truth & System Index
# Cold reference excluded from pack-<project>.txt; load only when needed.
# Reuse VERIFIED (pin: <id>) entries unless the pin changed or live output conflicts.
# Organize by current state/subsystem (never append chronological phase logs); replace superseded facts in place when pinned facts, boundaries, build steps, or paths change.

Last Verified: YYYY-MM-DD | Head/Pin: `<commit-or-version>`

## 1. Global Ground Truth (`VERIFIED`)
- **Target / Environment (`pin: <id>`):** <exact hardware, OS, ABI, runtime, or toolchain facts>
- **Build & Verification Pipeline (`pin: <id>`):** <exact build script/CI workflow order, required flags, and real test/verifier commands>

## 2. Subsystem Map & Cold Docs Index
<!-- Omit docs/<area>.md column on small repos; split into docs/<area>.md once a repo has 2+ subsystems or this file exceeds ~180 lines. -->
| Subsystem | Paths | Responsibility | Deep Doc |
| --- | --- | --- | --- |
| `<name>` | `<dir/files>` | <1-line technical role> | `docs/<name>.md` |

## 3. Cross-Subsystem Boundaries & Blast Radius
| Boundary / Shared Contract | Producer | Consumers / Coupled Build Files | Breakage Symptom |
| --- | --- | --- | --- |
| `<ABI / symbol / config / file format>` | `<path>` | `<paths + CI/build file>` | `<exact failure if out of sync>` |

## 4. Upstream & Primary-Source Benchmarks (`VERIFIED`)
- `<Finding>` (`pin: <repo@sha / official-url / live-test>`, YYYY-MM-DD)
