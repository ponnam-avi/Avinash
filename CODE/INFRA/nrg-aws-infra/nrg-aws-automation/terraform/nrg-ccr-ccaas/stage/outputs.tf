####################
# Project Name
####################
output "project_name" {
  description = "The name of the project, defined in locals"
  value       = local.project
}

####################
# API Gateway outputs
####################
output "public_api_gateway_id" {
  description = "The ID of the Public Rest API Gateway."
  value       = aws_api_gateway_rest_api.ccr_ccaas_api_gw.id
}

output "public_api_gateway_custom_domain" {
  description = "The custom domain for the public API gateay"
  value       = aws_api_gateway_domain_name.ccr_ccaas_api_gw_domain.domain_name
}

output "remittance_rest_api_gw_id" {
  description = "The ID of the Remittance Rest API Gateway."
  value       = module.pci_cloudfront_remittance.rest_api_gateway_ids["rest_api_gw_1"]
}

output "bank_remittance_rest_api_gw_id" {
  description = "The ID of the Bank Remittance Rest API Gateway."
  value       = module.pci_cloudfront_remittance_bank.rest_api_gateway_ids["rest_api_gw_1"]
}

output "card_remittance_rest_api_gw_id" {
  description = "The ID of the Card Remittance Rest API Gateway."
  value       = module.pci_cloudfront_remittance_card.rest_api_gateway_ids["rest_api_gw_1"]
}

output "remittance_http_api_gw_id" {
  description = "The ID of the Remittance HTTP API Gateway."
  value       = module.pci_cloudfront_remittance.http_api_gateway_ids["http_api_gw_1"]
}

output "bank_remittance_http_api_gw_id" {
  description = "The ID of the Bank Remittance HTTP API Gateway."
  value       = module.pci_cloudfront_remittance_bank.http_api_gateway_ids["http_api_gw_1"]
}

output "card_remittance_http_api_gw_id" {
  description = "The ID of the Card Remittance HTTP API Gateway."
  value       = module.pci_cloudfront_remittance_card.http_api_gateway_ids["http_api_gw_1"]
}

####################
# WAF ACL output
####################
output "waf_acl_arn" {
  description = "The ARN of the WAF WebACL"
  value       = module.nrg_ccr_stage_ccaas_api_gw_waf.waf_acl_arn
}

output "remittance_waf_acl_arn" {
  description = "The ARN of the Remittance WAF WebACL"
  value       = module.remittance_cloudfront_waf.waf_acl_arn
}

####################
# VPC Subnet outputs
####################
output "lambda_subnets" {
  description = "Map of OE App subnets availability zones with subnet ID"
  value       = data.terraform_remote_state.nrg_ccr_stage_infrastructure_workspace.outputs.lambda_subnets
}

####################
# S3 outputs
####################
output "s3_sam_bucket_id" {
  description = "The name of the s3 bucket to store serverless artifacts for the AWS account"
  value       = data.terraform_remote_state.nrg_ccr_stage_infrastructure_workspace.outputs.s3_sam_bucket_id
}

output "s3_pci_remittance_sam_artifacts_folder" {
  description = "The folder in the S3 bucket for PCI Remittance SAM artifacts"
  value       = local.pci_remittance_sam_artifacts_folder_stage
}

output "s3_pci_remittance_bank_sam_artifacts_folder" {
  description = "The folder in the S3 bucket for PCI Remittance Bank SAM artifacts"
  value       = local.pci_remittance_bank_sam_artifacts_folder_stage
}

output "s3_pci_remittance_card_sam_artifacts_folder" {
  description = "The folder in the S3 bucket for PCI Remittance Card SAM artifacts"
  value       = local.pci_remittance_card_sam_artifacts_folder_stage
}

output "s3_pci_remittance_app_bucket_id" {
  description = "The names of the s3 bucket for pci remittance app"
  value       = try(module.pci_cloudfront_remittance.s3_bucket_ids["app_bucket"], "")
}

output "s3_pci_remittance_bank_app_bucket_id" { 
  description = "The names of the s3 bucket for pci remittance bank app"
  value       = try(module.pci_cloudfront_remittance_bank.s3_bucket_ids["app_bucket"], "")
}

output "s3_pci_remittance_card_app_bucket_id" {
  description = "The names of the s3 bucket for pci remittance card app"
  value       = try(module.pci_cloudfront_remittance_card.s3_bucket_ids["app_bucket"], "")
}

output "s3_ops_assets_bucket_id" {
  description = "The names of the s3 bucket for ops assets"
  value       = one(module.digital_ops_assets_s3[*].bucket_id)
}