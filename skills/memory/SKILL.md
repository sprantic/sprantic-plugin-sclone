# Memory Integration Skill

## Trigger
- Automatically invoked by other SCLONE skills at lifecycle boundaries
- Not invoked directly by operators

## Purpose
Record SCLONE decisions, learnings, and evaluation results in Sprantic Core's knowledge graph. SCLONE operates normally without Core — memory is secondary enrichment, never blocking.

## Availability
Memory hooks are **optional**. If Core MCP tools are unavailable, skills skip memory steps and operate normally. Every memory step begins with a guard:

```
If memory_search is not available → skip this step silently.
```

## Procedures

### Create Link Node — At LINK-ID Allocation
→ `steps/create-link-node.md`

### Query — Before Acting
→ `steps/query.md`

### Record Decision — At Lifecycle Boundaries
→ `steps/record-decision.md`

### Record Learning — After Observations
→ `steps/record-learning.md`

### Project Artifact — After Build Manifest
→ `steps/project-artifact.md`
