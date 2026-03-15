# Project Artifact — Service Stub

> **Guard:** If `memory_record_service` is not available → skip this step silently.

Create a lightweight service stub in Core after generating the build manifest. This enables SRUN to find the service in the knowledge graph and enrich it with deployment details.

## Template
```
memory_record_service(
  name: "{service-name}",
  description: "Open source {system-name} for {capability}",
  service_type: "open-source",
  link_id: "{LINK-ID}",
  domain: "sclone",
  tags: ["sclone", "{system-name}", "open-source"]
)
```

Then create edges:
- `belongs_to` → link node
- `depends_on` → each dependency service (from build manifest `depends_on`)

The Done Point decision should link to this service via a `deploys` edge.
