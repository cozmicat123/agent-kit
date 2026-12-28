# PROFILES.md (Bootstrap-Only — Paste ONLY Matching Bullets Under ## Domain Rules in AGENTS.md)

Bootstrap rule: Paste only matching bullets into project AGENTS.md under `## Domain Rules` (drop `Profile A/B/C` labels and omit unused profiles). Merge non-overlapping bullets for multi-domain goals, or add 1-2 brief project-specific bullets if none of Profiles A-C fit (keeping Phase 0 neutral).

## Profile A: Code & Upstream Integration
- **Upstream first:** Reuse proven human-written upstream code, libraries, or tools verbatim; keep custom code to thin glue and never rewrite solved upstream logic or hand-roll crypto/security primitives.
- **Patch over fork:** Keep vendored/upstream files clean; isolate edits into minimal patches or shims tied to an upstream pin and verification check.
- **Blast-radius check:** Inspect direct callers, build scripts, and CI workflows before changing shared symbols, interfaces, paths, or dependencies.
- **Build & runtime parity:** Confirm both build/CI and live target execution pass without silent fallback.
- **Reversible VCS:** Work in small, scoped commits following the repo's branch model; release or merge to the stable branch only after automated checks and live target verification pass.

## Profile B: Research, Audit & Benchmarking
- **Controlled variables:** Change one variable at a time under locked baseline conditions; log exact versions, flags, environment, and commands for reproducibility.
- **Steady-state evidence:** Prefer realistic sustained workloads over short synthetic runs; record variance, failures, and resource/thermal limits where applicable.
- **Primary-source triangulation:** Verify claims against upstream source, real binaries, or live measurements—never secondary summaries or READMEs.
- **Strict verdicts:** Separate raw data from conclusions, disqualify strictly on evidence, and mark untested claims `UNKNOWN`.

## Profile C: System, Device & Infrastructure Ops
- **Backup & rollback gate:** Verify a working backup and state the exact rollback procedure before modifying system state, boot paths, partitions, or persistent services.
- **Target-capability filter:** Reject steps requiring privileges, frameworks, kernel features, or ABIs absent on the target before attempting them.
- **Minimal reversible footprint:** Prefer reversible, low-overhead config changes over permanent mutations; verify persistence and failure behavior across restarts.
- **Live confirmation:** Verify changes took effect on the live target rather than trusting exit codes or docs.
