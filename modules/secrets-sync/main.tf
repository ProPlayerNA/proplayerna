resource "vault_secrets_sync_aws_destination" "aws" {
  for_each = var.aws_destinations

  namespace            = var.namespace
  name                 = each.key
  access_key_id        = each.value.access_key_id
  secret_access_key    = each.value.secret_access_key
  region               = each.value.region
  secret_name_template = lookup(each.value, "secret_name_template", "vault/{{ .MountAccessor }}/{{ .SecretPath }}")
}

resource "vault_secrets_sync_gh_destination" "github" {
  for_each = var.github_destinations

  namespace       = var.namespace
  name            = each.key
  access_token    = each.value.access_token
  repository_name = each.value.repository_name
  repository_owner = each.value.repository_owner
}

resource "vault_secrets_sync_association" "aws_associations" {
  for_each = var.aws_sync_associations

  namespace   = var.namespace
  name        = each.value.destination_name
  type        = "aws-sm"
  mount       = each.value.mount
  secret_name = each.value.secret_name
}

resource "vault_secrets_sync_association" "github_associations" {
  for_each = var.github_sync_associations

  namespace   = var.namespace
  name        = each.value.destination_name
  type        = "gh"
  mount       = each.value.mount
  secret_name = each.value.secret_name
}
