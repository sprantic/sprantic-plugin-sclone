---
name: sclone-configure
description: Configure the selected open source system for deployment
---

# /sclone:configure — System Configuration

Load and execute the configure skill. Requires OK Point to have passed.

## Procedure

1. Verify OK Point gate is complete:
   ```bash
   ${CLAUDE_PLUGIN_ROOT}/scripts/sclone-state.sh check . "ok_point"
   ```
   If not complete, stop: "OK Point not approved. Run `/sclone:evaluate` first."

2. Load `skills/configure/SKILL.md`
3. Follow the skill procedure step by step
