####################
# Create KMS Key (formerly CMK)
####################
resource "aws_kms_key" "oe_api_kms_key" {
  description              = "OE Key used for BP Match"
  key_usage                = local.oe_api_kms.key_usage
  customer_master_key_spec = local.oe_api_kms.customer_master_key_spec
  policy                   = data.aws_iam_policy_document.nrg_digital_api_kms_main_policy.json
  deletion_window_in_days  = local.oe_api_kms.deletion_window_in_days
  is_enabled               = local.oe_api_kms.is_enabled
  enable_key_rotation      = local.oe_api_kms.enable_key_rotation

  tags = merge(
    local.common_tags,
    {
      Name           = "${local.common_name_prefix}-oe-kms"
      OWResourceName = "${local.ccoe_naming_standards.cloud_provider}-${local.common_name_prefix}-oe-kms"
    }
  )
}

####################
# Create KMS Key Alias
####################
resource "aws_kms_alias" "oe_api_kms_key_alias" {
  name          = "alias/${local.common_name_prefix}-oe-api-kms"
  target_key_id = aws_kms_key.oe_api_kms_key.key_id
}

resource "aws_kms_key" "oe_api_lambda_var_encryption_kms_key" {
  description              = "Key used for encrypting Lambda env variables"
  key_usage                = local.oe_api_kms.key_usage
  customer_master_key_spec = local.oe_api_kms.customer_master_key_spec
  policy                   = data.aws_iam_policy_document.nrg_digital_api_kms_main_policy.json
  deletion_window_in_days  = local.oe_api_kms.deletion_window_in_days
  is_enabled               = local.oe_api_kms.is_enabled
  enable_key_rotation      = local.oe_api_kms.enable_key_rotation

  tags = merge(
    local.common_tags,
    {
      Name           = "${local.common_name_prefix}-oe-lambda-var-kms"
      OWResourceName = "${local.ccoe_naming_standards.cloud_provider}-${local.common_name_prefix}-oe-lambda-var-kms"
    }
  )
}

####################
# Create KMS Key Alias
####################
resource "aws_kms_alias" "oe_api_lambda_var_encryption_kms_key_alias" {
  name          = "alias/${local.common_name_prefix}-lambda-var-encryption-kms"
  target_key_id = aws_kms_key.oe_api_lambda_var_encryption_kms_key.key_id
}