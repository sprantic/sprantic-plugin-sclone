# Changelog

## 0.1.0 — 2026-03-15

### Added
- Initial SCLONE plugin structure
- **Discovery phase:** Requirements gathering with 5 critical questions (problem, existing idea, users, data, integration)
- **Selection phase:** Technology evaluation against 8 selection principles, Gherkin acceptance tests, multi-candidate comparison, sandbox installations
- **Configuration phase:** Docker Compose, env vars, Keycloak OIDC, Caddy reverse proxy configuration
- **Verification phase:** Acceptance test verification + adversarial environment litigation
- **Preparation phase:** Build manifest generation for SRUN handoff (`source: sclone`)
- Technology selection principles (transferred from SRUN)
- Evaluator agent for candidate scoring
- Environment Litigator agent for adversarial configuration review
- LINK-ID system and state management (adapted from SBUILD)
- Sprantic Core memory integration (optional, guarded)
- Branch guard and gate tracker hooks
- OK Point gate after system selection
- Done Point gate after verification
