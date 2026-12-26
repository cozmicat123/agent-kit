# STATE.md — <Project Name>
Active Phase: Phase 0 — Research & Feasibility Gate (keep architecture/tools undecided; stop before Phase 1)
Next: <Single concrete first probe/research step to run on "start">
Stop When: <Exact exit condition triggering STATE.md update, ./pack.sh, and DONE handoff>

## Workspace, Target & Pins
- **Workspace:** `<local-path>` (`<remote-url + branch OR local-only>`)
- **Target:** <exact target device(s), OS/firmware, server, or platform>
- **External Pins / Backups:** `<upstream/tool/image @ commit-or-version + sha256; backup path if any>`
- **Cold Docs Index (read on demand; excluded from pack):** `<none yet — list KNOWLEDGE.md §1..§N and docs/<area>.md as created>`

## Locked Plan & Invariants
- <Filled only after Phase 0 Go verdict; tag each item VERIFIED (pin: <id>)>

## Active Working Set
- `<path / endpoint / subsystem>`: <1-line role>

## Decisions & Dead Ends (do not retry failed paths)
| Decision | Evidence (`VERIFIED (pin: ...)`) | Dead Ends Ruled Out |
| --- | --- | --- |
| <Choice> | <Primary source or live test> | <What failed & exact reason> |

## Open Items (`HYPOTHESIS` / Unverified)
- <Unproven leads, pending probes, or untested paths>

## Milestones & Log
- [ ] Phase 0: Research & Feasibility Gate (Go/No-Go)
- [ ] Phase 1: <Next milestone>
- [ ] Final Phase: Verification & Wrap-up
- YYYY-MM-DD: Workspace initialized.
