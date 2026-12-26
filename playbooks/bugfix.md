=== ACTIVE PLAYBOOK: BUGFIX ===
1. **Read-only turn 1 (zero edits):** Batch-load `KNOWLEDGE.md` + relevant `docs/<area>.md` (if present), suspected live source/config, and the failing log or reproduction command.
2. **Isolate before patching:** Treat the user's report as a symptom, not a root cause. If live evidence shows the reported path works as intended, quote the proof and report `NO DEFECT IN REPORTED PATH` (or isolate the actual broken path).
3. **Root-cause & blast-radius fix:** Fix the underlying cause, checking direct callers and build/CI files from the Blast-Radius Table before editing shared contracts.
4. **Verify & sync:** Re-run the exact failing witness plus existing verifiers; update touched cold docs in the same commit only if a pinned invariant, boundary, or path changed.
=== END PLAYBOOK: BUGFIX ===
