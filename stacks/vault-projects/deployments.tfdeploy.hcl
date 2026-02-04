# =============================================================================
# Deployment Identities (for TFC workload identity - optional)
# =============================================================================

# If using Vault's TFC workload identity integration instead of static tokens,
# uncomment the identity_token block below and reference it in the provider.
#
# identity_token "vault" {
#   audience = ["vault.workload.identity"]
# }

# =============================================================================
# Project 1 - Microservices project
# Auth methods: AWS + Kubernetes
# =============================================================================

deployment "project1-nprod" {
  inputs = {
    vault_address = "https://vault-nprod.example.com"
    vault_token   = "<set-via-tfc-variable-set>"

    project_name = "project1"
    environment  = "nprod"

    # Feature flags
    enable_auth_aws        = true
    enable_auth_kubernetes = true
    enable_auth_github     = false
    enable_auth_oidc       = false
    enable_secrets_sync    = false

    # AWS auth config
    aws_auth_access_key = "<set-via-tfc-variable-set>"
    aws_auth_secret_key = "<set-via-tfc-variable-set>"
    aws_sts_region      = "us-east-1"

    aws_roles = {
      "app-role" = {
        auth_type         = "iam"
        bound_account_ids = ["111111111111"]
        bound_iam_role_arns = [
          "arn:aws:iam::111111111111:role/project1-nprod-app"
        ]
        token_policies = ["readonly"]
      }
      "deploy-role" = {
        auth_type         = "iam"
        bound_account_ids = ["111111111111"]
        bound_iam_role_arns = [
          "arn:aws:iam::111111111111:role/project1-nprod-deploy"
        ]
        token_policies = ["writer"]
      }
    }

    # Kubernetes auth config
    kubernetes_host    = "https://k8s-nprod.example.com:6443"
    kubernetes_ca_cert = "<set-via-tfc-variable-set>"

    kubernetes_roles = {
      "app" = {
        bound_service_account_names      = ["project1-app"]
        bound_service_account_namespaces = ["project1"]
        token_policies                   = ["readonly"]
      }
      "worker" = {
        bound_service_account_names      = ["project1-worker"]
        bound_service_account_namespaces = ["project1"]
        token_policies                   = ["writer"]
      }
    }
  }
}

deployment "project1-prod" {
  inputs = {
    vault_address = "https://vault-prod.example.com"
    vault_token   = "<set-via-tfc-variable-set>"

    project_name = "project1"
    environment  = "prod"

    # Feature flags
    enable_auth_aws        = true
    enable_auth_kubernetes = true
    enable_auth_github     = false
    enable_auth_oidc       = false
    enable_secrets_sync    = false

    # AWS auth config
    aws_auth_access_key = "<set-via-tfc-variable-set>"
    aws_auth_secret_key = "<set-via-tfc-variable-set>"
    aws_sts_region      = "us-east-1"

    aws_roles = {
      "app-role" = {
        auth_type         = "iam"
        bound_account_ids = ["222222222222"]
        bound_iam_role_arns = [
          "arn:aws:iam::222222222222:role/project1-prod-app"
        ]
        token_policies = ["readonly"]
      }
      "deploy-role" = {
        auth_type         = "iam"
        bound_account_ids = ["222222222222"]
        bound_iam_role_arns = [
          "arn:aws:iam::222222222222:role/project1-prod-deploy"
        ]
        token_policies = ["writer"]
      }
    }

    # Kubernetes auth config
    kubernetes_host    = "https://k8s-prod.example.com:6443"
    kubernetes_ca_cert = "<set-via-tfc-variable-set>"

    kubernetes_roles = {
      "app" = {
        bound_service_account_names      = ["project1-app"]
        bound_service_account_namespaces = ["project1"]
        token_policies                   = ["readonly"]
      }
      "worker" = {
        bound_service_account_names      = ["project1-worker"]
        bound_service_account_namespaces = ["project1"]
        token_policies                   = ["readonly"]
      }
    }
  }
}

# =============================================================================
# Project 2 - CI/CD focused project
# Auth methods: GitHub + OIDC + Secrets Sync
# =============================================================================

