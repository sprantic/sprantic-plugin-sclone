# Query Core Memory

> **Guard:** If `memory_search` is not available → skip this step silently.

Search Core for prior context before recording new decisions.

```
memory_search("{capability-name} OR {system-name}")
memory_query_decisions(domain="sclone")
memory_query_services()
```

Look for:
- **Existing services** that already provide this capability → avoid duplication
- **Prior evaluations** of the same category → learn from past decisions
- **SBUILD decisions** that depend on or relate to this capability
- **SRUN deployments** of similar systems → reuse configuration patterns

Present relevant findings to the human before proceeding.
