output "auth_backend_path" {
  description = "Path of the AWS auth backend"
  value       = vault_auth_backend.aws.path
}

output "auth_backend_accessor" {
  description = "Accessor of the AWS auth backend"
  value       = vault_auth_backend.aws.accessor
}

output "role_names" {
  description = "List of created role names"
  value       = keys(vault_aws_auth_backend_role.roles)
}
