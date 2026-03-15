# Create Link Node

> **Guard:** If `memory_record` is not available → skip this step silently.

Create the hub node when a new LINK-ID is allocated.

```
memory_record(
  table: "link",
  data: {
    name: "{LINK-ID}",
    title: "{capability name}",
    status: "requirements",
    started: "{today ISO date}",
    workflow: "full",
    link_id: "{LINK-ID}",
    domain: "sclone",
    tags: ["sclone", "{capability-category}"]
  }
)
```

All subsequent records link to this node via `belongs_to` edges.
