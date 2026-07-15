module "account_level_cloudwatch_data_protection_policy" {
  source = "app.terraform.io/nrg-digital/digital-cw-log-data-protection/aws" 

  account               = local.account
  ccoe_naming_standards = local.ccoe_naming_standards
  common_name_prefix    = local.common_name_prefix
  common_tags           = local.common_tags

}
