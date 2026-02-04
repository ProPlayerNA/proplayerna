resource "vault_auth_backend" "aws" {
  namespace = var.namespace
  type      = "aws"
  path      = "aws"

  description = "AWS auth method for ${var.project_name}"

  tune {
    default_lease_ttl = var.default_lease_ttl
    max_lease_ttl     = var.max_lease_ttl
  }
}

resource "vault_aws_auth_backend_client" "config" {
  namespace  = var.namespace
  backend    = vault_auth_backend.aws.path
  access_key = var.aws_access_key
  secret_key = var.aws_secret_key

  sts_endpoint = var.sts_endpoint != "" ? var.sts_endpoint : null
  sts_region   = var.sts_region != "" ? var.sts_region : null
}

resource "vault_aws_auth_backend_role" "roles" {
  for_each = var.aws_roles

  namespace              = var.namespace
  backend                = vault_auth_backend.aws.path
  role                   = each.key
  auth_type              = each.value.auth_type
  bound_account_ids      = each.value.bound_account_ids
  bound_iam_role_arns    = lookup(each.value, "bound_iam_role_arns", [])
  bound_vpc_ids          = lookup(each.value, "bound_vpc_ids", [])
  inferred_entity_type   = lookup(each.value, "inferred_entity_type", "")
  inferred_aws_region    = lookup(each.value, "inferred_aws_region", "")
  token_ttl              = lookup(each.value, "token_ttl", 3600)
  token_max_ttl          = lookup(each.value, "token_max_ttl", 7200)
  token_policies         = each.value.token_policies
}

resource "vault_policy" "aws_auth" {
  namespace = var.namespace
  name      = "aws-auth-policy"

  policy = <<-EOT
    # Allow tokens created via AWS auth to access KV secrets
    path "kv/data/{{identity.entity.aliases.${vault_auth_backend.aws.accessor}.metadata.role_id}}/*" {
      capabilities = ["read", "list"]
    }

    path "kv/metadata/{{identity.entity.aliases.${vault_auth_backend.aws.accessor}.metadata.role_id}}/*" {
      capabilities = ["read", "list"]
    }
  EOT
}
