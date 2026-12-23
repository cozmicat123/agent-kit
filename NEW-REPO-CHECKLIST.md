# New-Project Bootstrap Checklist (For the AI Agent)

When the owner describes a new project and asks to initialize it from the template kit, complete these steps in order:

1. **Confirm scope in plain English before emitting any bootstrap command (if unspecified):**
   - What is the exact goal and target (device, OS, server, or platform)?
   - Any hard limits (safety/backups, root vs. unrooted, privacy, compatibility, budget)?
   - Workspace setup: local-only folder or git repo (and if GitHub: repo name, visibility, and branch model so the real remote URL is known up front)?
2. **Customize `AGENTS.md`:**
   - Fill in `Goal`, `Hard limits`, `Target`, and `Host & Workspace`. Add only genuinely project-specific constraints; leave methods, tools, and architecture undecided for Phase 0.
   - Keep `AGENTS.md` `<= 40` lines and `<= 800` words.
3. **Customize `STATE.md`:**
   - Fill in `Setup, Target & Pins`, `Active Phase:` (Phase 0), `Next:` (exact first research/probe step), `Stop When:` (Phase 0 Go/No-Go exit condition), and neutral `Milestones`.
   - Leave `Locked Plan & Invariants` blank until Phase 0 completes; create `KNOWLEDGE.md` (from `~/templates/agent-kit/KNOWLEDGE.md`) only once deep verified specs outgrow `STATE.md`.
4. **Install `pack.sh`, `run.sh` (and `.gitignore` if git-backed):**
   - Copy `pack.sh` and `run.sh` (`chmod +x pack.sh run.sh`).
   - If git-backed, write `.gitignore` ignoring `.env`, `*.env.local`, `pack-*.txt`, `out-*.txt`, `.pack.tmp.*`, `.cache/`, and large binaries/images/backups.
   - Do not create `HANDOFF.md` yet—generate it during final wrap-up if the project needs a long-term runbook.
5. **Emit one bootstrap command (`set -euo pipefail`):**
   - Create the workspace, write `AGENTS.md`, `STATE.md`, `pack.sh`, `run.sh` (plus `.gitignore`, `git init`, and `gh repo create`/push if git-backed), run `bash -n pack.sh run.sh`, run `./pack.sh`, and verify via `./run.sh init -- ...` with zero triple backticks inside the command block.
6. **Bootstrap handoff stop (do not start Phase 0 here):**
   - Once bootstrap succeeds (`FINAL_EXIT_CODE=0`) and `pack-<project>.txt` is generated, stop immediately.
   - Do not run Phase 0 research, probes, clones, or audits in this bootstrap chat, do not append Phase 0 steps onto a bootstrap fix command, and do not offer to continue here.
   - End with: `DONE: open a new chat, attach pack-<project>.txt, type: start.`
