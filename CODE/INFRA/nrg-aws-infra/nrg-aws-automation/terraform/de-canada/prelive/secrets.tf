resource "aws_secretsmanager_secret" "de_canada_prelive_spec_api_creds_secret" {
  name                    = "secrets/kv/spec/common"
  description             = "DE Canada prelive Specialized APIs User Secret"
  recovery_window_in_days = 10

  tags = merge(
    local.common_tags,
    {
      Name           = "${local.common_name_prefix}-${local.project}-spec-api-common-secret"
      OWResourceName = "${local.ccoe_naming_standards.cloud_provider}-${local.common_name_prefix}-spec-api-common-secret"
    }
  )
}

resource "aws_secretsmanager_secret" "app_jwt_creds" {
  name                    = "secrets/kv/${local.company}-${local.brand}-${local.project}-app-jwt-creds"
  description             = "App JWT User Creds"
  recovery_window_in_days = 10

  tags = merge(
    local.common_tags,
    {
      Name           = "${local.common_name_prefix}-${local.project}-app-jwt-creds"
      OWResourceName = "${local.ccoe_naming_standards.cloud_provider}-${local.common_name_prefix}-app-jwt-creds"
    }
  )
}

resource "aws_secretsmanager_secret_version" "app_jwt_creds_version" {
  secret_id     = aws_secretsmanager_secret.app_jwt_creds.id
  secret_string = random_password.app_jwt_password.result
}

resource "random_password" "app_jwt_password" {
  length  = 16
  special = true

  # Ensure /, @, ", and ' ' are not used, as they are invalid DB passwords
  override_special = "!#$%&*()-_=+[]{}<>:?"
}

resource "aws_secretsmanager_secret" "oe_db_creds_secret" {
  name                    = "secrets/kv/${local.company}-${local.brand}-${local.project}-db-creds"
  description             = "OE DB Master User Secret"
  recovery_window_in_days = 10

  tags = merge(
    local.common_tags,
    {
      Name           = "${local.common_name_prefix}-oe-db-secret"
      OWResourceName = "${local.ccoe_naming_standards.cloud_provider}-${local.common_name_prefix}-oe-db-secret"
    }
  )
}

resource "aws_secretsmanager_secret_version" "oe_db_creds_secret_version" {
  secret_id     = aws_secretsmanager_secret.oe_db_creds_secret.id
  secret_string = jsonencode(local.rds_cluster_master_db_credentials)
}

resource "random_password" "db_password" {
  length  = 16
  special = true

  # Ensure /, @, ", and ' ' are not used, as they are invalid DB passwords
  override_special = "!#$%&*()-_=+[]{}<>:"
}

resource "aws_secretsmanager_secret" "oe_app_creds_secret" {
  name                    = "secrets/kv/${local.company}-${local.brand}-${local.project}-app-creds"
  description             = "OE DB App User Secret"
  recovery_window_in_days = 10

  tags = merge(
    local.common_tags,
    {
      Name           = "${local.common_name_prefix}-oe-app-secret"
      OWResourceName = "${local.ccoe_naming_standards.cloud_provider}-${local.common_name_prefix}-oe-app-secret"
    }
  )
}

resource "aws_secretsmanager_secret_version" "oe_app_creds_secret_version" {
  secret_id     = aws_secretsmanager_secret.oe_app_creds_secret.id
  secret_string = jsonencode(local.rds_cluster_app_db_credentials)
}

resource "random_password" "app_password" {
  length  = 16
  special = true

  # Ensure /, @, ", and ' ' are not used, as they are invalid DB passwords
  override_special = "!#$%&*()-_=+[]{}<>:"
}

resource "aws_secretsmanager_secret" "oe_app_dba_creds_secret" {
  name                    = "secrets/kv/${local.company}-${local.brand}-${local.project}-app-dba-creds"
  description             = "OE DBA DB Master User Secret"
  recovery_window_in_days = 10

  tags = merge(
    local.common_tags,
    {
      Name           = "${local.common_name_prefix}-oe-app-dba-secret"
      OWResourceName = "${local.ccoe_naming_standards.cloud_provider}-${local.common_name_prefix}-oe-app-dba-secret"
    }
  )
}

