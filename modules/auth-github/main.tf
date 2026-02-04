resource "vault_github_auth_backend" "github" {
  namespace    = var.namespace
  path         = "github"
  organization = var.github_organization

  description = "GitHub auth method for ${var.project_name}"

  token_ttl     = var.token_ttl
  token_max_ttl = var.token_max_ttl
}

resource "vault_github_team" "teams" {
  for_each = var.team_mappings

  namespace = var.namespace
  backend   = vault_github_auth_backend.github.id
  team      = each.key
  policies  = each.value.policies
}

resource "vault_github_user" "users" {
  for_each = var.user_mappings

  namespace = var.namespace
  backend   = vault_github_auth_backend.github.id
  user      = each.key
  policies  = each.value.policies
}

resource "vault_policy" "github_auth" {
  namespace = var.namespace
  name      = "github-auth-policy"

  policy = <<-EOT
    # Base policy for GitHub-authenticated users
    path "kv/data/shared/*" {
      capabilities = ["read", "list"]
    }

    path "kv/metadata/shared/*" {
      capabilities = ["read", "list"]
    }

    # Allow users to manage their own tokens
    path "auth/token/renew-self" {
      capabilities = ["update"]
    }

    path "auth/token/revoke-self" {
      capabilities = ["update"]
    }
  EOT
}
