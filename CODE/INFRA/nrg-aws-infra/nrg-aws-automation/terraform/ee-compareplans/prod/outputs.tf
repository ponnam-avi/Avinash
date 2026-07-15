####################
# Project Name
####################
output "project_name" {
  description = "The name of the project, defined in locals"
  value       = local.project
}

####################
# IAM Roles output
####################
output "lambda_runtime_execution_role" {
  description = "The arn of the EE compareplans API Lambda Runtime role used by the application"
  value       = module.compareplans_lambda_execution_role_prod.role_arn
}

output "lambda_deploy_role" {
  description = "The arn of the EE compareplans API Lambda Deploy role used in SAM Deployment by DeployAPICustomResource"
  value       = module.compareplans_lambda_deploy_role_prod.role_arn
}

output "api_gw_cloudwatch_logging_role" {
  description = "The arn of the role to allow API Gatweway to enable CloudWatch logging"
  value       = module.ee_cloudwatch_role_prod.role_arn
}

####################
# API Gateway output
####################
output "public_api_gateway_id" {
  description = "The ID of the Public Rest API Gateway."
  value       = aws_api_gateway_rest_api.ee_prod_compareplans_api_gw.id
}

output "public_api_gateway_custom_domain" {
  description = "The custom domain for the public API gateay"
  value       = aws_api_gateway_domain_name.ee_prod_compare_plans_api_gw_domain.domain_name
}


####################
# S3 output
####################
output "s3_sam_bucket_id" {
  description = "The name of the s3 bucket to store serverless artifacts for the AWS account"
  value       = data.terraform_remote_state.ee_prod_infrastructure_workspace.outputs.s3_sam_bucket_id
}

output "s3_compareplans_artifacts_bucket_id" {
  description = "The name of the s3 bucket to store Plan artifacts for EverythingEnergy"
  value       = aws_s3_bucket.ee_prod_compareplans_artifacts.id
}

####################
# Secrets Manager output
####################
output "ee_prod_compareplans_api_everythingenergy_com_ssl_cert_body_secret_arn" {
  description = "The name of the secret that stores the SSL Certificate Body for api.everythingenergy.com"
  value       = data.terraform_remote_state.nrg_shared_ssl_certs_workspace.outputs.ee_prod_compareplans_api_everythingenergy_com_ssl_cert_body_secret_arn
}

output "ee_prod_compareplans_api_everythingenergy_com_ssl_cert_chain_secret_arn" {
  description = "The name of the secret that stores the SSL Certificate Chain for api.everythingenergy.com"
  value       = data.terraform_remote_state.nrg_shared_ssl_certs_workspace.outputs.ee_prod_compareplans_api_everythingenergy_com_ssl_cert_chain_secret_arn
}

output "ee_prod_compareplans_api_everythingenergy_com_ssl_cert_private_key_secret_arn" {
  description = "The name of the secret that stores the SSL Certificate Private Key for api.everythingenergy.com"
  value       = data.terraform_remote_state.nrg_shared_ssl_certs_workspace.outputs.ee_prod_compareplans_api_everythingenergy_com_ssl_cert_private_key_secret_arn
}

####################
# WAF output
####################
output "waf_acl_arn_api_gw" {
  description = "The ARN of the WAF WebACL for the API Gateway"
  value       = module.ee_compareplans_waf_api_gw_prod.waf_acl_arn
}

####################
# VPC Security Group outputs
####################
output "app_security_group" {
  description = "The id of the App security group"
  value       = aws_security_group.compareplans_app_sg.id
}

####################
# VPC Subnet outputs
# 
# Note: from infrastructure workspace: infrastructure-ee-prod
####################
output "app_subnets" {
  description = "Map of OE App subnets availability zones with subnet ID"
  value       = data.terraform_remote_state.ee_prod_infrastructure_workspace.outputs.compareplans_app_subnets
}

####################
# VPC Endpoint outputs
####################
output "vpc_endpoint_api_gw" {
  description = "VPC Endpoint for the API Gateway"
  value       = aws_vpc_endpoint.ee_prod_compareplans_api_gw.id
}
