#!/usr/bin/env bash
# GrokBot Unleashed · unleashed-check.sh
# Shows which models are installed and signed in. Sends each one a tiny test prompt.
# Usage: unleashed-check.sh [--quick]   (--quick skips the test prompts)

set -uo pipefail

QUICK=0
[[ "${1:-}" == "--quick" ]] && QUICK=1
HERE="$(cd "$(dirname "$0")" && pwd)"
ASK="${HERE}/ask.sh"
READY=0
TOTAL=0

line() { printf '%s\n' "------------------------------------------------"; }
row()  { printf '%-8s %-26s %s\n' "$1" "$2" "$3"; }

echo "GrokBot Unleashed · check"
line

if [[ -f "${HOME}/unleashed/OFF" ]]; then
  echo "NOTE: Unleashed is OFF (~/unleashed/OFF exists). Calls are paused."
  line
fi

check_one() {
  local name="$1" bin="$2" alias="$3"
  TOTAL=$((TOTAL + 1))
  if ! command -v "$bin" >/dev/null 2>&1; then
    row "$name" "not installed" "SKIPPED"
    return
  fi
  local ver
  ver="$("$bin" --version 2>/dev/null | head -n 1 | grep -Eo '[0-9]+\.[0-9]+(\.[0-9]+)?' | head -n 1)"
  [[ -z "$ver" ]] && ver="?"

  if [[ $QUICK -eq 1 ]]; then
    row "$name" "installed ${ver}" "INSTALLED"
    READY=$((READY + 1))
    return
  fi

  local reply
  reply="$(UNLEASHED_TIMEOUT=90 "$ASK" "$alias" "Reply with exactly: OK" 2>/dev/null </dev/null | tr -d '[:space:]' | head -c 40)"
  if [[ "$reply" == *OK* ]]; then
    row "$name" "installed ${ver}" "signed in   OK"
    READY=$((READY + 1))
  else
    row "$name" "installed ${ver}" "NOT READY (sign in?)"
  fi
}

check_one "claude" "claude" "claude"
check_one "codex"  "codex"  "gpt"
check_one "gemini" "gemini" "gemini"

line
echo "${READY} of ${TOTAL} models ready"
[[ $READY -eq 0 ]] && echo "Nothing ready yet. See modules/01-all-models.md" && exit 1
exit 0