deployment "project2-nprod" {
  inputs = {
    vault_address = "https://vault-nprod.example.com"
    vault_token   = "<set-via-tfc-variable-set>"

    project_name = "project2"
    environment  = "nprod"

    # Feature flags
    enable_auth_aws        = false
    enable_auth_kubernetes = false
    enable_auth_github     = true
    enable_auth_oidc       = true
    enable_secrets_sync    = true

    # GitHub auth config
    github_organization = "my-org"

    github_team_mappings = {
      "project2-devs" = {
        policies = ["writer"]
      }
      "project2-ops" = {
        policies = ["admin"]
      }
      "security" = {
        policies = ["readonly"]
      }
    }

    # OIDC auth config
    oidc_discovery_url = "https://accounts.google.com"
    oidc_client_id     = "<set-via-tfc-variable-set>"
    oidc_client_secret = "<set-via-tfc-variable-set>"

    oidc_roles = {
      "developer" = {
        user_claim = "email"
        allowed_redirect_uris = [
          "https://vault-nprod.example.com/ui/vault/auth/oidc/oidc/callback",
          "http://localhost:8250/oidc/callback"
        ]
        token_policies = ["writer"]
        bound_claims = {
          "hd" = "example.com"
        }
      }
    }

    # Secrets sync - sync to GitHub Actions secrets
    sync_github_destinations = {
      "project2-repo" = {
        access_token     = "<set-via-tfc-variable-set>"
        repository_name  = "project2-app"
        repository_owner = "my-org"
      }
    }

    sync_github_associations = {
      "api-keys" = {
        destination_name = "project2-repo"
        mount            = "kv"
        secret_name      = "ci/api-keys"
      }
    }
  }
}

deployment "project2-prod" {
  inputs = {
    vault_address = "https://vault-prod.example.com"
    vault_token   = "<set-via-tfc-variable-set>"

    project_name = "project2"
    environment  = "prod"

    # Feature flags
    enable_auth_aws        = false
    enable_auth_kubernetes = false
    enable_auth_github     = true
    enable_auth_oidc       = true
    enable_secrets_sync    = true

    # GitHub auth config
    github_organization = "my-org"

    github_team_mappings = {
      "project2-ops" = {
        policies = ["admin"]
      }
      "security" = {
        policies = ["readonly"]
      }
    }

    # OIDC auth config
    oidc_discovery_url = "https://accounts.google.com"
    oidc_client_id     = "<set-via-tfc-variable-set>"
    oidc_client_secret = "<set-via-tfc-variable-set>"

    oidc_roles = {
      "operator" = {
        user_claim = "email"
        allowed_redirect_uris = [
          "https://vault-prod.example.com/ui/vault/auth/oidc/oidc/callback"
        ]
        token_policies = ["readonly"]
        bound_claims = {
          "hd" = "example.com"
        }
      }
    }

    # Secrets sync - sync to GitHub Actions secrets
    sync_github_destinations = {
      "project2-repo-prod" = {
        access_token     = "<set-via-tfc-variable-set>"
        repository_name  = "project2-app"
        repository_owner = "my-org"
      }
    }

    sync_github_associations = {
      "api-keys" = {
        destination_name = "project2-repo-prod"
        mount            = "kv"
        secret_name      = "ci/api-keys"
      }
    }
  }
}

# =============================================================================
# Project 3 - Full-featured project
# Auth methods: AWS + Kubernetes + OIDC + Secrets Sync
# =============================================================================

