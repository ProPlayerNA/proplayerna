# =============================================================================
# Core: Vault Namespace, KV Engine, and Base Policies
# =============================================================================

module "vault_namespace" {
  source = "../../modules/vault-namespace"

  project_name = var.project_name
  environment  = var.environment
}

# =============================================================================
# Auth Method: AWS
# =============================================================================

module "auth_aws" {
  count  = var.enable_auth_aws ? 1 : 0
  source = "../../modules/auth-aws"

  namespace    = module.vault_namespace.namespace_path
  project_name = var.project_name

  aws_access_key = var.aws_auth_access_key
  aws_secret_key = var.aws_auth_secret_key
  sts_endpoint   = var.aws_sts_endpoint
  sts_region     = var.aws_sts_region
  aws_roles      = var.aws_roles
}

# =============================================================================
# Auth Method: Kubernetes
# =============================================================================

module "auth_kubernetes" {
  count  = var.enable_auth_kubernetes ? 1 : 0
  source = "../../modules/auth-kubernetes"

  namespace    = module.vault_namespace.namespace_path
  project_name = var.project_name

  kubernetes_host    = var.kubernetes_host
  kubernetes_ca_cert = var.kubernetes_ca_cert
  kubernetes_roles   = var.kubernetes_roles
}

# =============================================================================
# Auth Method: GitHub
# =============================================================================

module "auth_github" {
  count  = var.enable_auth_github ? 1 : 0
  source = "../../modules/auth-github"

  namespace    = module.vault_namespace.namespace_path
  project_name = var.project_name

  github_organization = var.github_organization
  team_mappings       = var.github_team_mappings
  user_mappings       = var.github_user_mappings
}

# =============================================================================
# Auth Method: OIDC
# =============================================================================

module "auth_oidc" {
  count  = var.enable_auth_oidc ? 1 : 0
  source = "../../modules/auth-oidc"

  namespace    = module.vault_namespace.namespace_path
  project_name = var.project_name

  oidc_discovery_url = var.oidc_discovery_url
  oidc_client_id     = var.oidc_client_id
  oidc_client_secret = var.oidc_client_secret
  default_role       = var.oidc_default_role
  oidc_roles         = var.oidc_roles
}

# =============================================================================
# Secrets Sync
# =============================================================================

module "secrets_sync" {
  count  = var.enable_secrets_sync ? 1 : 0
  source = "../../modules/secrets-sync"

  namespace    = module.vault_namespace.namespace_path
  project_name = var.project_name

  aws_destinations         = var.sync_aws_destinations
  github_destinations      = var.sync_github_destinations
  aws_sync_associations    = var.sync_aws_associations
  github_sync_associations = var.sync_github_associations
}
