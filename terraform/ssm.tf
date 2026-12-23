locals {
  # Non-secret env vars, including values derived from RDS
  plain_env = merge(var.app_env, {
    DB_HOST = aws_db_instance.main.address
    DB_PORT = tostring(aws_db_instance.main.port)
    DB_NAME = var.db_name
    DB_USER = var.db_username
    AUTH_TRUST_HOST = var.auth_trust_host
  })

  all_secrets      = merge(var.app_secrets, { 
    DB_PASSWORD = var.db_password
    DATABASE_URL = "postgres://${var.db_username}:${urlencode(var.db_password)}@${aws_db_instance.main.address}:${aws_db_instance.main.port}/${var.db_name}"
  })
  secret_env_names = nonsensitive(toset(keys(local.all_secrets)))
}

resource "aws_ssm_parameter" "env" {
  for_each = local.plain_env

  name  = "${local.ssm_prefix}/${each.key}"
  type  = "String"
  value = each.value
}

resource "aws_ssm_parameter" "secret" {
  for_each = local.secret_env_names

  name  = "${local.ssm_prefix}/${each.key}"
  type  = "SecureString"
  value = local.all_secrets[each.key]
}