####################
# Create Secret for Solar SQL RDS Master DB User
####################
# resource "aws_secretsmanager_secret" "solar_db_creds_secret" {
#   name_prefix             = "${local.company}-${local.brand}-${local.brand}-${local.environment}-db-creds-"
#   recovery_window_in_days = 10

#   tags = merge(
#     local.common_tags,
#     {
#       Name           = "${local.common_name_prefix}-solar-db-secret"
#       OWResourceName = "${local.ccoe_naming_standards.cloud_provider}-${local.common_name_prefix}-solar-db-secret"
#     }
#   )
# }

####################
# Create Secret Version for Solar SQL RDS Master DB User
####################
# resource "aws_secretsmanager_secret_version" "solar_db_creds_secret_version" {
#   secret_id     = aws_secretsmanager_secret.solar_db_creds_secret.id
#   secret_string = jsonencode(local.rds_solar_master_db_credentials)
# }

####################
# Create Random Password for Solar SQL RDS Master DB User
# ####################
# resource "random_password" "solar_db_password" {
#   length  = 16
#   special = true

#   # Ensure /, @, ", and ' ' are not used, as they are invalid DB passwords
#   override_special = "!#$%&*()-_=+[]{}<>:"
# }

####################
# Create KMS Key (formerly CMK)
####################
resource "aws_kms_key" "solar_retail_kms_key" {
  description              = "NRG retail solar Key used for Encrypting and sharing AMIs across accounts"
  key_usage                = local.solar_retail_kms.key_usage
  customer_master_key_spec = local.solar_retail_kms.customer_master_key_spec
  policy                   = data.aws_iam_policy_document.solar_retail_kms_main_policy.json
  deletion_window_in_days  = local.solar_retail_kms.deletion_window_in_days
  is_enabled               = local.solar_retail_kms.is_enabled
  enable_key_rotation      = local.solar_retail_kms.enable_key_rotation

  tags = merge(
    local.common_tags,
    {
      Name = "${local.common_name_prefix}-kms"
    },
    {
      OWResourceName = "${local.ccoe_naming_standards.cloud_provider}-${local.common_name_prefix}-kms"
    }
  )
}

####################
# Create KMS Key Alias
#  *** THIS IS ONLY NEEDED IN DEV. ALL OTHER ENVIRONMENTS THIS SHOULD NOT BE PRESET ***
####################
resource "aws_kms_alias" "solar_retail_kms_alias" {
  name          = "alias/${local.common_name_prefix}-kms"
  target_key_id = aws_kms_key.solar_retail_kms_key.key_id
}

####################
# Get reference to NRG AWS AD Service Account credentials for Domain Joining and creating Shared Filesystem FSx
####################
## Dont have access for this account to pull secrets
#data "aws_secretsmanager_secret_version" "nrg_aws_ad_svc_acct" {
#  secret_id = data.terraform_remote_state.nrg_shared_wintel_workspace.outputs.nrg_aws_ad_service_account_secret_arn
#}