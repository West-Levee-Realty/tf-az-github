#!/usr/bin/env bash
set -euo pipefail

CONFIG_PATH="${CONFIG_PATH:?CONFIG_PATH must be set}"
CONFIG_FILE="${CONFIG_PATH}/config.json"
OUT="${CONFIG_PATH}/terraform/terraform.auto.tfvars.json"

if [ ! -f "$CONFIG_FILE" ]; then
  echo "Error: $CONFIG_FILE not found" >&2
  exit 1
fi

echo "Generating tfvars for ${CONFIG_PATH}..."

jq '{
  github_org:                                  .org.slug,
  github_app_id:                               .github_app.id,
  github_app_installation_id:                  .github_app.installation_id,
  org_description:                             .org.description,
  org_email:                                   .org.email,
  org_location:                                .org.location,
  org_default_repository_permission:           .org.default_repository_permission,
  org_members_can_create_repositories:         .org.members_can_create_repositories,
  org_members_can_create_public_repositories:  .org.members_can_create_public_repositories
}' "$CONFIG_FILE" > "$OUT"

echo "  -> $OUT"
