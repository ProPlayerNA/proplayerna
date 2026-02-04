variable "namespace" {
  description = "Vault namespace where the auth method will be mounted"
  type        = string
}

variable "project_name" {
  description = "Name of the project"
  type        = string
}

variable "oidc_discovery_url" {
  description = "OIDC discovery URL (e.g., https://accounts.google.com)"
  type        = string
}

variable "oidc_client_id" {
  description = "OIDC client ID"
  type        = string
}

variable "oidc_client_secret" {
  description = "OIDC client secret"
  type        = string
  sensitive   = true
}

variable "default_role" {
  description = "Default role to use when authenticating"
  type        = string
  default     = "default"
}

variable "default_lease_ttl" {
  description = "Default lease TTL for tokens"
  type        = string
  default     = "1h"
}

variable "max_lease_ttl" {
  description = "Maximum lease TTL for tokens"
  type        = string
  default     = "24h"
}

variable "oidc_roles" {
  description = "Map of OIDC auth roles to create"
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
