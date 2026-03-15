---
name: prepare
description: Generate build manifest for SRUN deployment handoff.
---
# Build Manifest Preparation

## Metadata
```yaml
position: Preparation > after Done Point
triggers:
  - After Done Point approved
  - Explicit /sclone:prepare invocation
requires: Done Point gate passed
```

## Procedure

### Step 1: Load Context

1. Read configuration: `plans/{LINK-ID}_configuration.md`
2. Read config artifacts: `config/{LINK-ID}/`
3. Read evaluation: `plans/{LINK-ID}_evaluation.yaml`
4. Get selected system and LINK-ID from state

### Step 2: Generate Build Manifest

Create `.claude/build-manifest.yaml` following `templates/build-manifest.yaml`:

```yaml
schema_version: "1.0"
source: sclone
LINK_ID: "{LINK-ID}"
repo: "{upstream repo URL}"
version: "{upstream version}"
license: "{SPDX identifier}"
upstream: "{upstream repo URL}"

services:
  - name: "{service name}"
    type: "{backend|frontend|worker|database}"
    runtime: "{upstream Docker image}"
    dockerfile: ""   # empty for upstream images
    ports: [{ports from config}]
    volumes:
      - name: "{volume name}"
        path: "{mount path}"
        persistent: true
    env_vars:
      # from config/{LINK-ID}/env.example
      - name: "{VAR_NAME}"
        required: true/false
        secret: true/false
        default: "{default value}"

build:
  command: ""   # usually empty for OSS
  output: ""

depends_on: [{dependencies from config}]
```

### Step 3: Validate Manifest

Check:
- [ ] `source` is `sclone`
- [ ] `LINK_ID` matches active LINK-ID
- [ ] `license` is a valid SPDX identifier
- [ ] At least one service defined
- [ ] All required env vars from config are listed
- [ ] Dependencies match configuration summary

### Step 4: Record to Core Memory

> **Guard:** If `memory_record_service` is not available → skip silently.

1. **Record service:** follow `skills/memory/steps/project-artifact.md`
2. **Create edges:** link to Done Point decision via `deploys`, link dependencies via `depends_on`

### Step 5: Update State

```bash
${CLAUDE_PLUGIN_ROOT}/scripts/sclone-state.sh set . ".gates.preparation.status" '"done"'
${CLAUDE_PLUGIN_ROOT}/scripts/sclone-state.sh set . ".phase" '"DONE"'
```

Report to the human:

> "Build manifest generated at `.claude/build-manifest.yaml` (source: sclone, LINK-ID: {LINK-ID}).
> Ready for SRUN deployment: `/srun:deploy . --manifest .claude/build-manifest.yaml`"

## Verification
- [ ] Build manifest created at `.claude/build-manifest.yaml`
- [ ] Source is `sclone`
- [ ] LINK-ID present for traceability
- [ ] License and upstream fields populated
- [ ] All services and dependencies from config are represented

## Failure Modes
- **Missing LINK-ID:** Build manifest without traceability
- **Wrong source:** Using `sbuild` instead of `sclone`
- **Incomplete env vars:** Not carrying all required variables from config
- **Missing license:** OSS system without SPDX identifier
