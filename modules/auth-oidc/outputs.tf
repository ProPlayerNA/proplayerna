output "auth_backend_path" {
  description = "Path of the OIDC auth backend"
  value       = vault_jwt_auth_backend.oidc.path
}

output "auth_backend_accessor" {
  description = "Accessor of the OIDC auth backend"
  value       = vault_jwt_auth_backend.oidc.accessor
}

output "role_names" {
  description = "List of created role names"
  value       = keys(vault_jwt_auth_backend_role.roles)
}
