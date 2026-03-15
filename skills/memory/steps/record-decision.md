# Record Decision

> **Guard:** If `memory_record_decision` is not available → skip this step silently.

Record decisions at lifecycle boundaries.

## At Requirements
```
memory_record_decision(
  title: "Requirements: {capability name}",
  body: "SCLONE requirements gathered for {capability}. Candidates: {list}. Key constraints: {constraints}.",
  domain: "sclone",
  project: "{LINK-ID}",
  link_id: "{LINK-ID}",
  tags: ["sclone", "requirements", "{capability-category}"]
)
```

## At OK Point (System Selected)
```
memory_record_decision(
  title: "OK Point: selected {system} for {capability}",
  body: "Selected {system} (score {X}/8) over alternatives: {alternatives}. Key differentiators: {reasons}.",
  domain: "sclone",
  project: "{LINK-ID}",
  link_id: "{LINK-ID}",
  tags: ["sclone", "ok-point", "technology-selection", "{system-name}"]
)
```

Then create edges:
- `belongs_to` → link node
- `motivated_by` → any prior decisions/learnings that influenced the choice

## At Done Point (Configuration Verified)
```
memory_record_decision(
  title: "Done Point: {system} verified for {capability}",
  body: "Configuration verified. Acceptance tests: {pass}/{total}. Litigation findings: {count} ({resolved} resolved). Ready for SRUN deployment.",
  domain: "sclone",
  project: "{LINK-ID}",
  link_id: "{LINK-ID}",
  tags: ["sclone", "done-point", "{system-name}"]
)
```

Then create edges:
- `belongs_to` → link node
- `deploys` → service stub (from project-artifact step)
