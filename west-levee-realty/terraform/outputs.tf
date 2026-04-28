output "org_id" {
  description = "GitHub organization node ID"
  value       = github_organization_settings.org.id
}

output "org_name" {
  description = "GitHub organization name"
  value       = var.github_org
}
