resource "vault_jwt_auth_backend" "oidc" {
  namespace = var.namespace
  type      = "oidc"
  path      = "oidc"

  description        = "OIDC auth method for ${var.project_name}"
  oidc_discovery_url = var.oidc_discovery_url
  oidc_client_id     = var.oidc_client_id
  oidc_client_secret = var.oidc_client_secret
  default_role       = var.default_role

  tune {
    default_lease_ttl = var.default_lease_ttl
    max_lease_ttl     = var.max_lease_ttl
  }
}

resource "vault_jwt_auth_backend_role" "roles" {
  for_each = var.oidc_roles

  namespace      = var.namespace
  backend        = vault_jwt_auth_backend.oidc.path
  role_name      = each.key
  role_type      = "oidc"
  token_policies = each.value.token_policies
  token_ttl      = lookup(each.value, "token_ttl", 3600)
  token_max_ttl  = lookup(each.value, "token_max_ttl", 7200)

  user_claim            = each.value.user_claim
  groups_claim          = lookup(each.value, "groups_claim", "")
  allowed_redirect_uris = each.value.allowed_redirect_uris
  oidc_scopes           = lookup(each.value, "oidc_scopes", ["openid", "profile", "email"])

  bound_claims = lookup(each.value, "bound_claims", null)

  claim_mappings = lookup(each.value, "claim_mappings", {
    preferred_username = "username"
    email              = "email"
  })
}

resource "vault_policy" "oidc_auth" {
  namespace = var.namespace
  name      = "oidc-auth-policy"

  policy = <<-EOT
    # Base policy for OIDC-authenticated users
    path "kv/data/shared/*" {
      capabilities = ["read", "list"]
    }

    path "kv/metadata/*" {
      capabilities = ["read", "list"]
    }

    # Allow users to manage their own tokens
    path "auth/token/renew-self" {
      capabilities = ["update"]
    }

    path "auth/token/revoke-self" {
      capabilities = ["update"]
    }

    path "auth/token/lookup-self" {
      capabilities = ["read"]
    }
  EOT
}
