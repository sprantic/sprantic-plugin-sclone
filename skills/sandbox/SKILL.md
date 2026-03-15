---
name: sandbox
description: Set up quick sandbox installation for plausibility checks before OK Point decision.
---
# Sandbox Installation

## Metadata
```yaml
position: Selection > optional, before OK Point
triggers:
  - Candidate has sandbox_available: true in evaluation
  - Human requests plausibility check
  - Close candidates need hands-on comparison
```

## Procedure

### Step 1: Load Sandbox Instructions

1. Read evaluation matrix: `plans/{LINK-ID}_evaluation.yaml`
2. Extract `sandbox_instructions` for the candidate(s) to test

### Step 2: Set Up Sandbox

For each candidate to test:

1. **Create isolated sandbox directory:**
   ```bash
   mkdir -p /tmp/sclone-sandbox-{LINK-ID}/{candidate-name}
   ```

2. **Run sandbox installation** using the instructions from the evaluation (typically a `docker run` or `docker compose up`):
   - Use ephemeral containers (no persistent volumes)
   - Map to non-conflicting ports
   - Set reasonable timeouts

3. **Verify sandbox is running:**
   - Check container health
   - Verify web UI is accessible (if applicable)
   - Check API endpoint responds (if applicable)

### Step 3: Run Plausibility Checks

Against each running sandbox:

1. Load Gherkin tests from `plans/{LINK-ID}_acceptance.feature`
2. Manually verify key scenarios against the sandbox:
   - Can the core functionality be demonstrated?
   - Does the UI/API behave as expected?
   - Are there obvious gaps or surprises?

3. Document findings:
   ```markdown
   ## Sandbox Results: {candidate}

   | Scenario | Result | Notes |
   |----------|--------|-------|
   | {scenario 1} | PASS/FAIL/PARTIAL | {observations} |
   ```

### Step 4: Clean Up

```bash
docker compose -f /tmp/sclone-sandbox-{LINK-ID}/{candidate}/docker-compose.yaml down -v 2>/dev/null || true
rm -rf /tmp/sclone-sandbox-{LINK-ID}
```

### Step 5: Report

Present sandbox findings to the human alongside the evaluation matrix. Update the evaluation if sandbox testing revealed new information.

> "Sandbox testing complete. Return to `/sclone:evaluate` for OK Point decision."

## Verification
- [ ] Sandbox started successfully
- [ ] Key Gherkin scenarios checked
- [ ] Findings documented
- [ ] Sandbox cleaned up

## Failure Modes
- **Sandbox leak:** Not cleaning up containers after testing
- **Port conflicts:** Using ports that clash with existing services
- **Over-testing:** Spending too long on sandbox — this is a plausibility check, not a full evaluation
