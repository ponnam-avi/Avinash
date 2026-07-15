####################
# Assign Permission Sets to NRG-Datalake-Sandbox Account
####################
module "sso_account_assignments_nrg_datalake_sandbox" {
  source = "./modules/account-assignments"

  account_assignments = [
    {
      account             = local.aws_account_id.nrg_datalake_sandbox,
      permission_set_arn  = aws_ssoadmin_permission_set.nrg_power_user.arn,
      permission_set_name = aws_ssoadmin_permission_set.nrg_power_user.name,
      principal_type      = "GROUP",
      principal_name      = "AWS-SSO-NRG-DATALAKE-SANDBOX-POWERUSER-SG"
    }
  ]
}
