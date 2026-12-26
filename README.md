# agent-kit

Lean phone-only Termux agent template kit with two-tier memory (`AGENTS.md` + `STATE.md` packed on `start`; `KNOWLEDGE.md` + `docs/*.md` on demand), modular project profiles (`PROFILES.md`), optional task playbooks (`playbooks/bugfix.md`, `audit.md`, `sync.md`), and auto-chunking output capture (`run.sh`).

- **Start a new project:** Run `./export-starter.sh` (writes `/sdcard/Download/agent-kit-starter.txt`), open a fresh chat, attach `agent-kit-starter.txt`, describe your goal, and instruct the AI to initialize per `NEW-REPO-CHECKLIST.md`.
- **Pack a normal chat:** Run `./pack.sh` (strictly 2-MD: `AGENTS.md` + `STATE.md`).
- **Pack a focused maintenance chat:** Run `./pack.sh -m bugfix`, `./pack.sh -m audit`, or `./pack.sh -m sync`.
