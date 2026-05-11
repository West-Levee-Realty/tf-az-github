variable "github_org" {
  description = "GitHub organization slug"
  type        = string
}

variable "github_app_id" {
  description = "GitHub App ID for org management"
  type        = string
}

variable "github_app_installation_id" {
  description = "GitHub App installation ID on the West-Levee-Realty org"
  type        = string
}

variable "github_app_pem_file" {
  description = "GitHub App private key (PEM format)"
  type        = string
  sensitive   = true
}

variable "org_description" {
  description = "Organization description"
  type        = string
  default     = ""
}

variable "org_email" {
  description = "Organization billing email"
  type        = string
  default     = ""
}

variable "org_location" {
  description = "Organization location"
  type        = string
  default     = ""
}

variable "org_default_repository_permission" {
  description = "Default repository permission for org members (none, read, write, admin)"
  type        = string
  default     = "none"
}

variable "org_members_can_create_repositories" {
  description = "Whether members can create repositories"
  type        = bool
  default     = false
}

variable "org_members_can_create_public_repositories" {
  description = "Whether members can create public repositories"
  type        = bool
  default     = false
}