resource "aws_secretsmanager_secret_version" "oe_app_dba_creds_secret_version" {
  secret_id     = aws_secretsmanager_secret.oe_app_dba_creds_secret.id
  secret_string = jsonencode(local.rds_cluster_app_dba_db_credentials)
}

resource "random_password" "oe_app_dba_password" {
  length  = 16
  special = true

  # Ensure /, @, ", and ' ' are not used, as they are invalid DB passwords
  override_special = "!#$%&*()-_=+[]{}<>:"
}

resource "aws_secretsmanager_secret" "oe_irw_creds_secret" {
  name                    = "secrets/kv/${local.company}-${local.brand}-${local.project}-irw-creds"
  description             = "OE DB IRW User Secret"
  recovery_window_in_days = 10

  tags = merge(
    local.common_tags,
    {
      Name           = "${local.common_name_prefix}-oe-irw-secret"
      OWResourceName = "${local.ccoe_naming_standards.cloud_provider}-${local.common_name_prefix}-oe-irw-secret"
    }
  )
}

resource "aws_secretsmanager_secret_version" "oe_irw_creds_secret_version" {
  secret_id     = aws_secretsmanager_secret.oe_irw_creds_secret.id
  secret_string = jsonencode(local.rds_cluster_irw_db_credentials)
}

resource "random_password" "irw_password" {
  length  = 16
  special = true

  # Ensure /, @, ", and ' ' are not used, as they are invalid DB passwords
  override_special = "!#$%&*()-_=+[]{}<>:"
}

resource "aws_secretsmanager_secret" "oe_choice_db_creds_secret" {
  name                    = "secrets/kv/${local.company}-${local.brand}-${local.project}-choice-creds"
  description             = "OE On-Prem Choice DB App User Secret"
  recovery_window_in_days = 10

  tags = merge(
    local.common_tags,
    {
      Name           = "${local.common_name_prefix}-oe-choice-secret"
      OWResourceName = "${local.ccoe_naming_standards.cloud_provider}-${local.common_name_prefix}-oe-choice-secret"
    }
  )
}

## Adding updated "choice_db_creds" parallel to the existing one.
## As of now it is just a SM store/name and will add credentials manually. 
## Later while cleaning up the existing secret 'oe_choice_db_creds_secret', we will add random passowrd & assign it to RDS.
resource "aws_secretsmanager_secret" "app_choice_db_creds" {
  name                    = "secrets/kv/${local.company}-${local.brand}-${local.project}-app-choice-creds"
  description             = "On-Prem Choice DB Creds"
  recovery_window_in_days = 10

  tags = merge(
    local.common_tags,
    {
      Name           = "${local.common_name_prefix}-app-choice-creds"
      OWResourceName = "${local.ccoe_naming_standards.cloud_provider}-${local.common_name_prefix}-app-choice-creds"
    }
  )
}

resource "aws_secretsmanager_secret_version" "oe_choice_db_creds_secret_version" {
  secret_id     = aws_secretsmanager_secret.oe_choice_db_creds_secret.id
  secret_string = jsonencode(local.rds_cluster_choice_db_credentials)
}

resource "random_password" "choice_db_password" {
  length      = 16
  special     = true
  min_lower   = 2
  min_upper   = 2
  min_numeric = 2
  min_special = 2

  # Ensure /, @, ", and ' ' are not used, as they are invalid DB passwords
  override_special = "!#$%&*()-_=+[]{}<>:"
}

resource "aws_secretsmanager_secret" "oe_aos_creds_secret" {
  name                    = "secrets/kv/${local.company}-${local.brand}-${local.project}-aos-creds"
  description             = "OE ElasticSearch Master User Secret"
  recovery_window_in_days = 10

  tags = merge(
    local.common_tags,
    {
      Name           = "${local.common_name_prefix}-oe-aos-secret"
      OWResourceName = "${local.ccoe_naming_standards.cloud_provider}-${local.common_name_prefix}-oe-aos-secret"
    }
  )
}

resource "aws_secretsmanager_secret_version" "oe_aos_creds_secret_version" {
  secret_id     = aws_secretsmanager_secret.oe_aos_creds_secret.id
  secret_string = random_password.aos_password.result
}

