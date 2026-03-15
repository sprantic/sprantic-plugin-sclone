# SRUN Integration

## Handoff Contract

SCLONE prepares open source systems for deployment. SRUN deploys them. The handoff artifact is the **build manifest**.

## Build Manifest

At Done Point, SCLONE generates `.claude/build-manifest.yaml` with `source: sclone`. SRUN consumes this manifest identically to SBUILD manifests, with two additional fields:

- `license` — SPDX identifier of the upstream project
- `upstream` — Original upstream repository URL

## LINK-ID Traceability

SCLONE's LINK-ID (e.g., `SC-0042`) is carried through to SRUN's deploy result, enabling end-to-end traceability from requirement to running service.

## What SCLONE Produces

| Artifact | Purpose |
|----------|---------|
| Build manifest | Service definitions, dependencies, env vars for SRUN |
| Docker Compose fragments | Service configuration ready for SRUN's IaC generation |
| Environment variables | Required and optional env vars with defaults |
| Volume definitions | Persistent storage requirements |
| Dependency declarations | Which other services are required |

## What SRUN Does

SRUN treats SCLONE output exactly like SBUILD output — the deployment process is identical regardless of whether the software is homegrown or open source.
