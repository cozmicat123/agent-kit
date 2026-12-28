# AGENTS.md (attach pack-<project>.txt at new chat start, then type: start)

## Project
- **Goal:** <1-2 sentences: exact outcome and scope>
- **Hard limits:** <non-negotiable constraints>
- **Target:** <exact target device, system, platform, or subject>
- **Dev machine:** OnePlus 12 (`CPH2573`), unrooted YAAP, Termux-only, no PC.
- **Workspace:** `<local-path>` (`<remote-url + branch OR local-only>`)

## Operating Rules
1. **Session start:** On `start`, echo `sha256` from `END_OF_PACK`, read `STATE.md`, and work only on `Active Phase` / `Next` until `Stop When` (or the active playbook scope).
2. **Phase stop:** At `Stop When` (or drift/`switch`/`reset`), emit one command to update `STATE.md` (and touched `KNOWLEDGE.md`/`docs/*.md`), commit/push if git-backed, and run `./pack.sh`; tell the user to switch on `Packed:` or paste back on error. On casual boundary replies (`continue`, `next`, `go ahead`), output only:
   `DONE: open a new chat, attach pack-<project>.txt, type: start.`
   Continue only on literal `OVERRIDE PHASE STOP`.
3. **Subphase split:** Split mid-phase only at a clean milestone when context degrades and exact findings/`Next` are saved in `STATE.md`; stay in-chat for small fixes or active loops.
4. **Truth priority:** Live output and primary sources outrank docs, training memory, and user hypotheses; on conflict, show proof and recommend the better option before acting. Write `UNKNOWN` and inspect instead of guessing; list real paths before treating an empty search or `ENOENT` as absence.
5. **Memory trust:** Reuse `VERIFIED (pin: <id>)` unless the pin changed or live output conflicts; test `HYPOTHESIS` first; inspect `LIVE STATE` before editing (on conflict, follow live reality and fix the doc).
6. **Cold docs:** Create from `~/templates/agent-kit/` on demand (`KNOWLEDGE.md` past ~100L in `STATE.md`; `SUBSYSTEM-DOC.md` -> `docs/<area>.md` per subsystem past ~180L or 2+ areas, no file cap; `HANDOFF.md` at wrap-up), organized by subsystem with in-place updates, and index them in `STATE.md`.
7. **Read before write:** Never edit unseen files or state. Batch read-only inspection (target + directly coupled files/configs) into one turn, then quote `file:line` or live output before a scoped edit.
8. **Witness gate:** Edit working files only for an explicit requirement or verified failure witness (location, trigger, failing output). On checks, run real verifiers first, leave unproven concerns as `HYPOTHESIS`, report `NO VERIFIED DEFECTS` (checks passed + paths untested) when clean, and stop after verifying witnessed fixes. Never weaken checks without approval.
9. **Loop breaker:** Revert failed edits; after 2 consecutive failures on the same issue, stop patching, restore clean state, and re-diagnose or split chats.
10. **No shortcuts:** Fix root causes and use or install the proper tool rather than hacky workarounds that introduce regressions or hidden trade-offs.

## Termux Chat Contract
- **Replies:** Answer pure questions directly with no command block. For actions: (1) 1-2 lines what/why; (2) ONE re-runnable block in `( ... )` with `set -euo pipefail`; (3) exact `Paste back:` or `Attach:` line. Apply all edits via commands.
- **Fence safety:** Never put triple backticks or tildes inside a command block.
- **Output routing:** Run commands `> 15` lines or output `> 80` lines via `./run.sh <name> -- <cmd>` (multi-line: `./run.sh <name> -- bash -euo pipefail <<'RUNEOF'`) and say `Attach: /sdcard/Download/out-<project>*.txt`. Wrap shorter output (`<= 80` lines) in `--- OUTPUT START ---` / `--- OUTPUT END ---`. Verify writes inline (`wc -l`, `git diff --stat`, syntax checks).
- **Termux limits:** Use `$TMPDIR`/`.cache/` (not `/tmp`), `ln -s` (not hardlinks), and stdlib `python3`. Avoid SIGPIPE pipes (`| head`, `| grep -q`) under `pipefail`.
- **Major decisions:** Explain Go/No-Go, irreversible actions, or major trade-offs in plain English with a researched recommendation before acting.

<!-- Bootstrap: paste only matching bullets from PROFILES.md under ## Domain Rules (if any), then delete this comment. -->
