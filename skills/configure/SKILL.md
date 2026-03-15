---
name: configure
description: Build configuration artifacts for the selected open source system. Produces Docker Compose, env vars, and integration config.
---
# System Configuration

## Metadata
```yaml
position: Configuration > after OK Point
triggers:
  - After OK Point approved
  - Explicit /sclone:configure invocation
requires: OK Point gate passed
```

## Procedure

### Step 1: Load Context

1. Read requirements: `plans/{LINK-ID}_requirements.md`
2. Read evaluation: `plans/{LINK-ID}_evaluation.yaml`
3. Read acceptance tests: `plans/{LINK-ID}_acceptance.feature`
4. Get selected system:
   ```bash
   ${CLAUDE_PLUGIN_ROOT}/scripts/sclone-state.sh get . ".selected_system"
   ```
5. Read `docs/technology-selection-principles.md` for stack constraints

### Step 2: Research Configuration

For the selected system:
- Read official documentation for configuration options
- Identify required vs optional configuration
- Check for Keycloak OIDC integration guides (if user-facing)
- Check for Docker Compose examples
- Identify persistent storage needs

### Step 3: Build Configuration Artifacts

Create a configuration directory: `config/{LINK-ID}/`

#### 3a: Docker Compose Fragment
Create `config/{LINK-ID}/docker-compose.yaml`:
- Use official upstream Docker image
- Map required ports
- Define persistent volumes
- Set environment variables (with defaults where possible)
- Add health checks
- Configure restart policy

#### 3b: Environment Variables
Create `config/{LINK-ID}/env.example`:
- List all required and optional environment variables
- Mark secrets with `# SECRET` comment
- Provide sensible defaults
- Document each variable's purpose

#### 3c: Keycloak Integration (if user-facing)
Create `config/{LINK-ID}/keycloak.md`:
- Client configuration (client ID, redirect URIs)
- Role mappings
- Group mappings (if RBAC required)

#### 3d: Caddy Reverse Proxy (if externally accessible)
Create `config/{LINK-ID}/caddy-snippet.caddyfile`:
- Upstream definition
- TLS configuration
- Header forwarding

#### 3e: Integration Configuration
For each dependency identified in requirements:
- Document connection parameters
- Define required network access
- Note any shared resources (PostgreSQL databases, etc.)

### Step 4: Write Configuration Summary

Create `plans/{LINK-ID}_configuration.md`:

```markdown
# {LINK-ID} Configuration: {System Name}

## Selected System
- **Name:** {system}
- **Version:** {version}
- **Image:** {docker image}
- **License:** {SPDX}

## Configuration Files
- `config/{LINK-ID}/docker-compose.yaml` — Service definition
- `config/{LINK-ID}/env.example` — Environment variables
- `config/{LINK-ID}/keycloak.md` — SSO integration (if applicable)
- `config/{LINK-ID}/caddy-snippet.caddyfile` — Reverse proxy (if applicable)

## Dependencies
| Service | Purpose | Status |
|---------|---------|--------|
| {service} | {why needed} | deployed / planned / missing |

## Volumes
| Name | Path | Purpose | Backup Required |
|------|------|---------|----------------|
| {name} | {path} | {purpose} | yes/no |

## Ports
| Port | Protocol | Purpose | Exposed |
|------|----------|---------|---------|
| {port} | TCP/UDP | {purpose} | internal/external |
```

### Step 5: Update State

```bash
${CLAUDE_PLUGIN_ROOT}/scripts/sclone-state.sh set . ".gates.configuration.status" '"done"'
```

> "Configuration artifacts built. Run `/sclone:verify` to test and check environment fit."

## Verification
- [ ] Docker Compose fragment created and valid
- [ ] Environment variables documented with defaults
- [ ] Keycloak integration defined (if user-facing)
- [ ] Dependencies identified and status checked
- [ ] Configuration summary written

## Failure Modes
- **Hardcoded secrets:** Putting actual secrets in config files instead of env var references
- **Missing dependencies:** Not checking if required services exist
- **Port conflicts:** Using ports already in use by other services
- **Volume amnesia:** Not defining persistent storage for stateful services
