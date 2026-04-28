resource "github_organization_settings" "org" {
  billing_email                                                    = var.org_email
  company                                                          = var.github_org
  description                                                      = var.org_description
  location                                                         = var.org_location
  default_repository_permission                                    = var.org_default_repository_permission
  members_can_create_repositories                                  = var.org_members_can_create_repositories
  members_can_create_public_repositories                           = var.org_members_can_create_public_repositories
  members_can_create_private_repositories                          = false
  members_can_create_internal_repositories                         = false
  members_can_fork_private_repositories                            = false
  web_commit_signoff_required                                      = false
  advanced_security_enabled_for_new_repositories                   = false
  dependabot_alerts_enabled_for_new_repositories                   = true
  dependabot_security_updates_enabled_for_new_repositories         = true
  dependency_graph_enabled_for_new_repositories                    = true
  secret_scanning_enabled_for_new_repositories                     = false
  secret_scanning_push_protection_enabled_for_new_repositories     = false
}

import {
  to = github_organization_settings.org
  id = var.github_org
}
