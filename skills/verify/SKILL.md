---
name: verify
description: Run prepared Gherkin tests and adversarial environment fit review. Ends with Done Point.
---
# Verification & Litigation

## Metadata
```yaml
position: Verification > after configuration
triggers:
  - After /sclone:configure completes
  - Explicit /sclone:verify invocation
requires: configuration gate passed
gate: Done Point (human approves for SRUN handoff)
```

## Why Two Stages?

Stage 1 checks **requirement fulfillment** (do the Gherkin tests pass?). Stage 2 checks **environment fit** (does this configuration work in our infrastructure?). Combining them causes both to suffer.

## Procedure

### Stage 1: Acceptance Test Verification

1. Read acceptance tests: `plans/{LINK-ID}_acceptance.feature`
2. Read configuration: `plans/{LINK-ID}_configuration.md`
3. Read config artifacts: `config/{LINK-ID}/`

For each Gherkin scenario:

| Scenario | Verifiable? | Method | Result |
|----------|-------------|--------|--------|
| {scenario} | YES/NO | config inspection / sandbox / documentation | PASS/FAIL/DEFERRED |

- **Config inspection:** Can the requirement be verified by examining the configuration?
- **Sandbox:** Spin up the configured system and test (if practical)
- **Documentation:** Is the upstream documentation clear that the feature works as expected?

Mark any FAIL scenarios with specific gaps in the configuration.

### Stage 2: Environment Litigation

Delegate to the **Environment Litigator** agent (`agents/environment-litigator.md`) with:
- The configuration artifacts (`config/{LINK-ID}/`)
- The build manifest draft
- The requirements document

The Environment Litigator checks:
- Network fit (Tailscale, ports, Caddy)
- Auth fit (Keycloak OIDC)
- Data fit (volumes, PostgreSQL, backups)
- Dependency fit (services exist?)
- Configuration fit (env vars, secrets, git-friendly)
- Resource fit (server sizing, isolation)

**Mandate:** The litigator must find ≥3 issues.

### Stage 3: Resolve Findings

For each finding from both stages:

| # | Finding | Source | Severity | Resolution |
|---|---------|--------|----------|------------|
| 1 | {description} | acceptance/litigation | CRITICAL/HIGH/MEDIUM/LOW | {what was changed} |

- **CRITICAL/HIGH:** Must be resolved before Done Point
- **MEDIUM:** Should be resolved, document if deferred
- **LOW:** Document for future improvement

**Record findings in Core:** follow `skills/memory/steps/record-learning.md` for CRITICAL/HIGH findings.
> **Guard:** If `memory_record_learning` is not available → skip silently.

### Stage 4: Done Point Gate

Present to the human for approval:

```markdown
## Done Point — Configuration Verified

**LINK-ID:** {LINK-ID}
**System:** {selected system}

### Acceptance Test Results
- {X} PASS / {Y} FAIL / {Z} DEFERRED

### Litigation Findings
- {N} findings total
- {resolved} resolved / {deferred} deferred
- CRITICAL/HIGH issues: {list or "none remaining"}

### Configuration Artifacts
- Docker Compose: config/{LINK-ID}/docker-compose.yaml
- Environment: config/{LINK-ID}/env.example
- Integration: {list}

### Decision needed:
- [ ] Approve — proceed to build manifest for SRUN
- [ ] Request changes — fix issues before proceeding
```

On approval:
```bash
${CLAUDE_PLUGIN_ROOT}/scripts/sclone-state.sh set . ".gates.done_point.status" '"done"'
${CLAUDE_PLUGIN_ROOT}/scripts/sclone-state.sh set . ".phase" '"PREPARATION"'
```

**Record Done Point decision in Core:** follow `skills/memory/steps/record-decision.md` with title "Done Point: {system} verified for {capability}".
> **Guard:** If `memory_record_decision` is not available → skip silently.

> "Configuration verified. Run `/sclone:prepare` to generate the build manifest for SRUN."

## Verification
- [ ] All acceptance scenarios evaluated
- [ ] Environment Litigator ran with ≥3 findings
- [ ] CRITICAL/HIGH findings resolved
- [ ] Human approved at Done Point

## Failure Modes
- **Rubber-stamp litigation:** Litigator finding 0 issues (re-run with harder scrutiny)
- **Skipping acceptance tests:** Jumping straight to litigation without checking requirements
- **Auto-approving Done Point:** Proceeding without human sign-off
- **Deferred everything:** Marking all findings as deferred to avoid fixing them
