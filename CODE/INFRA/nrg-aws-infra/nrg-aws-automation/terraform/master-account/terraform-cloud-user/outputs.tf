####################
# Output Terraform Cloud User Name and Cross-Account Role Name for use in policies within projects to allow Terraform access to Shared CMK and Secrets from NRG-Shared-Wintel account
####################
output "terraform_cloud_user_name" {
  description = "The name of the TerraformCloud Service Account"
  value       = aws_iam_user.terraform_user.name
}
output "terraform_cloud_user_name_dev" {
  description = "The name of the TerraformCloud Dev Service Account"
  value       = aws_iam_user.terraform_user_dev.name
}
output "terraform_cloud_user_name_stage" {
  description = "The name of the TerraformCloud Stage Service Account"
  value       = aws_iam_user.terraform_user_stage.name
}
output "terraform_cloud_user_name_prelive" {
  description = "The name of the TerraformCloud prelive Service Account"
  value       = aws_iam_user.terraform_user_prelive.name
}
output "terraform_cloud_user_name_prod" {
  description = "The name of the TerraformCloud Prod Service Account"
  value       = aws_iam_user.terraform_user_prod.name
}

output "terraform_cloud_user_role_name" {
  description = "The role name of the TerraformCloud Service Account Cross-Account role"
  value       = module.terraform_cloud_identity_role.role_name
}

output "terraform_TFC_role_name" {
  description = "The role name of the TerraformCloud Service Account Cross-Account role"
  value       = module.terraform_cloud_nrg_ccoe_governance_role.role_name
}

output "terraform_TFC_prod_role_name" {
  description = "The role name of the TerraformCloud Service Account Cross-Account role"
  value       = local.tfc_cross_account_prod_role
}

output "terraform_TFC_stage_role_name" {
  description = "The role name of the TerraformCloud Service Account Cross-Account role"
  value       = local.tfc_cross_account_stage_role
}
output "terraform_TFC_prelive_role_name" {
  description = "The role name of the TerraformCloud Service Account Cross-Account role"
  value       = local.tfc_cross_account_prelive_role
}
output "terraform_TFC_dev_role_name" {
  description = "The role name of the TerraformCloud Service Account Cross-Account role"
  value       = local.tfc_cross_account_dev_role
}