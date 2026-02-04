output "auth_backend_path" {
  description = "Path of the Kubernetes auth backend"
  value       = vault_auth_backend.kubernetes.path
}

output "auth_backend_accessor" {
  description = "Accessor of the Kubernetes auth backend"
  value       = vault_auth_backend.kubernetes.accessor
}

output "role_names" {
  description = "List of created role names"
  value       = keys(vault_kubernetes_auth_backend_role.roles)
}
