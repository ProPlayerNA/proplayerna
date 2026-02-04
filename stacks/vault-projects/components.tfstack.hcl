component "vault_project" {
  source = "../../components/vault-project-config"

  inputs = {
    # Core
    project_name = var.project_name
    environment  = var.environment

    # Feature flags
    enable_auth_aws        = var.enable_auth_aws
    enable_auth_kubernetes = var.enable_auth_kubernetes
    enable_auth_github     = var.enable_auth_github
    enable_auth_oidc       = var.enable_auth_oidc
    enable_secrets_sync    = var.enable_secrets_sync

    # AWS auth
    aws_auth_access_key = var.aws_auth_access_key
    aws_auth_secret_key = var.aws_auth_secret_key
    aws_sts_endpoint    = var.aws_sts_endpoint
    aws_sts_region      = var.aws_sts_region
    aws_roles           = var.aws_roles

    # Kubernetes auth
    kubernetes_host    = var.kubernetes_host
    kubernetes_ca_cert = var.kubernetes_ca_cert
    kubernetes_roles   = var.kubernetes_roles

    # GitHub auth
    github_organization  = var.github_organization
    github_team_mappings = var.github_team_mappings
    github_user_mappings = var.github_user_mappings

    # OIDC auth
    oidc_discovery_url = var.oidc_discovery_url
    oidc_client_id     = var.oidc_client_id
    oidc_client_secret = var.oidc_client_secret
    oidc_default_role  = var.oidc_default_role
    oidc_roles         = var.oidc_roles

    # Secrets sync
    sync_aws_destinations    = var.sync_aws_destinations
    sync_github_destinations = var.sync_github_destinations
    sync_aws_associations    = var.sync_aws_associations
    sync_github_associations = var.sync_github_associations
  }

  providers = {
    vault = provider.vault.this
  }
}
