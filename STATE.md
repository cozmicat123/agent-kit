# STATE.md — <Project Name>
Next: <Single concrete next step to run immediately on "start">

## Setup, Targets & Pins
- **Repo:** `<local-path>` (branch `dev`, default `main`) = `<remote-url>`
- **Pack output:** `/sdcard/Download/pack-<project>.txt` (generated via `./pack.sh`)
- **Dev machine:** OnePlus 12 (`CPH2573`), YAAP Vanilla (no GApps), unrooted Termux-only.
- **Project target:** <Personal: this OnePlus 12 / SD 8 Gen 3 / Adreno 750 | OR Public: target platforms>
- **Upstream / Reference Pins:** `<repo>` @ `<commit SHA / version>` (keep exact pins here)

## Locked Architecture & Invariants
- <Only filled after Phase 0 Go verdict; cite exact source/report for every locked choice>
- <Key decoupling boundaries, hard limits, build/CI invariants>

## File Map (compact)
- `<path>`: <1-line responsibility>

## Decision Log & Dead Ends (do not retry failed paths)
| Decision | Why (with evidence) | Dead Ends Ruled Out |
| --- | --- | --- |
| <Choice> | <Verified reason + cite> | <What failed on device/source & why> |

## Verified Facts (checked on source/device — do not re-research)
- <Fact> (`<repo:file:line>` or `<reports/file.txt>`)

## Milestones & Open Items
- [ ] Phase 0: Deep Research Gate & Go/No-Go Verdict
- [ ] Phase 1: <Milestone>
- **Open items / Untested:** <explicitly list anything not yet verified on-device>

## Log
- YYYY-MM-DD: Repo initialized.
