# sprantic-plugin-sclone

Open Source System Selection & Configuration — evaluate, compare, configure, and prepare open source systems for deployment.

SCLONE is the counterpart to SBUILD: where SBUILD builds homegrown software, SCLONE selects and configures open source systems. Both produce build manifests consumed by SRUN for deployment.

## Installation

### From the sprantic Marketplace

Add the sprantic Marketplace to your settings (`~/.claude/settings.json` or `.claude/settings.json`):

```json
{
  "extraKnownMarketplaces": {
    "sprantic-marketplace": {
      "source": {
        "source": "github",
        "repo": "sprantic/sprantic-marketplace"
      }
    }
  },
  "enabledPlugins": {
    "sclone@sprantic-plugins": true
  }
}
```

### Local development / direct use

```bash
git clone git@github.com:sprantic/sprantic-plugin-sclone.git sclone
claude --plugin-dir ./sclone
```

## Workflow

| Phase | Command | What happens | Gate |
|-------|---------|-------------|------|
| Discovery | `/sclone:requirements` | 5 critical questions, check existing systems | — |
| Selection | `/sclone:evaluate` | Score candidates, Gherkin tests, sandbox, comparison | **OK Point** |
| Configuration | `/sclone:configure` | Build config artifacts for chosen system | — |
| Verification | `/sclone:verify` | Run prepared tests, environment fit check | **Done Point** |
| Preparation | `/sclone:prepare` | Generate build manifest for SRUN | — |

## Commands

| Command | Purpose |
|---------|---------|
| `/sclone:init` | Initialize project for SCLONE workflow |
| `/sclone:requirements` | Gather requirements with 5 critical questions |
| `/sclone:evaluate` | Evaluate and compare OSS candidates |
| `/sclone:sandbox` | Set up sandbox installation for plausibility checks |
| `/sclone:configure` | Configure the selected system |
| `/sclone:verify` | Run tests and environment fit litigation |
| `/sclone:prepare` | Generate build manifest for SRUN handoff |
| `/sclone:status` | Show current workflow status |
