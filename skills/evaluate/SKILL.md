---
name: evaluate
description: Evaluate and compare OSS candidates against technology selection principles. Produces Gherkin tests and comparison matrix. Ends with OK Point.
---
# Technology Evaluation

## Metadata
```yaml
position: Selection > after requirements gathered
triggers:
  - After /sclone:requirements completes
  - Explicit /sclone:evaluate invocation
gate: OK Point (human approves system selection)
```

## Procedure

### Step 1: Load Context

1. Read `plans/{LINK-ID}_requirements.md`
2. Read `docs/technology-selection-principles.md`
3. Read candidate list from state:
   ```bash
   ${CLAUDE_PLUGIN_ROOT}/scripts/sclone-state.sh get . ".candidates"
   ```

### Step 2: Research Candidates

For each candidate, research via web search:
- Official repository and documentation
- License (SPDX identifier)
- Docker image availability
- Configuration format
- API documentation
- OIDC/SSO support
- Terraform/OpenTofu provider
- Community health (stars, recent commits, release cadence)

If fewer than 2 candidates exist, research alternatives to ensure comparison is possible.

### Step 3: Score Against Principles

Delegate to the **Evaluator agent** (`agents/evaluator.md`) with:
- The requirements document
- The technology selection principles
- The candidate list

The Evaluator produces:
- Evaluation matrix (scores per principle per candidate)
- Gherkin tests for requirement verification
- Sandbox availability assessment
- Recommendation with rationale

### Step 4: Write Evaluation Artifacts

1. Save evaluation matrix as `plans/{LINK-ID}_evaluation.yaml` (following `templates/evaluation-matrix.yaml`)
2. Save Gherkin tests as `plans/{LINK-ID}_acceptance.feature`
3. Save comparison summary as `plans/{LINK-ID}_comparison.md`

### Step 5: Multi-Candidate Comparison (if applicable)

If more than one candidate scores ≥ 6/8:
- Present side-by-side comparison to the human
- Highlight differentiating factors
- Note where sandbox testing could resolve uncertainty

If the user's preferred system scores < 6/8:
- Present the scoring with evidence
- Recommend alternatives that score higher
- Let the human decide — principles are guidelines, not absolutes

### Step 6: Sandbox Offer

If any candidate has `sandbox_available: true`:
> "Sandbox installation is available for {candidate}. Run `/sclone:sandbox` to test it before deciding. This is optional but recommended when choosing between close candidates."

### Step 7: OK Point Gate

Present to the human for approval:

```markdown
## OK Point — System Selection

**LINK-ID:** {LINK-ID}
**Requirement:** {capability name}
**Recommended system:** {name} (score: {X}/8)

### Evaluation Summary
{comparison highlights}

### Gherkin Tests Prepared
{count} acceptance scenarios ready for verification after configuration

### Decision needed:
- [ ] Approve {recommended system}
- [ ] Choose alternative: {other candidate}
- [ ] Request more evaluation / sandbox testing
```

On approval:
```bash
${CLAUDE_PLUGIN_ROOT}/scripts/sclone-state.sh set . ".selected_system" '"chosen-system"'
${CLAUDE_PLUGIN_ROOT}/scripts/sclone-state.sh set . ".gates.ok_point.status" '"done"'
${CLAUDE_PLUGIN_ROOT}/scripts/sclone-state.sh set . ".phase" '"CONFIGURATION"'
```

**Record OK Point decision in Core:** follow `skills/memory/steps/record-decision.md` with title "OK Point: selected {system} for {capability}".
> **Guard:** If `memory_record_decision` is not available → skip silently.

> "System selected. Run `/sclone:configure` to build configuration artifacts."

## Verification
- [ ] All candidates scored against 8 principles
- [ ] Gherkin acceptance tests generated
- [ ] Comparison summary written
- [ ] Human approved system selection at OK Point

## Failure Modes
- **Single-candidate bias:** Only evaluating the user's preferred system without alternatives
- **Principle skipping:** Not scoring all 8 principles for every candidate
- **Missing Gherkin tests:** Proceeding without defining what "working" means
- **Auto-approving:** Selecting a system without human OK Point
