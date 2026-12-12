#!/usr/bin/env bash
set -euo pipefail

ROOT="$(cd "$(dirname "$0")" && pwd)"
OUT_NAME="agent-kit-starter.txt"
OUT_LOCAL="${ROOT}/${OUT_NAME}"
DL_DIR="${HOME}/storage/downloads"
FILES=(NEW-REPO-CHECKLIST.md AGENTS.md STATE.md pack.sh run.sh)

for f in "${FILES[@]}"; do
  if [ ! -f "${ROOT}/${f}" ]; then
    echo "ERROR: missing ${ROOT}/${f}" >&2
    exit 1
  fi
done

TMP_FILE="${ROOT}/.starter.tmp.$$"
trap 'rm -f "${TMP_FILE}"' EXIT

{
  printf '<<<BEGIN_OF_PACK: %s | utc=%s>>>\n\n' \
    "${OUT_NAME}" "$(date -u +%Y-%m-%dT%H:%M:%SZ)"
  for f in "${FILES[@]}"; do
    LINES="$(wc -l < "${ROOT}/${f}" | tr -d ' ')"
    FSHA="$(sha256sum "${ROOT}/${f}" | awk '{print $1}')"
    printf '=== FILE: %s | LINES: %s | SHA256: %s ===\n' "${f}" "${LINES}" "${FSHA}"
    cat "${ROOT}/${f}"
    printf '\n=== END FILE: %s (LINES: %s) ===\n\n' "${f}" "${LINES}"
  done
  cat <<'GATE'
=== BOOTSTRAP SESSION LOCK (ENFORCE STRICTLY) ===
1. Your ONLY job in this chat is neutral repo bootstrap per NEW-REPO-CHECKLIST.md—always leave technical, stack, and architectural decisions for Phase 0.
2. NEVER run Phase 0 research, clones, probes, or audits in this chat, NEVER glue Phase 0 onto a bootstrap finish command, and NEVER offer to continue here.
3. Once bootstrap & remote push pass (FINAL_EXIT_CODE=0) and ./pack.sh succeeds, STOP immediately and output: DONE: open a new chat, attach pack-<project>.txt, type: start.
=== END BOOTSTRAP SESSION LOCK ===
GATE
} > "${TMP_FILE}"

PACK_SHA="$(sha256sum "${TMP_FILE}" | awk '{print $1}')"
printf '<<<END_OF_PACK: %s | sha256=%s>>>\n' "${OUT_NAME}" "${PACK_SHA}" >> "${TMP_FILE}"

mv -f "${TMP_FILE}" "${OUT_LOCAL}"

if [ -d "${DL_DIR}" ]; then
  rm -f "${DL_DIR}/${OUT_NAME}"
  cp "${OUT_LOCAL}" "${DL_DIR}/${OUT_NAME}"
  echo "Exported: ${DL_DIR}/${OUT_NAME} | sha256=${PACK_SHA}"
else
  echo "Exported locally: ${OUT_LOCAL} | sha256=${PACK_SHA}"
  echo "WARN: ${DL_DIR} not found (run termux-setup-storage to enable /sdcard/Download copy)." >&2
fi
