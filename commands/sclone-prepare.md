---
name: sclone-prepare
description: Generate build manifest for SRUN handoff
---

# /sclone:prepare — Build Manifest Generation

Load and execute the prepare skill. Requires Done Point to have passed.

## Procedure

1. Verify Done Point gate is complete:
   ```bash
   ${CLAUDE_PLUGIN_ROOT}/scripts/sclone-state.sh check . "done_point"
   ```
   If not complete, stop: "Done Point not approved. Run `/sclone:verify` first."

2. Load `skills/prepare/SKILL.md`
3. Follow the skill procedure step by step
4. Report build manifest location to the user

> "Build manifest generated at `.claude/build-manifest.yaml`. Ready for SRUN deployment."
