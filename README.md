# tf-az-github — West Levee Realty

Manages [West-Levee-Realty](https://github.com/West-Levee-Realty) org-level GitHub configuration as code using the [`integrations/github`](https://registry.terraform.io/providers/integrations/github/latest) Terraform provider.

State is stored locally on the self-hosted runner (`gpu01`). Auth via 1Password Connect API (no hardcoded credentials).

## What's managed

| Resource | Description |
|---|---|
| `github_organization_settings` | Org-level settings: permissions, security features, member policies |

## Usage

```bash
# Generate tfvars from config.json
make generate-tfvars

# Plan
make plan

# Apply (run in CI via workflow_dispatch)
make apply
```

## Workflows

| Workflow | Trigger | Description |
|---|---|---|
| `plan.yml` | PR to main, workflow_dispatch | `terraform plan` |
| `apply.yml` | workflow_dispatch only | `terraform apply` |

## Auth

GitHub token is fetched at runtime from 1Password Connect (`http://10.10.0.106:8080`, WLVGRP vault) and injected as `TF_VAR_github_token`. It is never stored in code or config files.
