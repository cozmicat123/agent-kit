# New-Project Bootstrap Checklist (For the AI Agent)

When the owner describes a new project and asks to initialize it from the template kit, complete these steps in order:

1. **Confirm scope in plain English before emitting any bootstrap command (only for unspecified items):**
   - Exact goal and target (device, OS, system, platform, or subject).
   - Non-negotiable hard limits.
   - Workspace setup: local-only folder or git repo (if GitHub: repo name, visibility, and branch model so the real remote URL is known up front).
2. **Customize `AGENTS.md`:**
   - Fill in `Goal`, `Hard limits`, `Target`, and `Workspace` (keep `Dev machine` unchanged unless the owner specifies a different machine).
   - Paste only matching bullets from `PROFILES.md` under `## Domain Rules` (drop `Profile A/B/C` labels, merge non-overlapping bullets or add 1-2 brief project-specific bullets if needed, omit unused profiles, and delete the bootstrap comment).
   - Write strictly for a zero-context fresh chat: include only active project facts and constraints (omit chat-only remarks, nicknames, and unrelated excluded devices). Leave methods, tools, and architecture undecided for Phase 0; keep `AGENTS.md` `<= 750` words.
3. **Customize `STATE.md`:**
   - Fill in `Workspace, Target & Pins`, `Active Phase:` (Phase 0), `Next:` (exact first research/probe step), `Stop When:` (Phase 0 Go/No-Go exit condition), and neutral `Milestones`.
   - Leave `Locked Plan & Invariants` blank until Phase 0 completes.
   - Do not create `KNOWLEDGE.md`, `docs/*.md`, or `HANDOFF.md` during bootstrap—copy them from `~/templates/agent-kit/` only once needed (`KNOWLEDGE.md` when deep verified specs/maps outgrow `STATE.md`, `SUBSYSTEM-DOC.md` into `docs/<area>.md` for multi-subsystem repos, `HANDOFF.md` at final wrap-up).
4. **Emit one bootstrap command wrapped in `( ... )` with `set -euo pipefail` and zero triple backticks/tildes inside:**
   - Create and enter the workspace directory.
   - Copy `pack.sh` and `run.sh` from `~/templates/agent-kit/` (`chmod +x pack.sh run.sh`) and run `bash -n pack.sh run.sh` (write them directly only if `~/templates/agent-kit/` is absent).
   - Wrap the remaining setup inside `./run.sh init -- bash <<'RUNEOF'` (using distinct inner heredoc delimiters like `AGENTSEOF` / `STATEEOF`): write `AGENTS.md`, `STATE.md` (plus `.gitignore` ignoring `.env`, `*.env.local`, `pack-*.txt`, `out-*.txt`, `.pack.tmp.*`, `.cache/`, and large artifacts if git-backed), verify word/line counts, initialize git + initial commit + optional `gh repo create`/push **before** packing, and run `./pack.sh` last so the tree is clean.
5. **Bootstrap handoff stop (do not start Phase 0 here):**
   - Once bootstrap succeeds (`FINAL_EXIT_CODE=0`) and `pack-<project>.txt` is generated, stop immediately.
   - Do not run Phase 0 research, probes, clones, or audits in this bootstrap chat, do not append Phase 0 onto a bootstrap fix command, and do not offer to continue here.
   - End with: `DONE: open a new chat, attach pack-<project>.txt, type: start.`
