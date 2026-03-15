#!/bin/bash
# branch-guard.sh — Prevents commits on protected branches
# Registered as PreToolUse hook on Bash
set -euo pipefail

BRANCH=$(git branch --show-current 2>/dev/null || echo "")

case "$BRANCH" in
  main|master|develop)
    # Check if the command looks like a commit
    if echo "$TOOL_INPUT" | grep -qE '(git commit|git merge|git cherry-pick)'; then
      echo "BLOCKED: Cannot commit directly to '$BRANCH'. Create a feature branch first."
      exit 2
    fi
    ;;
esac

exit 0
