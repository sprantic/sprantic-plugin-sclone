#!/bin/bash
# sclone-preflight.sh — Retroactive health check when SCLONE activates
# Detects governance violations that occurred before hooks were active.
# Exit 0 = clean, Exit 1 = violations found (stdout has remediation steps)
set -euo pipefail

PROJECT_DIR="${1:-.}"

VIOLATIONS=()
REMEDIATIONS=()

# --- Check 1: Protected branch ---
BRANCH=$(cd "$PROJECT_DIR" && git branch --show-current 2>/dev/null || echo "")

case "$BRANCH" in
  main|master|develop)
    VIOLATIONS+=("on-protected-branch")
    REMEDIATIONS+=("Currently on '$BRANCH'. Create a feature branch before proceeding: git checkout -b feature/{LINK-ID}-description")
    ;;
esac

# --- Check 2: Uncommitted changes on protected branch ---
if [[ ${#VIOLATIONS[@]} -gt 0 ]]; then
  DIRTY=$(cd "$PROJECT_DIR" && git status --porcelain 2>/dev/null | head -1 || true)
  if [[ -n "$DIRTY" ]]; then
    VIOLATIONS+=("dirty-protected-branch")
    REMEDIATIONS+=("Uncommitted changes on '$BRANCH'. Stash or move to a feature branch before committing.")
  fi
fi

# --- Check 3: Branch naming convention ---
if [[ -n "$BRANCH" ]]; then
  case "$BRANCH" in
    main|master|develop) ;; # Already flagged above
    *)
      if ! echo "$BRANCH" | grep -qE '^(feature|fix|hotfix|chore|docs|refactor|test)/'; then
        VIOLATIONS+=("branch-naming")
        REMEDIATIONS+=("Branch '$BRANCH' does not follow naming convention: {type}/{ID}-description")
      fi
      ;;
  esac
fi

# --- Output ---
if [[ ${#VIOLATIONS[@]} -eq 0 ]]; then
  echo "PREFLIGHT: clean"
  exit 0
fi

echo "PREFLIGHT: ${#VIOLATIONS[@]} violation(s) found"
for i in "${!REMEDIATIONS[@]}"; do
  echo "  - ${REMEDIATIONS[$i]}"
done
exit 1
