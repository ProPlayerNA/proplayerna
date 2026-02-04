# =============================================================================
# Core Variables
# =============================================================================

variable "project_name" {
  description = "Name of the project"
  type        = string
}

variable "environment" {
  description = "Environment name (nprod or prod)"
  type        = string
}

# =============================================================================
# Feature Flags - Toggle auth methods per project
# =============================================================================

variable "enable_auth_aws" {
  description = "Enable AWS auth method"
  type        = bool
  default     = false
}

variable "enable_auth_kubernetes" {
  description = "Enable Kubernetes auth method"
  type        = bool
  default     = false
}

variable "enable_auth_github" {
  description = "Enable GitHub auth method"
  type        = bool
  default     = false
}

variable "enable_auth_oidc" {
  description = "Enable OIDC auth method"
  type        = bool
  default     = false
}

variable "enable_secrets_sync" {
  description = "Enable Vault secrets sync"
  type        = bool
  default     = false
}

# =============================================================================
# AWS Auth Variables
# =============================================================================

variable "aws_auth_access_key" {
  description = "AWS access key for Vault AWS auth"
  type        = string
  default     = ""
  sensitive   = true
}

variable "aws_auth_secret_key" {
  description = "AWS secret key for Vault AWS auth"
  type        = string
  default     = ""
  sensitive   = true
}

variable "aws_sts_endpoint" {
  description = "Custom AWS STS endpoint"
  type        = string
  default     = ""
}

variable "aws_sts_region" {
  description = "AWS region for STS"
  type        = string
  default     = ""
}

variable "aws_roles" {
  description = "AWS auth roles configuration"
  type = map(object({
    auth_type            = string
    bound_account_ids    = list(string)
    bound_iam_role_arns  = optional(list(string), [])
    bound_vpc_ids        = optional(list(string), [])
    inferred_entity_type = optional(string, "")
    inferred_aws_region  = optional(string, "")
    token_ttl            = optional(number, 3600)
    token_max_ttl        = optional(number, 7200)
    token_policies       = list(string)
  }))
  default = {}
}

# =============================================================================
# Kubernetes Auth Variables
# =============================================================================

variable "kubernetes_host" {
  description = "Kubernetes API server URL"
  type        = string
  default     = ""
}

variable "kubernetes_ca_cert" {
  description = "PEM-encoded CA cert for the Kubernetes API"
  type        = string
  default     = ""
  sensitive   = true
}

variable "kubernetes_roles" {
  description = "Kubernetes auth roles configuration"
  type = map(object({
    bound_service_account_names      = list(string)
    bound_service_account_namespaces = list(string)
    token_ttl                        = optional(number, 3600)
    token_max_ttl                    = optional(number, 7200)
    token_policies                   = list(string)
    audience                         = optional(string, null)
  }))
  default = {}
}

# =============================================================================
# GitHub Auth Variables
# =============================================================================

variable "github_organization" {
  description = "GitHub organization name"
  type        = string
  default     = ""
}

variable "github_team_mappings" {
  description = "Map of GitHub team slugs to Vault policies"
  type = map(object({
    policies = list(string)
  }))
  default = {}
}

variable "github_user_mappings" {
  description = "Map of GitHub usernames to Vault policies"
  type = map(object({
    policies = list(string)
  }))
  default = {}
}

# =============================================================================
# OIDC Auth Variables
# =============================================================================

variable "oidc_discovery_url" {
  description = "OIDC provider discovery URL"
  type        = string
  default     = ""
}

variable "oidc_client_id" {
  description = "OIDC client ID"
  type        = string
  default     = ""
}

variable "oidc_client_secret" {
  description = "OIDC client secret"
  type        = string
  default     = ""
  sensitive   = true
}

variable "oidc_default_role" {
  description = "Default OIDC role"
  type        = string
  default     = "default"
}

variable "oidc_roles" {
  description = "OIDC auth roles configuration"
  type = map(object({
    user_claim            = string
    groups_claim          = optional(string, "")
    allowed_redirect_uris = list(string)
    oidc_scopes           = optional(list(string), ["openid", "profile", "email"])
    token_ttl             = optional(number, 3600)
    token_max_ttl         = optional(number, 7200)
    token_policies        = list(string)
    bound_claims          = optional(map(string), null)
    claim_mappings        = optional(map(string), {
      preferred_username = "username"
      email              = "email"
    })
  }))
  default = {}
}

# =============================================================================
# Secrets Sync Variables
# =============================================================================

variable "sync_aws_destinations" {
  description = "AWS Secrets Manager sync destinations"
  type = map(object({
    access_key_id        = string
    secret_access_key    = string
    region               = string
    secret_name_template = optional(string, "vault/{{ .MountAccessor }}/{{ .SecretPath }}")
  }))
  default   = {}
  sensitive = true
}

variable "sync_github_destinations" {
  description = "GitHub sync destinations"
  type = map(object({
    access_token     = string
    repository_name  = string
    repository_owner = string
  }))
  default   = {}
  sensitive = true
}

variable "sync_aws_associations" {
  description = "Secrets to sync to AWS Secrets Manager"
  type = map(object({
    destination_name = string
    mount            = string
    secret_name      = string
  }))
  default = {}
}

variable "sync_github_associations" {
  description = "Secrets to sync to GitHub"
  type = map(object({
    destination_name = string
    mount            = string
    secret_name      = string
  }))
  default = {}
}