resource "random_password" "aos_password" {
  length  = 16
  special = true

  # Ensure /, @, ", and ' ' are not used, as they are invalid DB passwords
  override_special = "!#$%&*()-_=+[]{}<>:?"
}

resource "aws_secretsmanager_secret" "kv_oam_common_creds" {
  name                    = "secrets/kv/oam/common-creds"
  description             = "OAM Common Creds"
  recovery_window_in_days = 10

  tags = merge(
    local.common_tags,
    {
      Name           = "${local.common_name_prefix}-${local.project}-kv-oam-common-creds"
      OWResourceName = "${local.ccoe_naming_standards.cloud_provider}-${local.common_name_prefix}-kv-oam-common-creds"
    }
  )
}

resource "aws_secretsmanager_secret" "kv_oe_common_creds" {
  name                    = "secrets/kv/oe/common-creds"
  description             = "OE Common Creds"
  recovery_window_in_days = 10

  tags = merge(
    local.common_tags,
    {
      Name           = "${local.common_name_prefix}-${local.project}-kv-oe-common-creds"
      OWResourceName = "${local.ccoe_naming_standards.cloud_provider}-${local.common_name_prefix}-kv-oe-common-creds"
    }
  )
}

resource "aws_secretsmanager_secret" "kv_spec_common_creds" {
  name                    = "secrets/kv/spec/common-creds"
  description             = "Specialized APIs User Creds"
  recovery_window_in_days = 10

  tags = merge(
    local.common_tags,
    {
      Name           = "${local.common_name_prefix}-${local.project}-kv-spec-common-creds"
      OWResourceName = "${local.ccoe_naming_standards.cloud_provider}-${local.common_name_prefix}-kv-spec-common-creds"
    }
  )
}

resource "aws_secretsmanager_secret" "oe_rds_ro_creds_secret" {
  name                    = "secrets/kv/${local.company}-${local.brand}-${local.project}-oe-db-readonly-creds"
  description             = "OE RDS DB ReadOnly User Secret"
  recovery_window_in_days = 10

  tags = merge(
    local.common_tags,
    {
      Name           = "${local.common_name_prefix}-oe-db-readonly-secret"
      OWResourceName = "${local.ccoe_naming_standards.cloud_provider}-${local.common_name_prefix}-oe-rds-ro-secret"
    }
  )
}

resource "aws_secretsmanager_secret_version" "oe_rds_ro_creds_secret_version" {
  secret_id     = aws_secretsmanager_secret.oe_rds_ro_creds_secret.id
  secret_string = jsonencode(local.rds_cluster_readonly_db_credentials)
}

resource "random_password" "oe_rds_readonly_password" {
  length  = 16
  special = true

  # Ensure /, @, ", and ' ' are not used, as they are invalid DB passwords
  override_special = "!#$%&*()-_=+[]{}<>:"
}

####################
# Create mobile apis Common Secret whose values will be inserted manually via AWS Console
####################
resource "aws_secretsmanager_secret" "de_canada_mobile_api_common_secret" {
  name                    = "secrets/kv/mobile-api/common-creds"
  description             = "DE Canada Mobile API Common Secret"
  recovery_window_in_days = 10

  tags = merge(
    local.common_tags,
    {
      Name           = "${local.common_name_prefix}-${local.project}-de-canada-mobile-api-common-secret"
      OWResourceName = "${local.ccoe_naming_standards.cloud_provider}-${local.common_name_prefix}-mobile-api-common-secret"
    }
  )
}

resource "aws_secretsmanager_secret_version" "de_canada_mobile_api_common_creds_version" {
  secret_id     = aws_secretsmanager_secret.de_canada_mobile_api_common_secret.id
  secret_string = "replace-with-credentials-in-AWS-Console"
}

data "aws_secretsmanager_secret_version" "de_canada_mobile_api_common_creds_version" {
  secret_id  = aws_secretsmanager_secret.de_canada_mobile_api_common_secret.id
  depends_on = [aws_secretsmanager_secret_version.de_canada_mobile_api_common_creds_version]
}