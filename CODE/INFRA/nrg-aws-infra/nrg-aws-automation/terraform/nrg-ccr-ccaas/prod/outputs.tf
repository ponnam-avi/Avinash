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

####################
# WAF ACL output
####################
output "waf_acl_arn" {
  description = "The ARN of the WAF WebACL"
  value       = module.nrg_ccr_prod_ccaas_api_gw_waf.waf_acl_arn
}

####################
# VPC Subnet outputs
####################
output "lambda_subnets" {
  description = "Map of OE App subnets availability zones with subnet ID"
  value       = data.terraform_remote_state.nrg_ccr_prod_infrastructure_workspace.outputs.lambda_subnets
}

####################
# S3 outputs
####################
output "s3_sam_bucket_id" {
  description = "The name of the s3 bucket to store serverless artifacts for the AWS account"
  value       = data.terraform_remote_state.nrg_ccr_prod_infrastructure_workspace.outputs.s3_sam_bucket_id
}