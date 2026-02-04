output "auth_backend_path" {
  description = "Path of the GitHub auth backend"
  value       = vault_github_auth_backend.github.path
}

output "auth_backend_accessor" {
  description = "Accessor of the GitHub auth backend"
  value       = vault_github_auth_backend.github.accessor
}

output "team_names" {
  description = "List of configured GitHub teams"
  value       = keys(vault_github_team.teams)
}
