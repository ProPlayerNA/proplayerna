# =============================================================================
# Vault Connection
# =============================================================================

variable "vault_address" {
  type        = string
  description = "URL of the Vault server"
}

variable "vault_token" {
  type        = string
  sensitive   = true
  description = "Token to authenticate with Vault"
}

# =============================================================================
# Project Identity
# =============================================================================

variable "project_name" {
  type        = string
  description = "Name of the project"
}

variable "environment" {
  type        = string
  description = "Environment name (nprod or prod)"
}

# =============================================================================
# Feature Flags
# =============================================================================

variable "enable_auth_aws" {
  type    = bool
  default = false
}

variable "enable_auth_kubernetes" {
  type    = bool
  default = false
}

variable "enable_auth_github" {
  type    = bool
  default = false
}

variable "enable_auth_oidc" {
  type    = bool
  default = false
}

variable "enable_secrets_sync" {
  type    = bool
  default = false
}

# =============================================================================
# AWS Auth Configuration
# =============================================================================

variable "aws_auth_access_key" {
  type      = string
  default   = ""
  sensitive = true
}

variable "aws_auth_secret_key" {
  type      = string
  default   = ""
  sensitive = true
}

variable "aws_sts_endpoint" {
  type    = string
  default = ""
}

variable "aws_sts_region" {
  type    = string
  default = ""
}

variable "aws_roles" {
  type    = map(object({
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
# Kubernetes Auth Configuration
# =============================================================================

variable "kubernetes_host" {
  type    = string
  default = ""
}

variable "kubernetes_ca_cert" {
  type      = string
  default   = ""
  sensitive = true
}

variable "kubernetes_roles" {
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
# GitHub Auth Configuration
# =============================================================================

variable "github_organization" {
  type    = string
  default = ""
}

variable "github_team_mappings" {
  type = map(object({
    policies = list(string)
  }))
  default = {}
}

variable "github_user_mappings" {
  type = map(object({
    policies = list(string)
  }))
  default = {}
}

# =============================================================================
# OIDC Auth Configuration
# =============================================================================

variable "oidc_discovery_url" {
  type    = string
  default = ""
}

variable "oidc_client_id" {
  type    = string
  default = ""
}

variable "oidc_client_secret" {
  type      = string
  default   = ""
  sensitive = true
}

variable "oidc_default_role" {
  type    = string
  default = "default"
}

variable "oidc_roles" {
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
# Secrets Sync Configuration
# =============================================================================

variable "sync_aws_destinations" {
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
  type = map(object({
    access_token     = string
    repository_name  = string
    repository_owner = string
  }))
  default   = {}
  sensitive = true
}

variable "sync_aws_associations" {
  type = map(object({
    destination_name = string
    mount            = string
    secret_name      = string
  }))
  default = {}
}

variable "sync_github_associations" {
  type = map(object({
    destination_name = string
    mount            = string
    secret_name      = string
  }))
  default = {}
}
