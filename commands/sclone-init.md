---
name: sclone-init
description: Initialize project for SCLONE workflow
---

# /sclone:init — Initialize Project

## Procedure

1. **Initialize state file:**
   ```bash
   ${CLAUDE_PLUGIN_ROOT}/scripts/sclone-state.sh init .
   ```

2. **Set project prefix:** Ask the user for a 2-4 character project prefix (e.g., `SC` for sclone evaluations). Set it:
   ```bash
   ${CLAUDE_PLUGIN_ROOT}/scripts/sclone-state.sh set . ".project_prefix" '"SC"'
   ```

3. **Run preflight checks:**
   ```bash
   ${CLAUDE_PLUGIN_ROOT}/scripts/sclone-preflight.sh .
   ```

4. **Confirm ready:** Report state file location and prefix to the user.

> "Project initialized for SCLONE. Prefix: {PREFIX}. Run `/sclone:requirements` to start evaluating an open source system."
