resource "vault_auth_backend" "kubernetes" {
  namespace = var.namespace
  type      = "kubernetes"
  path      = "kubernetes"

  description = "Kubernetes auth method for ${var.project_name}"

  tune {
    default_lease_ttl = var.default_lease_ttl
    max_lease_ttl     = var.max_lease_ttl
  }
}

resource "vault_kubernetes_auth_backend_config" "config" {
  namespace              = var.namespace
  backend                = vault_auth_backend.kubernetes.path
  kubernetes_host        = var.kubernetes_host
  kubernetes_ca_cert     = var.kubernetes_ca_cert
  disable_iss_validation = var.disable_iss_validation
  issuer                 = var.issuer
}

resource "vault_kubernetes_auth_backend_role" "roles" {
  for_each = var.kubernetes_roles

  namespace                        = var.namespace
  backend                          = vault_auth_backend.kubernetes.path
  role_name                        = each.key
  bound_service_account_names      = each.value.bound_service_account_names
  bound_service_account_namespaces = each.value.bound_service_account_namespaces
  token_ttl                        = lookup(each.value, "token_ttl", 3600)
  token_max_ttl                    = lookup(each.value, "token_max_ttl", 7200)
  token_policies                   = each.value.token_policies
  audience                         = lookup(each.value, "audience", null)
}

resource "vault_policy" "kubernetes_auth" {
  namespace = var.namespace
  name      = "kubernetes-auth-policy"

  policy = <<-EOT
    # Allow Kubernetes-authenticated tokens to read KV secrets
    path "kv/data/{{identity.entity.aliases.${vault_auth_backend.kubernetes.accessor}.metadata.service_account_namespace}}/*" {
      capabilities = ["read", "list"]
    }

    path "kv/metadata/{{identity.entity.aliases.${vault_auth_backend.kubernetes.accessor}.metadata.service_account_namespace}}/*" {
      capabilities = ["read", "list"]
    }
  EOT
}
