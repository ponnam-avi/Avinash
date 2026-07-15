
module "nrg_datalake_dev_sso_account_assignments" {
  source = "./modules/account-assignments"

  account_assignments = [
    {
      account             = local.aws_account_id.nrg_datalake_dev,
      permission_set_arn  = module.nrg_datalake_dev_perm_sets.permission_sets["nrg-datalake-dataengineer-dev"].arn,
      permission_set_name = "nrg-datalake-dataengineer-dev",
      principal_type      = "GROUP",
      principal_name      = "AWS-SSO-NRG-DATALAKE-DEV-DATA-ENGINEER-SG"
    },
    {
      account             = local.aws_account_id.nrg_datalake_dev,
      permission_set_arn  = module.nrg_datalake_dev_perm_sets.permission_sets["nrg-datalake-dataengineer-dev"].arn,
      permission_set_name = "nrg-datalake-dataengineer-dev",
      principal_type      = "GROUP",
      principal_name      = "AWS-SSO-EXT-NRG-DATALAKE-DEV-DATA-ENGINEER-SG"
    },
    {
      account             = local.aws_account_id.nrg_datalake_dev,
      permission_set_arn  = module.nrg_datalake_dev_perm_sets.permission_sets["nrg-datalake-dataengr-fin-dev"].arn,
      permission_set_name = "nrg-datalake-dataengr-fin-dev",
      principal_type      = "GROUP",
      principal_name      = "AWS-SSO-NRG-DATALAKE-DEV-DATA-ENGINEER-FINANCE-SG"
    },
    {
      account             = local.aws_account_id.nrg_datalake_dev,
      permission_set_arn  = module.nrg_datalake_dev_perm_sets.permission_sets["nrg-datalake-dataengr-fin-dev"].arn,
      permission_set_name = "nrg-datalake-dataengr-fin-dev",
      principal_type      = "GROUP",
      principal_name      = "AWS-SSO-EXT-NRG-DATALAKE-DEV-DATA-ENGINEER-FINANCE-SG"
    }
  ]
}
