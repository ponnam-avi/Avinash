resource "aws_secretsmanager_secret" "data_marketplace_es_creds_secret" {
  name_prefix             = "${local.company}-${local.brand}-${local.project}-${local.environment}-es-creds-"
  description             = "Data Marketplace ElasticSearch Master User Secret"
  recovery_window_in_days = 10

  tags = merge(
    local.common_tags,
    {
      Name           = "${local.common_name_prefix}-${local.project}-es-secret"
      OWResourceName = "${local.ccoe_naming_standards.cloud_provider}-${local.common_name_prefix}-es-secret"
    }
  )
}

resource "aws_secretsmanager_secret_version" "data_marketplace_es_creds_secret_version" {
  secret_id     = aws_secretsmanager_secret.data_marketplace_es_creds_secret.id
  secret_string = random_password.es_password.result
}

resource "random_password" "es_password" {
  length      = 16
  lower       = true
  min_lower   = 1
  min_upper   = 1
  min_numeric = 1
  min_special = 1
  number      = true
  special     = true
  upper       = true


  # Ensure /, @, ", and ' ' are not used, as they are invalid DB passwords
  override_special = "!#$%&*()-_=+[]{}<>:?"
}

resource "aws_secretsmanager_secret" "data_marketplace_collibra_creds_secret" {
  name_prefix             = "${local.company}-${local.brand}-${local.project}-${local.environment}-collibra-creds-"
  description             = "Data Marketplace Stage Collibra User Secret"
  recovery_window_in_days = 10

  tags = merge(
    local.common_tags,
    {
      Name           = "${local.common_name_prefix}-${local.project}-collibra-secret"
      OWResourceName = "${local.ccoe_naming_standards.cloud_provider}-${local.common_name_prefix}-collibra-secret"
    }
  )
}

resource "aws_secretsmanager_secret" "data_marketplace_dmp_creds_secret" {
  name_prefix             = "${local.company}-${local.brand}-${local.project}-${local.environment}-dmp-service-account-creds-"
  description             = "Data Marketplace Stage DMP Service Account Secret"
  recovery_window_in_days = 10

  tags = merge(
    local.common_tags,
    {
      Name           = "${local.common_name_prefix}-${local.project}-dmp-service-account-secret"
      OWResourceName = "${local.ccoe_naming_standards.cloud_provider}-${local.common_name_prefix}-dmp-service-account-secret"
    }
  )
}
