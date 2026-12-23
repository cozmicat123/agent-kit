# STATE.md — <Project Name>
Active Phase: Phase 0 — Research & Feasibility Gate (stop before Phase 1)
Next: <Single concrete first probe/research step to run on "start">
Stop When: <Exact exit condition triggering STATE.md update, ./pack.sh, and DONE handoff>

## Setup, Target & Pins
- **Workspace:** `<local-path>` (`<remote-url + branch OR local-only>`)
- **Pack output:** `/sdcard/Download/pack-<project>.txt` (via `./pack.sh`; excludes `KNOWLEDGE.md`)
- **KNOWLEDGE.md Index (read on demand):** `<none yet — add §1..§N if deep specs outgrow STATE.md>`
- **Host:** OnePlus 12 (`CPH2573`), unrooted YAAP, Termux-only, no PC.
- **Target:** <exact device(s), OS/firmware, server, or platform>
- **External Pins / Backups:** `<tool/repo/image @ version or sha256; backup locations if applicable>`

## Locked Plan & Invariants
- <Filled only after Phase 0 Go verdict; cite primary source or live probe for every locked choice>

## Key Paths & Assets
- `<path / endpoint / partition>`: <1-line role>

## Decisions & Dead Ends (do not retry failed paths)
| Decision | Why (with evidence) | Dead Ends Ruled Out |
| --- | --- | --- |
| <Choice> | <Verified reason + cite> | <What failed on target/source & why> |

## Active Findings / Open Items (VERIFIED vs. HYPOTHESIS)
- <Tag temporary subphase flags one-off; merge verified findings into KNOWLEDGE.md at parent-phase close>

## Milestones & Log
- [ ] Phase 0: Research & Feasibility Gate (Go/No-Go)
- [ ] Phase 1: <Next milestone>
- [ ] Final Phase: Verification, Audit & Wrap-up
- YYYY-MM-DD: Workspace initialized.
