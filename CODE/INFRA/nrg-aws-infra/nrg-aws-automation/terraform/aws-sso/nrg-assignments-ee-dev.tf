####################
# Assignments for the EE-Dev Account
####################
module "sso_account_assignments_ee_dev" {
  source = "./modules/account-assignments"

  account_assignments = [
    {
      account             = local.aws_account_id.ee_dev,
      permission_set_arn  = aws_ssoadmin_permission_set.nrg_developers.arn,
      permission_set_name = aws_ssoadmin_permission_set.nrg_developers.name,
      principal_type      = "GROUP",
      principal_name      = "AWS-SSO-EE-DEV-DEVELOPER-SG"
    },
    {
      account             = local.aws_account_id.ee_dev,
      permission_set_arn  = aws_ssoadmin_permission_set.nrg_power_user.arn,
      permission_set_name = aws_ssoadmin_permission_set.nrg_power_user.name,
      principal_type      = "GROUP",
      principal_name      = "AWS-SSO-EE-DEV-POWERUSER-SG"
    }
  ]
}
