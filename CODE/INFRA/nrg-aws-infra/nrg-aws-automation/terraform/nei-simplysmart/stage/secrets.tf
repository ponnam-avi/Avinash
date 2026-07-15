resource "aws_secretsmanager_secret" "simplysmart_db_creds_secret" {
  name_prefix             = "${local.company}-${local.brand}-${local.project}-${local.environment}-db-creds-"
  recovery_window_in_days = 10

  tags = merge(
    local.common_tags,
    {
      Name           = "${local.common_name_prefix}-db-credentials"
      OWResourceName = "${local.ccoe_naming_standards.cloud_provider}-${local.common_name_prefix}-db-credentials"
    }
  ) 
   
}

resource "aws_secretsmanager_secret_version" "simplysmart_db_creds_secret_version" {
  secret_id     = aws_secretsmanager_secret.simplysmart_db_creds_secret.id
  secret_string = jsonencode(local.rds_cluster_master_db_credentials)

  lifecycle {
    ignore_changes = [secret_string]
  }
}

resource "random_password" "db_password" {
  length  = 16
  special = true

  # Ensure /, @, ", and ' ' are not used, as they are invalid DB passwords
  override_special = "!#$%&*()-_=+[]{}<>:?"
}
