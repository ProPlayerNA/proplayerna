variable "namespace" {
  description = "Vault namespace where the auth method will be mounted"
  type        = string
}

variable "project_name" {
  description = "Name of the project"
  type        = string
}

variable "aws_access_key" {
  description = "AWS access key for Vault to validate AWS credentials"
  type        = string
  sensitive   = true
  default     = ""
}

variable "aws_secret_key" {
  description = "AWS secret key for Vault to validate AWS credentials"
  type        = string
  sensitive   = true
  default     = ""
}

variable "sts_endpoint" {
  description = "Custom STS endpoint URL"
  type        = string
  default     = ""
}

variable "sts_region" {
  description = "AWS region for STS calls"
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

variable "aws_roles" {
  description = "Map of AWS auth roles to create"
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
