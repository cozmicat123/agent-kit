# New-Repo Setup Checklist (For the AI Agent)

When the owner describes a new project and asks to initialize it from the template kit, complete these steps in order:

1. **Confirm scope in plain English (only if genuinely ambiguous):**
   - Is this a **Personal** project (this OnePlus 12 only) or **Public** (list target platforms)?
   - Any hard constraints (e.g., strictly unrooted, wire-compatibility with X, zero telemetry, private vs. public GitHub repo)?
2. **Customize `AGENTS.md`:**
   - Fill in `Goal`, `Hard Constraints`, `Project Target`, `Repo & Branch`, and concrete `Phases` (always starting with Phase 0 Deep Research Gate).
   - **Delete** any `[ADD-ON]` block that does not apply (keep Add-On A for upstream ports/plugins; keep Add-On B for hardware/driver/LLM/thermal work; delete both if neither applies) so every remaining line carries weight.
3. **Customize `STATE.md`:**
   - Fill in `Setup, Targets & Pins` and set `Next:` to the exact first Phase 0 research/probe step.
   - Leave `Locked Architecture` blank until Phase 0 completes.
4. **Install `pack.sh` & repo hygiene:**
   - Write `pack.sh`, `chmod +x pack.sh`, and create `.gitignore` ignoring `.env`, `*.env.local`, `pack-*.txt`, `.pack.tmp.*`, `.cache/`, `reports/` (unless intentionally tracked), and large binaries/models.
   - Do **not** create `HANDOFF.md` yet—generate it from the template only during the final polish phase once behavior, releases, and breakage tables are proven.
5. **Emit ONE fail-safe Termux bootstrap command:**
   - Use the fail-safe `EXIT`/`INT`/`TERM` trap logging to `.cache/init-repo.txt` and copying to the rolling `/sdcard/Download/out-<project>.txt` so zero echoed code bloats chat and Downloads stays clean.
   - Create the workspace, initialize git (`main` + `dev` branch), write `AGENTS.md`, `STATE.md`, `pack.sh`, and `.gitignore`, run `bash -n pack.sh`, verify file line counts + SHA256s, run `./pack.sh`, and keep zero triple-backticks inside the command block.
