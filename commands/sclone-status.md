---
name: sclone-status
description: Show current SCLONE workflow status
---

# /sclone:status — Workflow Status

## Procedure

1. Read state file:
   ```bash
   cat .claude/sclone-state.json
   ```

2. Present status table:

| Field | Value |
|-------|-------|
| Phase | {phase} |
| LINK-ID | {link_id} |
| Selected System | {selected_system} |
| Workflow | {workflow} |

3. Show gate status:

| Gate | Status |
|------|--------|
| Requirements | {gates.requirements.status} |
| Evaluation | {gates.evaluation.status} |
| OK Point | {gates.ok_point.status} |
| Configuration | {gates.configuration.status} |
| Verification | {gates.verification.status} |
| Done Point | {gates.done_point.status} |
| Preparation | {gates.preparation.status} |