deployment "project3-nprod" {
  inputs = {
    vault_address = "https://vault-nprod.example.com"
    vault_token   = "<set-via-tfc-variable-set>"

    project_name = "project3"
    environment  = "nprod"

    # Feature flags - most features enabled
    enable_auth_aws        = true
    enable_auth_kubernetes = true
    enable_auth_github     = false
    enable_auth_oidc       = true
    enable_secrets_sync    = true

    # AWS auth config
    aws_auth_access_key = "<set-via-tfc-variable-set>"
    aws_auth_secret_key = "<set-via-tfc-variable-set>"
    aws_sts_region      = "eu-west-1"

    aws_roles = {
      "lambda-role" = {
        auth_type         = "iam"
        bound_account_ids = ["333333333333"]
        bound_iam_role_arns = [
          "arn:aws:iam::333333333333:role/project3-nprod-lambda"
        ]
        token_policies = ["readonly"]
      }
      "ecs-role" = {
        auth_type         = "iam"
        bound_account_ids = ["333333333333"]
        bound_iam_role_arns = [
          "arn:aws:iam::333333333333:role/project3-nprod-ecs"
        ]
        token_policies = ["writer"]
      }
    }

    # Kubernetes auth config
    kubernetes_host    = "https://k8s-nprod.example.com:6443"
    kubernetes_ca_cert = "<set-via-tfc-variable-set>"

    kubernetes_roles = {
      "api-gateway" = {
        bound_service_account_names      = ["project3-gateway"]
        bound_service_account_namespaces = ["project3", "ingress"]
        token_policies                   = ["readonly"]
      }
    }

    # OIDC auth config
    oidc_discovery_url = "https://login.microsoftonline.com/tenant-id/v2.0"
    oidc_client_id     = "<set-via-tfc-variable-set>"
    oidc_client_secret = "<set-via-tfc-variable-set>"

    oidc_roles = {
      "developer" = {
        user_claim = "email"
        allowed_redirect_uris = [
          "https://vault-nprod.example.com/ui/vault/auth/oidc/oidc/callback",
          "http://localhost:8250/oidc/callback"
        ]
        token_policies = ["writer"]
      }
      "viewer" = {
        user_claim = "email"
        allowed_redirect_uris = [
          "https://vault-nprod.example.com/ui/vault/auth/oidc/oidc/callback"
        ]
        token_policies = ["readonly"]
      }
    }

    # Secrets sync to AWS Secrets Manager
    sync_aws_destinations = {
      "project3-aws-nprod" = {
        access_key_id     = "<set-via-tfc-variable-set>"
        secret_access_key = "<set-via-tfc-variable-set>"
        region            = "eu-west-1"
      }
    }

    sync_aws_associations = {
      "db-credentials" = {
        destination_name = "project3-aws-nprod"
        mount            = "kv"
        secret_name      = "database/credentials"
      }
    }
  }
}

deployment "project3-prod" {
  inputs = {
    vault_address = "https://vault-prod.example.com"
    vault_token   = "<set-via-tfc-variable-set>"

    project_name = "project3"
    environment  = "prod"

    # Feature flags - most features enabled
    enable_auth_aws        = true
    enable_auth_kubernetes = true
    enable_auth_github     = false
    enable_auth_oidc       = true
    enable_secrets_sync    = true

    # AWS auth config
    aws_auth_access_key = "<set-via-tfc-variable-set>"
    aws_auth_secret_key = "<set-via-tfc-variable-set>"
    aws_sts_region      = "eu-west-1"

    aws_roles = {
      "lambda-role" = {
        auth_type         = "iam"
        bound_account_ids = ["444444444444"]
        bound_iam_role_arns = [
          "arn:aws:iam::444444444444:role/project3-prod-lambda"
        ]
        token_policies = ["readonly"]
      }
      "ecs-role" = {
        auth_type         = "iam"
        bound_account_ids = ["444444444444"]
        bound_iam_role_arns = [
          "arn:aws:iam::444444444444:role/project3-prod-ecs"
        ]
        token_policies = ["readonly"]
      }
    }

    # Kubernetes auth config
    kubernetes_host    = "https://k8s-prod.example.com:6443"
    kubernetes_ca_cert = "<set-via-tfc-variable-set>"

    kubernetes_roles = {
      "api-gateway" = {
        bound_service_account_names      = ["project3-gateway"]
        bound_service_account_namespaces = ["project3", "ingress"]
        token_policies                   = ["readonly"]
      }
    }

    # OIDC auth config
    oidc_discovery_url = "https://login.microsoftonline.com/tenant-id/v2.0"
    oidc_client_id     = "<set-via-tfc-variable-set>"
    oidc_client_secret = "<set-via-tfc-variable-set>"

    oidc_roles = {
      "operator" = {
        user_claim = "email"
        allowed_redirect_uris = [
          "https://vault-prod.example.com/ui/vault/auth/oidc/oidc/callback"
        ]
        token_policies = ["readonly"]
      }
    }

    # Secrets sync to AWS Secrets Manager
    sync_aws_destinations = {
      "project3-aws-prod" = {
        access_key_id     = "<set-via-tfc-variable-set>"
        secret_access_key = "<set-via-tfc-variable-set>"
        region            = "eu-west-1"
      }
    }

    sync_aws_associations = {
      "db-credentials" = {
        destination_name = "project3-aws-prod"
        mount            = "kv"
        secret_name      = "database/credentials"
      }
    }
  }
}
