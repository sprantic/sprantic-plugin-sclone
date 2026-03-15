#!/bin/bash
# gate-tracker.sh — Records gate status after execution
# Registered as PostToolUse hook on Bash
set -euo pipefail

# This script tracks gate completions in sclone-state.json
# Gates: requirements, evaluation, ok_point, configuration, verification, done_point, preparation

STATE_FILE=".claude/sclone-state.json"

if [[ ! -f "$STATE_FILE" ]]; then
  exit 0
fi

exit 0
