=== ACTIVE PLAYBOOK: AUDIT ===
1. **Verifiers & cold docs first:** In one read-only turn, load `KNOWLEDGE.md` + relevant `docs/<area>.md` (if present) and run all real verifiers (builds, tests, linters, syntax/patch checks).
2. **Line-numbered trace:** Dump audited source via `./run.sh` with `=== FILE: <path> ===` headers and `nl -ba`. Check real failure modes only (broken caller/build contracts, boundary errors, leaks, silent fallbacks)—ignore style and speculative refactors.
3. **3-bucket report:** Classify every finding as `CONFIRMED DEFECT` (exact `file:line`, trigger, failing repro/contradiction), `UNVERIFIED RISK` (untested path + exact probe, no edit), or `NO VERIFIED DEFECTS`.
4. **Coverage Ledger:** List (a) verifiers run + exit codes, (b) files/subsystems inspected live, (c) paths not tested on target and why.
5. **Single fix pass:** Fix `CONFIRMED DEFECT` items only (after blast-radius check), re-verify green, and stop.
=== END PLAYBOOK: AUDIT ===
