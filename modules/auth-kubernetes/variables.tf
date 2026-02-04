variable "namespace" {
  description = "Vault namespace where the auth method will be mounted"
  type        = string
}

variable "project_name" {
  description = "Name of the project"
  type        = string
}

variable "kubernetes_host" {
  description = "Kubernetes API server URL"
  type        = string
}

variable "kubernetes_ca_cert" {
  description = "PEM-encoded CA certificate for the Kubernetes API server"
  type        = string
  sensitive   = true
}

variable "disable_iss_validation" {
  description = "Disable JWT issuer validation"
  type        = bool
  default     = false
}

variable "issuer" {
  description = "JWT issuer (used for validating bound tokens)"
  type        = string
  default     = ""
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

variable "kubernetes_roles" {
  description = "Map of Kubernetes auth roles to create"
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
