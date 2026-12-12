# New-Repo Setup Checklist (For the AI Agent)

When the owner describes a new project and asks to initialize it from the template kit, complete these steps in order:

1. **Confirm scope in plain English BEFORE emitting any bootstrap command (if anything is unspecified):**
   - Personal (this OnePlus 12 only) or Public (list target platforms)?
   - Hard constraints (unrooted, wire-compatibility, zero telemetry)?
   - GitHub repo name and visibility (**private vs. public**) so the real remote URL is known up front (avoid `TBD` placeholders).
2. **Customize `AGENTS.md`:**
   - Fill in `Goal`, `Hard Constraints`, `Project Target`, `Repo & Branch` (real URL), and neutral `Phases` (always starting with Phase 0 Deep Research Gate). Keep architecture, languages, libraries, and methods undecided for Phase 0.
   - Delete any `[ADD-ON]` block that does not apply so `AGENTS.md` stays lean (~60–80 lines).
3. **Customize `STATE.md`:**
   - Fill in `Setup, Targets & Pins`, `Active Phase:` (Phase 0), `Next:` (exact first research/probe step), and `Stop When:` (Phase 0 Go/No-Go exit condition).
   - Leave `Locked Architecture` blank until Phase 0 completes.
4. **Install `pack.sh`, `run.sh` & `.gitignore`:**
   - Copy `pack.sh` and `run.sh` (`chmod +x pack.sh run.sh`).
   - Create `.gitignore` ignoring `.env`, `*.env.local`, `pack-*.txt`, `.pack.tmp.*`, `.cache/`, `reports/` (unless intentionally tracked), and large binaries/models.
   - Do not create `HANDOFF.md` yet—generate it from `~/templates/agent-kit/HANDOFF.md` only during the final polish phase.
5. **Emit ONE bootstrap command:**
   - Create the workspace, initialize git (`main` + `dev`), write `AGENTS.md`, `STATE.md`, `pack.sh`, `run.sh`, and `.gitignore`, create/push the GitHub remote via `gh repo create` (if requested), run `bash -n pack.sh run.sh`, run `./pack.sh`, and verify via `./run.sh init-repo -- ...` with zero triple-backticks inside the command block.
6. **HARD STOP — Bootstrap Handoff (NEVER start Phase 0 here):**
   - Once bootstrap and remote push succeed (`FINAL_EXIT_CODE=0`) and `pack-<project>.txt` is generated, **STOP immediately**.
   - NEVER run Phase 0 research, clones, probes, or audits in this bootstrap chat, NEVER glue Phase 0 onto a bootstrap fix command, and NEVER offer to continue in this chat.
   - End with: `DONE: open a new chat, attach pack-<project>.txt, type: start.`
