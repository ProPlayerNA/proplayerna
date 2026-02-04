output "namespace_path" {
  description = "Path of the project namespace"
  value       = module.vault_namespace.namespace_path
}

output "kv_mount_path" {
  description = "Path of the KV v2 secrets engine"
  value       = module.vault_namespace.kv_mount_path
}

output "policy_names" {
  description = "Map of base policy names"
  value       = module.vault_namespace.policy_names
}

output "enabled_auth_methods" {
  description = "List of enabled auth methods"
  value = compact([
    var.enable_auth_aws ? "aws" : "",
    var.enable_auth_kubernetes ? "kubernetes" : "",
    var.enable_auth_github ? "github" : "",
    var.enable_auth_oidc ? "oidc" : "",
  ])
}

output "secrets_sync_enabled" {
  description = "Whether secrets sync is enabled"
  value       = var.enable_secrets_sync
}
