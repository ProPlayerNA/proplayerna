variable "namespace" {
  description = "Vault namespace where secrets sync will be configured"
  type        = string
}

variable "project_name" {
  description = "Name of the project"
  type        = string
}

variable "aws_destinations" {
  description = "Map of AWS Secrets Manager sync destinations"
  type = map(object({
    access_key_id        = string
    secret_access_key    = string
    region               = string
    secret_name_template = optional(string, "vault/{{ .MountAccessor }}/{{ .SecretPath }}")
  }))
  default   = {}
  sensitive = true
}

variable "github_destinations" {
  description = "Map of GitHub sync destinations"
  type = map(object({
    access_token     = string
    repository_name  = string
    repository_owner = string
  }))
  default   = {}
  sensitive = true
}

variable "aws_sync_associations" {
  description = "Map of secrets to sync to AWS Secrets Manager"
  type = map(object({
    destination_name = string
    mount            = string
    secret_name      = string
  }))
  default = {}
}

variable "github_sync_associations" {
  description = "Map of secrets to sync to GitHub"
  type = map(object({
    destination_name = string
    mount            = string
    secret_name      = string
  }))
  default = {}
}
