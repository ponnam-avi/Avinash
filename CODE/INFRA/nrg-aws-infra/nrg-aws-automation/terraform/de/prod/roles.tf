####################
# Invoke Module to create DE Application Role
####################
module "de_rds_execution_role" {
  source = "app.terraform.io/nrg-digital/digital-cross-account-role/aws"
  providers = {
    aws = aws
  }

  role_name        = "svc-${local.brand}-rds-execution-role-${local.environment}"
  role_description = "${local.app_display_name} RDS Execution Role"

  trusted_arns = [
    "rds.amazonaws.com"
  ]
  policy_type          = local.policy_type
  managed_policy_names = local.environment_account_managed_policies
  inline_policies = {
    DE_Prod_SecretsManager_Access         = data.aws_iam_policy_document.de_secrets_manager_access.json
  }
}

####################
# Invoke Module to create Enhanced Monitoring Role for RDS
####################
module "de_rds_enhanced_monitoring_role_prod" {
  source = "app.terraform.io/nrg-digital/digital-cross-account-role/aws"
  providers = {
    aws = aws
  }
  role_name        = "${local.company}-${local.brand}-rds-enhanced-monitoring-role-${local.environment}"
  role_description = "DE Prod Account RDS Enhanced Monitoring Role"
  trusted_arns = [
    "monitoring.rds.amazonaws.com"
  ]
  policy_type          = local.policy_type
  managed_policy_names = ["service-role/AmazonRDSEnhancedMonitoringRole"]
  inline_policies      = {}
}