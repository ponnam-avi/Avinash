
# module "sso_account_assignments" {
#   source = "./modules/account-assignments"

#   account_assignments = [
#     {
#       account             = local.aws_account_id.nrg_ccoe_governance,
#       permission_set_arn  = module.admin_perm_sets.permission_sets["NRG-Admin-Access"].arn,
#       permission_set_name = "NRG-Admin-Access",
#       principal_type      = "GROUP",
#       principal_name      = "AWS-SSO-EXT-GLOBAL-AWSADMIN-SG"
#     },
#     {
#       account             = local.aws_account_id.nrg_ccoe_governance,
#       permission_set_arn  = module.developer_perm_sets.permission_sets["NRG-Developer-Access"].arn,
#       permission_set_name = "NRG-Developer-Access",
#       principal_type      = "GROUP",
#       principal_name      = "AWS-SSO-EXT-GLOBAL-AWSADMIN-SG"
#     },
#     {
#       account             = local.aws_account_id.nrg_ccoe_governance,
#       permission_set_arn  = module.datalake_perm_sets.permission_sets["NRG-Governance-ITAdmin"].arn,
#       permission_set_name = "NRG-Governance-ITAdmin",
#       principal_type      = "GROUP",
#       principal_name      = "AWS-SSO-EXT-GLOBAL-AWSADMIN-SG"
#     }
#   ]
# }
