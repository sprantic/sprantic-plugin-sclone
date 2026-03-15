# Memory Integration Skill

## Trigger
- Automatically invoked by other SCLONE skills at lifecycle boundaries
- Not invoked directly by operators

## Purpose
Record SCLONE decisions, learnings, and evaluation results in Sprantic Core's knowledge graph. Core's graph provides cross-plugin queryability, decision tracing, and pattern detection. SCLONE operates normally without Core — memory is secondary enrichment, never blocking.

## Availability
Memory hooks are **optional**. If Core MCP tools are unavailable, skills skip memory steps and operate normally. Every memory step begins with a guard:

```
If memory_search is not available → skip this step silently.
```

## link_id Convention

All memory records include the `link_id` field set to the active LINK-ID (e.g., `SC-0001`). This enables queries like `SELECT * FROM decision WHERE link_id = 'SC-0001'` to find everything from a single evaluation.

## Node Types

SCLONE projects the following node types into Core:

| Node type | Core table | Created when | Tool |
|-----------|-----------|--------------|------|
| **Link (hub node)** | `link` | At LINK-ID allocation | `memory_record` |
| Requirements scope | `decision` | After requirements approval | `memory_record_decision` |
| Technology selection | `decision` | OK Point (system chosen) | `memory_record_decision` |
| Configuration complete | `decision` | Done Point | `memory_record_decision` |
| Evaluation finding | `learning` | After evaluation | `memory_record_learning` |
| Verification finding | `learning` | After verification | `memory_record_learning` |
| Service stub | `service` | After build manifest | `memory_record_service` |

## Edge Types

SCLONE uses these shared edge types:

| Edge | From → To | Meaning |
|------|-----------|---------|
| `belongs_to` | any → link | "This record is part of evaluation LINK-ID" |
| `motivated_by` | decision → learning/decision | "This decision was informed by prior knowledge" |
| `supersedes` | decision → decision | "Re-evaluation supersedes prior selection" |
| `depends_on` | service → service | "Depends on external service at runtime" |
| `deploys` | decision → service | "Done Point decision links to prepared service" |
| `relates_to` | decision → decision | "Cross-plugin: sclone decision relates to sbuild/srun decision" |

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
