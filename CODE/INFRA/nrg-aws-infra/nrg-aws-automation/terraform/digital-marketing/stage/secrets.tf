####################
# Create digital marketing Secret whose values will be managed by Terraform
####################
resource "aws_secretsmanager_secret" "digital_marketing_secrets" {
  for_each                = local.digital_marketing_apps
  name                    = "secrets/kv/digital-marketing/app/${each.value}"
  description             = "NRG Digital marketing ${title(each.value)} Secrets"
  recovery_window_in_days = 10

  tags = merge(
    local.common_tags,
    {
      Name           = "${local.common_name_prefix}-${local.project}-${each.value}-secret"
      OWResourceName = "${local.ccoe_naming_standards.cloud_provider}-${local.common_name_prefix}-${each.value}-secret"
    }
  )
}

resource "aws_secretsmanager_secret_version" "digital_marketing_password" {
  for_each  = local.digital_marketing_apps

  secret_id     = aws_secretsmanager_secret.digital_marketing_secrets[each.key].id
  secret_string = "replace-with-${each.value}-credentials-in-AWS-Console"
}

####################
# Create Digital Marketing Admin Secret whose values will be managed by Terraform
####################
resource "aws_secretsmanager_secret" "digital_marketing_admin_secret" {
  name                    = "secrets/kv/digital-marketing/admin"
  description             = "Digital Marketing Admin Secret"
  recovery_window_in_days = 10

  tags = merge(
    local.common_tags,
    {
      Name           = "${local.common_name_prefix}-${local.account}-digital-marketing-secret"
      OWResourceName = "${local.ccoe_naming_standards.cloud_provider}-${local.common_name_prefix}-digital-marketing-secret"
    }
  )
}

resource "aws_secretsmanager_secret_version" "digital_marketing_admin_secrets" {
  secret_id     = aws_secretsmanager_secret.digital_marketing_admin_secret.id
  secret_string = jsonencode(local.digital_marketing_admin_secrets)
}

data "aws_secretsmanager_secret_version" "digital_marketing_common_secret_version" {
  secret_id = aws_secretsmanager_secret.digital_marketing_admin_secret.id

  depends_on = [
    aws_secretsmanager_secret_version.digital_marketing_admin_secrets
  ]
}

####################
# Create Digital Marketing CEP App DB Secret
# The values will be managed by Terraform and arn will be used in aws_db_proxy in datatier.tf
####################
resource "aws_secretsmanager_secret" "digital_marketing_rds_cluster_digital_marketing_cep_db_secret_tf" {
  name                    = "secrets/kv/digital-marketing/db/rds-cep-db-user-tf"
  description             = "Digital Marketing Cep DB Secret for Terraform managed key/values"
  recovery_window_in_days = 10

  tags = merge(
    local.common_tags,
    {
      Name           = "${local.common_name_prefix}-${local.account}-digital-marketing-rds-cep-db-tf-secret"
      OWResourceName = "${local.ccoe_naming_standards.cloud_provider}-${local.common_name_prefix}-digital-marketing-rds-cep-db-tf-secret"
    }
  )
}

resource "aws_secretsmanager_secret_version" "digital_marketing_rds_cluster_cep_db_secret_version" {
  secret_id     = aws_secretsmanager_secret.digital_marketing_rds_cluster_digital_marketing_cep_db_secret_tf.id
  secret_string = jsonencode(local.rds_cluster_cep_db_credentials)
}

####################
# Create Digital Marketing TCG App DB Secret
# The values will be managed by Terraform and arn will be used in aws_db_proxy in datatier.tf
####################
resource "aws_secretsmanager_secret" "digital_marketing_rds_cluster_digital_marketing_tcg_db_secret_tf" {
  name                    = "secrets/kv/digital-marketing/db/rds-tcg-db-user-tf"
  description             = "Digital Marketing TCG DB Secret for Terraform managed key/values"
  recovery_window_in_days = 10

  tags = merge(
    local.common_tags,
    {
      Name           = "${local.common_name_prefix}-${local.account}-digital-marketing-rds-tcg-db-tf-secret"
      OWResourceName = "${local.ccoe_naming_standards.cloud_provider}-${local.common_name_prefix}-digital-marketing-rds-tcg-db-tf-secret"
    }
  )
}

resource "aws_secretsmanager_secret_version" "digital_marketing_rds_cluster_tcg_db_secret_version" {
  secret_id     = aws_secretsmanager_secret.digital_marketing_rds_cluster_digital_marketing_tcg_db_secret_tf.id
  secret_string = jsonencode(local.rds_cluster_tcg_db_credentials)
}

