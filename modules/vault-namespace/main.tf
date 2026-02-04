resource "vault_namespace" "project" {
  path = "${var.environment}/${var.project_name}"
}

resource "vault_mount" "kv" {
  namespace = vault_namespace.project.path_fq
  path      = "kv"
  type      = "kv-v2"

  options = {
    version = "2"
  }

  description = "KV v2 secrets engine for ${var.project_name} (${var.environment})"
}

resource "vault_policy" "admin" {
  namespace = vault_namespace.project.path_fq
  name      = "admin"

  policy = <<-EOT
    # Full access within the project namespace
    path "*" {
      capabilities = ["create", "read", "update", "delete", "list", "sudo"]
    }
  EOT
}

resource "vault_policy" "readonly" {
  namespace = vault_namespace.project.path_fq
  name      = "readonly"

  policy = <<-EOT
    # Read-only access to KV secrets
    path "kv/data/*" {
      capabilities = ["read", "list"]
    }

    path "kv/metadata/*" {
      capabilities = ["read", "list"]
    }

    # Allow listing auth methods and mounts
    path "sys/auth" {
      capabilities = ["read"]
    }

    path "sys/mounts" {
      capabilities = ["read"]
    }
  EOT
}

resource "vault_policy" "writer" {
  namespace = vault_namespace.project.path_fq
  name      = "writer"

  policy = <<-EOT
    # Read/write access to KV secrets
    path "kv/data/*" {
      capabilities = ["create", "read", "update", "delete", "list"]
    }

    path "kv/metadata/*" {
      capabilities = ["read", "list", "delete"]
    }

    path "kv/delete/*" {
      capabilities = ["update"]
    }

    path "kv/undelete/*" {
      capabilities = ["update"]
    }
  EOT
}
