####################
# Create DE Admin Secret whose values will be managed by Terraform
####################
resource "aws_secretsmanager_secret" "de_admin_secret" {
  name                    = "secrets/kv/de/admin"
  description             = "DE Admin Secret"
  recovery_window_in_days = 10

  tags = merge(
    local.common_tags,
    {
      Name           = "${local.common_name_prefix}-${local.account}-de-secret"
      OWResourceName = "${local.ccoe_naming_standards.cloud_provider}-${local.common_name_prefix}-de-secret"
    }
  )
}

resource "aws_secretsmanager_secret_version" "de_admin_secrets" {
  secret_id     = aws_secretsmanager_secret.de_admin_secret.id
  secret_string = jsonencode(local.de_admin_secrets)
}


####################
# Create DE App DB Secret
# The values will be managed by Terraform and arn will be used in aws_db_proxy in datatier.tf
####################
resource "aws_secretsmanager_secret" "de_rds_cluster_de_app_db_secret_tf" {
  name                    = "secrets/kv/de/rds-app-db-user-tf"
  description             = "DE App DB Secret for Terraform managed key/values"
  recovery_window_in_days = 10

  tags = merge(
    local.common_tags,
    {
      Name           = "${local.common_name_prefix}-${local.account}-de-rds-app-db-tf-secret"
      OWResourceName = "${local.ccoe_naming_standards.cloud_provider}-${local.common_name_prefix}-de-rds-app-db-tf-secret"
    }
  )
}

resource "aws_secretsmanager_secret_version" "de_rds_cluster_app_db_secret_version" {
  secret_id     = aws_secretsmanager_secret.de_rds_cluster_de_app_db_secret_tf.id
  secret_string = jsonencode(local.rds_cluster_app_db_credentials)
}

####################
# Create DE refresh DB Secret for scripts
# The values will be managed by Terraform and arn will be used in aws_db_proxy in datatier.tf
####################
resource "aws_secretsmanager_secret" "de_rds_proxy_de_db_refresh_rwd" {
  name                    = "secrets/kv/de/de-db-refresh-rwd"
  description             = "DE App DB Secret for Terraform managed key/values"
  recovery_window_in_days = 10

  tags = merge(
    local.common_tags,
    {
      Name           = "${local.common_name_prefix}-${local.account}-de-db-refresh-rwd"
      OWResourceName = "${local.ccoe_naming_standards.cloud_provider}-${local.common_name_prefix}-de-db-refresh-rwd"
    }
  )
}

resource "aws_secretsmanager_secret_version" "de-db-refresh-rwd_secret_version" {
  secret_id     = aws_secretsmanager_secret.de_rds_proxy_de_db_refresh_rwd.id
  secret_string = jsonencode(local.rds_proxy_de_db_refresh_rwd_credentials)
}
####################
# Create DE Read DB Secret
# The values will be managed by Terraform and arn will be used in aws_db_proxy in datatier.tf
####################
resource "aws_secretsmanager_secret" "de_db_app_devqa_readonly_secret_tf" {
  name                    = "secrets/kv/de/db-app-devqa-read"
  description             = "DE App DB Secret for Terraform managed key/values"
  recovery_window_in_days = 10

  tags = merge(
    local.common_tags,
    {
      Name           = "${local.common_name_prefix}-${local.account}-db-app-devqa-tf-secret"
      OWResourceName = "${local.ccoe_naming_standards.cloud_provider}-${local.common_name_prefix}-db-app-devqa-tf-secret"
    }
  )
}

resource "aws_secretsmanager_secret_version" "de_db_app_devqa_secret_version" {
  secret_id     = aws_secretsmanager_secret.de_db_app_devqa_readonly_secret_tf.id
  secret_string = jsonencode(local.rds_proxy_de_db_app_devqa_readonly_credentials)
}

resource "aws_secretsmanager_secret" "de_db_perf_monitor_secret_tf" {
  name                    = "secrets/kv/de/db-perf-monitor"
  description             = "DE App DB Secret for Terraform managed key/values"
  recovery_window_in_days = 10

  tags = merge(
    local.common_tags,
    {
      Name           = "${local.common_name_prefix}-${local.account}-db-perf-monitor-tf-secret"
      OWResourceName = "${local.ccoe_naming_standards.cloud_provider}-${local.common_name_prefix}-db-perf-monitor-tf-secret"
    }
  )
}

resource "aws_secretsmanager_secret_version" "de_db_perf_monitor_secret_version" {
  secret_id     = aws_secretsmanager_secret.de_db_perf_monitor_secret_tf.id
  secret_string = jsonencode(local.rds_proxy_de_db_perf_monitor_credentials)
}

####################
# Random password generation
####################
resource "random_password" "master_db_password" {
  length  = 16
  special = true

  # Ensure /, @, ", and ' ' are not used, as they are invalid DB passwords
  override_special = "!#$%&*()-_=+[]{}<>:"
}

resource "random_password" "de_app_password" {
  length  = 16
  special = true

  # Ensure /, @, ", and ' ' are not used, as they are invalid DB passwords
  override_special = "!#$%&*()-_=+[]{}<>:"
}

resource "random_password" "de_dba_password" {
  length  = 16
  special = true

  # Ensure /, @, ", and ' ' are not used, as they are invalid DB passwords
  override_special = "!#$%&*()-_=+[]{}<>:"
}

resource "random_password" "de_db_refresh_rwd" {
  length  = 16
  special = true

  # Ensure /, @, ", and ' ' are not used, as they are invalid DB passwords
  override_special = "!#$%&*()-_=+[]{}<>:"
}

resource "random_password" "de_app_devqa_readonly" {
  length  = 16
  special = true

  # Ensure /, @, ", and ' ' are not used, as they are invalid DB passwords
  override_special = "!#$%&*()-_=+[]{}<>:"
}

resource "random_password" "de_perf_monitor_password" {
  length  = 16
  special = true

  # Ensure /, @, ", and ' ' are not used, as they are invalid DB passwords
  override_special = "!#$%&*()-_=+[]{}<>:"
}