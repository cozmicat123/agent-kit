# Subsystem: <Name>
Last Verified: YYYY-MM-DD | Repo Pin: `<commit-sha>`

## Scope & Entry Points
- **Owns:** <exact files/modules>
- **Does NOT own:** <adjacent boundaries to avoid leaking logic into>
- **Entry points:** `<file:symbol>` (called by `<caller>`)

## Execution & Data Flow
1. `<entry file:symbol>` -> `<next step>` -> `<output / state change>`

## Invariants & Non-Obvious Traps (`VERIFIED`)
- <Hard rule, ABI constraint, thread/lifecycle requirement, or target quirk + `pin:`>

## Blast-Radius Table (Read Before Editing)
| If You Change | Must Also Inspect / Update | Verification Command |
| --- | --- | --- |
| `<symbol / config / path>` | `<callers, headers, build/CI scripts>` | `<exact test/build/probe>` |

## Upstream Mirrors (omit if no upstream code)
| Upstream (`repo@sha:file:line`) | Local Path | Divergence / Patch |
| --- | --- | --- |
| `<upstream ref>` | `<local file>` | `<verbatim / patches/x.patch / shim>` |
