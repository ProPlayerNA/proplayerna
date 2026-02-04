output "namespace_path" {
  description = "Full path of the created namespace"
  value       = vault_namespace.project.path_fq
}

output "namespace_id" {
  description = "ID of the created namespace"
  value       = vault_namespace.project.id
}

output "kv_mount_path" {
  description = "Path of the KV v2 secrets engine"
  value       = vault_mount.kv.path
}

output "policy_names" {
  description = "Map of created policy names"
  value = {
    admin    = vault_policy.admin.name
    readonly = vault_policy.readonly.name
    writer   = vault_policy.writer.name
  }
}
