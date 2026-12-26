=== ACTIVE PLAYBOOK: SYNC ===
1. **Load mirrors & diff upstream first:** In one read-only turn, load `KNOWLEDGE.md` / relevant `docs/<area>.md` (`Upstream Mirrors` + pins), local patches/shims, and the exact upstream diff (`old_pin..new_pin`) for mirrored files and build/CI scripts.
2. **Classify every local divergence before editing:**
   - `DROP`: solved/superseded upstream—delete local patch or shim.
   - `REFRESH`: still needed—rebase minimal patch onto verbatim upstream.
   - `ADAPT SHIM`: upstream interface changed—update thin glue only.
3. **Verbatim upstream rule:** Never rewrite upstream internals to force an old patch to apply; keep local divergence minimal.
4. **Verify & update pins:** Confirm patch verifiers, builds/CI, and live target runs pass without silent fallback; update pins and `Upstream Mirrors` in cold docs and `STATE.md` in the same commit.
=== END PLAYBOOK: SYNC ===
