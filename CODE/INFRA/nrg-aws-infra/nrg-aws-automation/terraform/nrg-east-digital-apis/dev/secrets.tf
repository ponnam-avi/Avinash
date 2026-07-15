####################
# Create NRG East Digital API OE Secret Paths
####################
resource "aws_secretsmanager_secret" "nrg_east_digital_apis_common_secret" {
  name                    = "secrets/kv/east/digital-api/common"
  description             = "East Common Secrets"
  recovery_window_in_days = 10

  tags = merge(
    local.common_tags,
    {
      Name           = "${local.common_name_prefix}-common-secret"
      OWResourceName = "${local.ccoe_naming_standards.cloud_provider}-${local.common_name_prefix}-common-secret"
    }
  )
}

resource "aws_secretsmanager_secret" "nrg_east_digital_apis_common_tf_secret" {
  name                    = "secrets/kv/east/digital-api/oe/common-tf"
  description             = "East Common Terraform Secrets -Token"
  recovery_window_in_days = 10

  tags = merge(
    local.common_tags,
    {
      Name           = "${local.common_name_prefix}-common-tf-secret"
      OWResourceName = "${local.ccoe_naming_standards.cloud_provider}-${local.common_name_prefix}-common-tf-secret"
    }
  )
}


resource "aws_secretsmanager_secret_version" "oe_jwt_creds_secret_version" {
  secret_id     = aws_secretsmanager_secret.nrg_east_digital_apis_common_secret.id
  secret_string = jsonencode(local.oe_common_tf_secrets)
}
resource "random_password" "oe_jwt_value" {
  length  = 16
  special = true
  # Ensure /, @, ", and ' ' are not used, as they are invalid DB passwords
  override_special = "!#$%&*()-_=+[]{}<>:"
}

####################
# Create EAST ORACLE DB Secret
####################
resource "aws_secretsmanager_secret" "nrg_east_digital_apis_oracle_db_secret" {
  name                    = "secrets/kv/east/digital-api/oracle-db"
  description             = "East Oracle DB Secrets"
  recovery_window_in_days = 10

  tags = merge(
    local.common_tags,
    {
      Name           = "${local.common_name_prefix}-oracle-db-secret"
      OWResourceName = "${local.ccoe_naming_standards.cloud_provider}-${local.common_name_prefix}-oracle-db-secret"
    }
  )
}