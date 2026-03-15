---
name: requirements
description: Use when the user wants to adopt an open source system. Extracts structured requirements through 5 critical questions.
---
# Requirements Gathering

## Metadata
```yaml
position: Discovery > user wants to adopt an open source system
triggers:
  - "I need a wiki / monitoring / CI system / ..."
  - New open source system adoption request
  - "What should we use for X?"
```

## Procedure

### Step 0: Allocate LINK-ID

```bash
LINK_ID=$(${CLAUDE_PLUGIN_ROOT}/scripts/sclone-state.sh next-link-id .)
${CLAUDE_PLUGIN_ROOT}/scripts/sclone-state.sh set . ".link_id" "\"$LINK_ID\""
${CLAUDE_PLUGIN_ROOT}/scripts/sclone-state.sh set . ".phase" '"DISCOVERY"'
```

Use the returned LINK-ID (e.g., `SC-0001`) for all artefact names in this workflow.

**Create link node in Core:** follow `skills/memory/steps/create-link-node.md` with status `requirements` and workflow `full`.
> **Guard:** If `memory_record` is not available → skip silently.

### Step 0.5: Query Core Memory for Existing Context

> **Guard:** If `memory_search` is not available → skip to Step 1.

```
memory_search "<capability-name> OR <system-name>"
memory_query_decisions domain="sclone"
memory_query_services
```
Look for:
- Existing services that already provide this capability → avoid duplication
- Prior evaluations of the same category → learn from past decisions
- Known Good Choices in the technology selection principles → pre-seed candidates

Present relevant findings to the human: "Core memory shows these related services already exist: ..."

### Step 1: The 5 Critical Questions

Ask these. Do **not** proceed until all are answered:

```yaml
1_PROBLEM:
  question: "What problem are you trying to solve? What capability do you need?"
  output: functional need statement, use case description
  example: "We need a documentation wiki that supports markdown and has search"

2_EXISTING_IDEA:
  question: "Do you already have a system in mind, or should we evaluate options?"
  output: preferred system name OR "evaluate options"
  follow_up: "If yes — what attracted you to it? Have you used it before?"

3_USERS:
  question: "Who will use this system and how? (internal team, external users, machine-to-machine)"
  output: user base, access model, OIDC/SSO requirements
  drives: Keycloak wiring, network exposure, role-based access

4_DATA:
  question: "What data does this system handle? How critical is it?"
  output: persistence requirements, backup needs, compliance sensitivity
  drives: volume definitions, backup strategy, GDPR considerations

5_INTEGRATION:
  question: "How does this connect to your existing services?"
  output: dependencies, APIs consumed/exposed, data flows
  drives: dependency graph, service mesh, reverse proxy config
```

### Step 2: Define Scope Boundaries

```markdown
## Scope

### In Scope
- [ ] capability 1
- [ ] capability 2

### Out of Scope
- capability X (reason: not needed for initial deployment)
- capability Y (reason: handled by existing service Z)

### Known Constraints
- Must work behind Tailscale (no public ports)
- Must integrate with Keycloak for SSO (if user-facing)
- Must be deployable via Docker Compose
```

**Rule:** Out-of-scope list must have ≥1 item. If everything is "in scope," scope is undefined.

### Step 3: Identify Initial Candidates

Based on the answers:
1. Check Known Good Choices in `docs/technology-selection-principles.md`
2. If user has a preferred system, note it as the primary candidate
3. Identify 1-2 alternatives for comparison
4. Record candidate list in state:
   ```bash
   ${CLAUDE_PLUGIN_ROOT}/scripts/sclone-state.sh set . ".candidates" '["candidate1", "candidate2"]'
   ```

### Step 4: Write Requirements Document

Create `plans/{LINK-ID}_requirements.md`:

```markdown
# {LINK-ID} Requirements: {Capability Name}

## Problem Statement
[From question 1_PROBLEM]

## Existing Idea
[From question 2_EXISTING_IDEA — "User prefers X" or "Open evaluation"]

## Users & Access
[From question 3_USERS]

## Data & Persistence
[From question 4_DATA]

## Integration Points
[From question 5_INTEGRATION]

## Scope
### In Scope
- ...
### Out of Scope
- ...

## Initial Candidates
1. {candidate} — {brief rationale}
2. {candidate} — {brief rationale}

## Constraints
- Sprantic stack alignment required (see technology-selection-principles.md)
- [additional constraints from answers]
```

### Step 5: Record to Core Memory

> **Guard:** If `memory_search` is not available → skip silently.

1. **Record:** follow `skills/memory/steps/record-decision.md` with title "Requirements: {capability}"
2. **Relate:** create edges to existing services found in step 0.5

### Step 6: Trigger Next Skill

```bash
${CLAUDE_PLUGIN_ROOT}/scripts/sclone-state.sh set . ".gates.requirements.status" '"done"'
```

> "Requirements documented. Run `/sclone:evaluate` to evaluate candidates against technology selection principles."

## Verification
- [ ] All 5 critical questions answered
- [ ] Scope has ≥1 out-of-scope item
- [ ] At least 1 candidate identified
- [ ] Requirements doc written to `plans/`

## Failure Modes
- **Assumption injection:** Filling in requirements without asking the human
- **Skipping question 2:** Not checking if user already has a preference
- **Ignoring existing services:** Not checking Core memory for duplicates
- **Unbounded scope:** Everything listed as "in scope" with no exclusions