####################
# Create Digital Marketing CMP App DB Secret
# The values will be managed by Terraform and arn will be used in aws_db_proxy in datatier.tf
####################
resource "aws_secretsmanager_secret" "digital_marketing_rds_cluster_digital_marketing_cmp_db_secret_tf" {
  name                    = "secrets/kv/digital-marketing/db/rds-cmp-db-user-tf"
  description             = "Digital Marketing cmp DB Secret for Terraform managed key/values"
  recovery_window_in_days = 10

  tags = merge(
    local.common_tags,
    {
      Name           = "${local.common_name_prefix}-${local.account}-digital-marketing-rds-cmp-db-tf-secret"
      OWResourceName = "${local.ccoe_naming_standards.cloud_provider}-${local.common_name_prefix}-digital-marketing-rds-cmp-db-tf-secret"
    }
  )
}

resource "aws_secretsmanager_secret_version" "digital_marketing_rds_cluster_cmp_db_secret_version" {
  secret_id     = aws_secretsmanager_secret.digital_marketing_rds_cluster_digital_marketing_cmp_db_secret_tf.id
  secret_string = jsonencode(local.rds_cluster_cmp_db_credentials)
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

resource "random_password" "digital_marketing_cep_password" {
  length  = 16
  special = true

  # Ensure /, @, ", and ' ' are not used, as they are invalid DB passwords
  override_special = "!#$%&*()-_=+[]{}<>:"
}

resource "random_password" "digital_marketing_dba_password" {
  length  = 16
  special = true

  # Ensure /, @, ", and ' ' are not used, as they are invalid DB passwords
  override_special = "!#$%&*()-_=+[]{}<>:"
}

resource "random_password" "digital_marketing_tcg_password" {
  length  = 16
  special = true

  # Ensure /, @, ", and ' ' are not used, as they are invalid DB passwords
  override_special = "!#$%&*()-_=+[]{}<>:"
}

resource "random_password" "digital_marketing_cmp_password" {
  length  = 16
  special = true

  # Ensure /, @, ", and ' ' are not used, as they are invalid DB passwords
  override_special = "!#$%&*()-_=+[]{}<>:"
}

####################
# stg-wheelock.nrg.com SSL Cert
####################
data "aws_secretsmanager_secret_version" "stg_wheelock_nrg_com_cert_body" {
  secret_id = data.terraform_remote_state.nrg_shared_ssl_certs_workspace.outputs.digital_shared_ssl_cert_body_secrets_arns.nrg-digital-marketing-stage["stg-wheelock.nrg.com"]
}

data "aws_secretsmanager_secret_version" "stg_wheelock_nrg_com_cert_chain" {
  secret_id = data.terraform_remote_state.nrg_shared_ssl_certs_workspace.outputs.digital_shared_ssl_cert_chain_secrets_arns.nrg-digital-marketing-stage["stg-wheelock.nrg.com"]
}

data "aws_secretsmanager_secret_version" "stg_wheelock_nrg_com_cert_private_key" {
  secret_id = data.terraform_remote_state.nrg_shared_ssl_certs_workspace.outputs.digital_shared_ssl_cert_private_key_secrets_arns.nrg-digital-marketing-stage["stg-wheelock.nrg.com"]
}

####################
# stg-leads.nrg.com SSL Cert
####################
data "aws_secretsmanager_secret_version" "stg_leads_nrg_com_cert_body" {
  secret_id = data.terraform_remote_state.nrg_shared_ssl_certs_workspace.outputs.digital_shared_ssl_cert_body_secrets_arns.nrg-digital-marketing-stage["stg-leads.nrg.com"]
}

data "aws_secretsmanager_secret_version" "stg_leads_nrg_com_cert_chain" {
  secret_id = data.terraform_remote_state.nrg_shared_ssl_certs_workspace.outputs.digital_shared_ssl_cert_chain_secrets_arns.nrg-digital-marketing-stage["stg-leads.nrg.com"]
}

data "aws_secretsmanager_secret_version" "stg_leads_nrg_com_cert_private_key" {
  secret_id = data.terraform_remote_state.nrg_shared_ssl_certs_workspace.outputs.digital_shared_ssl_cert_private_key_secrets_arns.nrg-digital-marketing-stage["stg-leads.nrg.com"]
}