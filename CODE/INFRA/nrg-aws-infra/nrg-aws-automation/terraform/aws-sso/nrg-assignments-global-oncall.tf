####################
# Assign Oncall Permission Set to all Prod Accounts
####################
module "sso_account_assignments_oncall" {
  source = "./modules/account-assignments"

  account_assignments = [
    {
      account             = local.aws_account_id.cni_prod,
      permission_set_arn  = aws_ssoadmin_permission_set.nrg_oncall.arn,
      permission_set_name = aws_ssoadmin_permission_set.nrg_oncall.name,
      principal_type      = "GROUP",
      principal_name      = "AWS-SSO-GLOBAL-ONCALL-SG"
    },
    {
      account             = local.aws_account_id.ee_prod,
      permission_set_arn  = aws_ssoadmin_permission_set.nrg_oncall.arn,
      permission_set_name = aws_ssoadmin_permission_set.nrg_oncall.name,
      principal_type      = "GROUP",
      principal_name      = "AWS-SSO-GLOBAL-ONCALL-SG"
    },
    {
      account             = local.aws_account_id.nei_prod,
      permission_set_arn  = aws_ssoadmin_permission_set.nrg_oncall.arn,
      permission_set_name = aws_ssoadmin_permission_set.nrg_oncall.name,
      principal_type      = "GROUP",
      principal_name      = "AWS-SSO-GLOBAL-ONCALL-SG"
    },
    {
      account             = local.aws_account_id.nrg_prod,
      permission_set_arn  = aws_ssoadmin_permission_set.nrg_oncall.arn,
      permission_set_name = aws_ssoadmin_permission_set.nrg_oncall.name,
      principal_type      = "GROUP",
      principal_name      = "AWS-SSO-GLOBAL-ONCALL-SG"
    },
    {
      account             = local.aws_account_id.reliant_prod,
      permission_set_arn  = aws_ssoadmin_permission_set.nrg_oncall.arn,
      permission_set_name = aws_ssoadmin_permission_set.nrg_oncall.name,
      principal_type      = "GROUP",
      principal_name      = "AWS-SSO-GLOBAL-ONCALL-SG"
    }
  ]
}
