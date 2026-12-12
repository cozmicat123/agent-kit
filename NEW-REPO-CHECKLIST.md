# New-Repo Setup Checklist (For the AI Agent)

When the owner describes a new project and asks to initialize it from the template kit, complete these steps in order:

1. **Confirm scope in plain English (only if genuinely ambiguous):**
   - Personal (this OnePlus 12 only) or Public (list target platforms)?
   - Hard constraints (unrooted, wire-compatibility, zero telemetry, private vs. public GitHub repo)?
2. **Customize `AGENTS.md`:**
   - Fill in `Goal`, `Hard Constraints`, `Project Target`, `Repo & Branch`, and concrete `Phases` (always starting with Phase 0 Deep Research Gate).
   - Delete any `[ADD-ON]` block that does not apply so `AGENTS.md` stays lean (~60–80 lines).
3. **Customize `STATE.md`:**
   - Fill in `Setup, Targets & Pins`, `Active Phase:` (Phase 0), `Next:` (exact first research/probe step), and `Stop When:` (Phase 0 Go/No-Go exit condition).
   - Leave `Locked Architecture` blank until Phase 0 completes.
4. **Install `pack.sh`, `run.sh` & `.gitignore`:**
   - Copy `pack.sh` and `run.sh` (`chmod +x pack.sh run.sh`).
   - Create `.gitignore` ignoring `.env`, `*.env.local`, `pack-*.txt`, `.pack.tmp.*`, `.cache/`, `reports/` (unless intentionally tracked), and large binaries/models.
   - Do not create `HANDOFF.md` yet—generate it from `~/templates/agent-kit/HANDOFF.md` only during the final polish phase.
5. **Emit ONE bootstrap command:**
   - Create the workspace, initialize git (`main` + `dev`), write `AGENTS.md`, `STATE.md`, `pack.sh`, `run.sh`, and `.gitignore`, run `bash -n pack.sh run.sh`, run `./pack.sh`, and verify via `./run.sh init-repo -- ...` with zero triple-backticks inside the command block.
