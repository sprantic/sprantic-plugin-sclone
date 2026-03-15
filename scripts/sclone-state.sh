#!/bin/bash
# sclone-state.sh — Read/write sclone-state.json helper
# Usage:
#   sclone-state.sh init <project_dir>
#   sclone-state.sh get  <project_dir> <jq_path>
#   sclone-state.sh set  <project_dir> <jq_path> <value>
#   sclone-state.sh next-link-id <project_dir>
#   sclone-state.sh check <project_dir> <gate_name>
set -euo pipefail

_json_get() {
  local file="$1" path="$2"
  if command -v jq >/dev/null 2>&1; then
    jq -r "$path" "$file" 2>/dev/null
  elif command -v python3 >/dev/null 2>&1; then
    _SCLONE_FILE="$file" _SCLONE_PATH="$path" python3 -c "
import json, sys, os
with open(os.environ['_SCLONE_FILE']) as f: data = json.load(f)
keys = os.environ['_SCLONE_PATH'].lstrip('.').split('.')
val = data
for k in keys:
    if isinstance(val, dict) and k in val:
        val = val[k]
    else:
        print('null'); sys.exit(0)
print(val if val is not None else 'null')
" 2>/dev/null
  else
    echo "ERROR: jq or python3 required" >&2
    return 1
  fi
}

_json_set() {
  local file="$1" path="$2" value="$3"
  local tmp="${file}.tmp.$$"
  if command -v jq >/dev/null 2>&1; then
    jq "$path = $value" "$file" > "$tmp" 2>/dev/null && mv "$tmp" "$file"
  elif command -v python3 >/dev/null 2>&1; then
    _SCLONE_FILE="$file" _SCLONE_PATH="$path" _SCLONE_VALUE="$value" _SCLONE_TMP="$tmp" python3 -c "
import json, sys, os
with open(os.environ['_SCLONE_FILE']) as f: data = json.load(f)
keys = os.environ['_SCLONE_PATH'].lstrip('.').split('.')
obj = data
for k in keys[:-1]:
    if k not in obj or not isinstance(obj[k], dict):
        obj[k] = {}
    obj = obj[k]
obj[keys[-1]] = json.loads(os.environ['_SCLONE_VALUE'])
with open(os.environ['_SCLONE_TMP'], 'w') as f: json.dump(data, f, indent=2)
" 2>/dev/null && mv "$tmp" "$file"
  else
    echo "ERROR: jq or python3 required" >&2
    return 1
  fi
}

CMD="${1:-}"
PROJECT_DIR="${2:-}"

if [[ -z "$CMD" || -z "$PROJECT_DIR" ]]; then
  echo "Usage: sclone-state.sh <init|get|set|check> <project_dir> [args...]" >&2
  exit 1
fi

STATE_FILE="$PROJECT_DIR/.claude/sclone-state.json"

case "$CMD" in
  init)
    mkdir -p "$PROJECT_DIR/.claude"
    if [[ ! -f "$STATE_FILE" ]]; then
      cat > "$STATE_FILE" <<'EOF'
{
  "schema_version": 1,
  "phase": "IDLE",
  "project_prefix": "",
  "link_counter": 0,
  "link_id": "--",
  "branch": "",
  "workflow": "full",
  "candidates": [],
  "selected_system": "",
  "gates": {},
  "quality_gates": {}
}
EOF
    fi
    ;;

  get)
    JQ_PATH="${3:-}"
    if [[ -z "$JQ_PATH" ]]; then
      echo "Usage: sclone-state.sh get <project_dir> <jq_path>" >&2
      exit 1
    fi
    if [[ ! -f "$STATE_FILE" ]]; then
      echo "null"
      exit 0
    fi
    _json_get "$STATE_FILE" "$JQ_PATH"
    ;;

  set)
    JQ_PATH="${3:-}"
    VALUE="${4:-}"
    if [[ -z "$JQ_PATH" || -z "$VALUE" ]]; then
      echo "Usage: sclone-state.sh set <project_dir> <jq_path> <value>" >&2
      exit 1
    fi
    if [[ ! -f "$STATE_FILE" ]]; then
      echo "ERROR: sclone-state.json not found. Run 'sclone-state.sh init' first." >&2
      exit 1
    fi
    _json_set "$STATE_FILE" "$JQ_PATH" "$VALUE"
    ;;

  check)
    GATE_NAME="${3:-}"
    if [[ -z "$GATE_NAME" ]]; then
      echo "Usage: sclone-state.sh check <project_dir> <gate_name>" >&2
      exit 1
    fi
    if [[ ! -f "$STATE_FILE" ]]; then
      exit 1
    fi
    STATUS=$(_json_get "$STATE_FILE" ".gates.${GATE_NAME}.status")
    if [[ "$STATUS" == "done" ]]; then
      exit 0
    else
      exit 1
    fi
    ;;

  next-link-id)
    if [[ ! -f "$STATE_FILE" ]]; then
      echo "ERROR: sclone-state.json not found. Run 'sclone-state.sh init' first." >&2
      exit 1
    fi
    PREFIX=$(_json_get "$STATE_FILE" ".project_prefix")
    if [[ -z "$PREFIX" || "$PREFIX" == "null" ]]; then
      echo "ERROR: project_prefix not set. Run 'sclone init' to configure." >&2
      exit 1
    fi
    COUNTER=$(_json_get "$STATE_FILE" ".link_counter")
    if [[ -z "$COUNTER" || "$COUNTER" == "null" ]]; then
      COUNTER=0
    fi
    COUNTER=$((COUNTER + 1))
    _json_set "$STATE_FILE" ".link_counter" "$COUNTER"
    printf '%s-%04d\n' "$PREFIX" "$COUNTER"
    ;;

  *)
    echo "Unknown command: $CMD" >&2
    echo "Usage: sclone-state.sh <init|get|set|check|next-link-id> <project_dir> [args...]" >&2
    exit 1
    ;;
esac
