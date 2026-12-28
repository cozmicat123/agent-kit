#!/usr/bin/env bash
set -euo pipefail

ROOT="$(cd "$(dirname "$0")" && pwd)"
OUT_NAME="agent-kit-starter.txt"
OUT_LOCAL="${ROOT}/${OUT_NAME}"
DL_DIR="${HOME}/storage/downloads"
FILES=(NEW-REPO-CHECKLIST.md PROFILES.md AGENTS.md STATE.md)

for f in "${FILES[@]}" pack.sh run.sh; do
  if [ ! -f "${ROOT}/${f}" ]; then
    echo "ERROR: missing ${ROOT}/${f}" >&2
    exit 1
  fi
done

bash -n "${ROOT}/pack.sh" "${ROOT}/run.sh"

TMP_FILE="${ROOT}/.starter.tmp.$$"
trap 'rm -f "${TMP_FILE}"' EXIT

{
  printf '<<<BEGIN_OF_PACK: %s | kit_dir=%s | utc=%s>>>\n\n' \
    "${OUT_NAME}" "${ROOT}" "$(date -u +%Y-%m-%dT%H:%M:%SZ)"
  for f in "${FILES[@]}"; do
    LINES="$(wc -l < "${ROOT}/${f}" | tr -d ' ')"
    FSHA="$(sha256sum "${ROOT}/${f}" | awk '{print $1}')"
    printf '=== FILE: %s | LINES: %s | SHA256: %s ===\n' "${f}" "${LINES}" "${FSHA}"
    cat "${ROOT}/${f}"
    printf '\n=== END FILE: %s (LINES: %s) ===\n\n' "${f}" "${LINES}"
  done
  cat <<'GATE'
=== BOOTSTRAP RECENCY LOCK ===
1. Your only job in this chat is neutral project bootstrap per NEW-REPO-CHECKLIST.md—paste only matching bullets from PROFILES.md under ## Domain Rules, omit chat-only trivia, and leave methods, tools, and architecture undecided for Phase 0.
2. Do not run Phase 0 research, probes, clones, or audits in this chat, do not append Phase 0 onto a bootstrap fix command, and do not offer to continue here.
3. Once bootstrap succeeds (FINAL_EXIT_CODE=0) and ./pack.sh finishes, stop immediately and output: DONE: open a new chat, attach pack-<project>.txt, type: start.
=== END BOOTSTRAP RECENCY LOCK ===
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
