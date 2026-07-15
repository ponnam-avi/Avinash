####################
# Assign Permission Sets for NRG-PCI-PROD Account
####################
module "nrg_pci_prod_sso_account_assignments" {
  source = "./modules/account-assignments"

  account_assignments = [
    {
      account             = local.aws_account_id.nrg_pci_prod,
      permission_set_arn  = aws_ssoadmin_permission_set.nrg_read_only.arn,
      permission_set_name = aws_ssoadmin_permission_set.nrg_read_only.name,
      principal_type      = "GROUP",
      principal_name      = "AWS-SSO-NRG-PCI-PROD-READONLY-SG"
    }
  ]
}
