variable "namespace" {
  description = "Vault namespace where the auth method will be mounted"
  type        = string
}

variable "project_name" {
  description = "Name of the project"
  type        = string
}

variable "github_organization" {
  description = "GitHub organization name"
  type        = string
}

variable "token_ttl" {
  description = "TTL for tokens issued via GitHub auth"
  type        = number
  default     = 1800
}

variable "token_max_ttl" {
  description = "Max TTL for tokens issued via GitHub auth"
  type        = number
  default     = 7200
}

variable "team_mappings" {
  description = "Map of GitHub team slugs to Vault policies"
  type = map(object({
    policies = list(string)
  }))
  default = {}
}

variable "user_mappings" {
  description = "Map of GitHub usernames to Vault policies"
  type = map(object({
    policies = list(string)
  }))
  default = {}
}
