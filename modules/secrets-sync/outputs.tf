output "aws_destination_names" {
  description = "List of AWS Secrets Manager sync destination names"
  value       = keys(vault_secrets_sync_aws_destination.aws)
}

output "github_destination_names" {
  description = "List of GitHub sync destination names"
  value       = keys(vault_secrets_sync_gh_destination.github)
}
