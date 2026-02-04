output "namespace_path" {
  type        = string
  description = "Path of the project namespace in Vault"
  value       = component.vault_project.namespace_path
}

output "kv_mount_path" {
  type        = string
  description = "Path of the KV v2 secrets engine"
  value       = component.vault_project.kv_mount_path
}

output "enabled_auth_methods" {
  type        = list(string)
  description = "List of enabled auth methods for this deployment"
  value       = component.vault_project.enabled_auth_methods
}
