# Record Learning

> **Guard:** If `memory_record_learning` is not available → skip this step silently.

Capture non-obvious insights from evaluation, sandbox testing, and litigation.

## When to Record
- CRITICAL or HIGH severity litigation findings
- Surprising evaluation results (system scored unexpectedly)
- Sandbox testing revealed undocumented behavior
- Configuration gotchas not in upstream docs

## Template
```
memory_record_learning(
  title: "{concise finding}",
  body: "{what happened, why it matters, what to do differently}",
  category: "sclone",
  link_id: "{LINK-ID}",
  tags: ["sclone", "{system-name}", "{finding-category}"]
)
```

Then create edges:
- `belongs_to` → link node
- `relates_to` → relevant decision (if the finding impacts a prior decision)
