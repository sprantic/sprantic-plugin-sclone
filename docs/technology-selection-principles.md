# Technology Selection Principles

**Owner:** SCLONE plugin
**Status:** Living document — evolves with every evaluation

When SCLONE evaluates open source candidates for a user's requirements, it scores them against these principles. All principles must be considered; violations must be explicitly justified.

## Core Principles (Ordered by Priority)

### 1. Open Source
The component must be open source (OSI-approved license). No proprietary/commercial dependencies. Prefer copyleft-friendly licenses (Apache 2.0, MIT, MPL 2.0). BSL/SSPL are not acceptable.

### 2. Open Standards
The component must implement or support open standards (OIDC, OAuth2, S3-compatible, SQL, REST, gRPC, OCI). Proprietary protocols or data formats are a disqualifier.

### 3. Automated Deployment
The component must be deployable without manual steps. Docker images available, configuration expressible as code, no click-through wizards required for initial setup.

### 4. Git-Based Configuration
All configuration must be expressible as files that can be version-controlled in Git. No configuration that lives only in a database or admin UI without export capability.

### 5. Tech Stack Ecosystem Fit
Prefer components that align with the existing sprantic stack:
- **Runtime:** Docker Compose (V1), Kubernetes (future)
- **IaC:** OpenTofu / Terraform provider ecosystem
- **Auth:** Keycloak-compatible (OIDC/SAML)
- **Network:** Tailscale-compatible (works behind NAT, no public ports required)
- **Proxy:** Caddy-compatible (or similar automatic TLS)
- **Database:** PostgreSQL preferred
- **Language ecosystem:** Go, TypeScript, Python preferred for extensibility

### 6. Terraform Provider Available
Strongly prefer components with an existing Terraform/OpenTofu provider. This enables full IaC lifecycle management. Components without a provider require custom provisioners — acceptable but adds operational cost.

### 7. API-First
The component must expose a comprehensive API (REST or gRPC) for programmatic management. Admin-UI-only tools are not acceptable. The API should cover all operations available in any UI.

### 8. OIDC Compatible
The component must support OIDC authentication for user-facing interfaces. This enables SSO via Keycloak. Components that only support local auth or basic auth are acceptable only for machine-to-machine internal services.

---

## Evaluation Matrix Template

When SCLONE evaluates candidates, it presents a comparison table:

| Criterion | Option A | Option B | Option C |
|-----------|----------|----------|----------|
| Open Source | ✅ Apache 2.0 | ✅ MIT | ⚠️ BSL |
| Open Standards | ✅ S3-compatible | ✅ S3-compatible | ✅ S3-compatible |
| Automated Deploy | ✅ Official Docker image | ✅ Docker image | ⚠️ Manual install |
| Git-Based Config | ✅ YAML config files | ✅ ENV-based | ❌ DB-only config |
| Stack Fit | ✅ PostgreSQL, Go | ⚠️ MySQL only | ✅ PostgreSQL |
| TF Provider | ✅ Official | ❌ None | ⚠️ Community |
| API-First | ✅ Full REST API | ⚠️ Partial API | ✅ Full REST + gRPC |
| OIDC | ✅ Native OIDC | ⚠️ Via proxy | ✅ Native OIDC |
| **Score** | **8/8** | **5/8** | **6/8** |

SCLONE always presents at least 2 options with this evaluation. If the user already has a preferred system, evaluate it against the principles and present alternatives only if the preferred system scores below 6/8.

---

## Known Good Choices (Proven in Sprantic Stack)

| Capability | Component | Why |
|------------|-----------|-----|
| Identity & Auth | Keycloak | OIDC, SAML, TF provider, PostgreSQL, open source |
| Object Storage | MinIO | S3-compatible, TF provider, OIDC, Docker, open source |
| Event Streaming | Apache Kafka | Open standard, Docker, massive ecosystem |
| Reverse Proxy | Caddy | Automatic TLS, simple config, Docker, open source |
| IaC Engine | OpenTofu | Terraform-compatible, open source fork |
| IaC Platform | OTF | TFE-compatible, open source, OIDC |
| VPN/Network | Tailscale | WireGuard-based, MagicDNS, SSH, HTTPS certs |
| Remote Access | Apache Guacamole | RDP/SSH/VNC gateway, OIDC, Docker, open source |
| Secrets Management | OpenBao (planned) | Vault-compatible, open source |
| Analytics DB | DuckDB (candidate) | Embedded, SQL, open source, zero-ops |

---

## Revision History

| Date | Change | Reason |
|------|--------|--------|
| 2026-03-09 | Initial version | Created during SRUN-001 spec phase |
| 2026-03-15 | Transferred to SCLONE | Technology selection is SCLONE's responsibility |
