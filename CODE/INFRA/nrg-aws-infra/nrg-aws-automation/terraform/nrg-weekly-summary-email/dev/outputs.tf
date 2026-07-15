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
  description = "The arn of the NEI Simplysmart Lambda Runtime role used by the application"
  value       = module.wse_lambda_execution_role_dev.role_arn
}

output "api_gw_cloudwatch_logging_role" {
  description = "The arn of the role to allow API Gatweway to enable CloudWatch logging"
  value       = module.nrg_cloudwatch_role_dev.role_arn
}

####################
# API Gateway output
####################
output "public_api_gateway_id" {
  description = "The ID of the Public Rest API Gateway."
  value       = aws_api_gateway_rest_api.nrg_dev_wse_api_gw.id
}

output "public_api_gateway_custom_domain" {
  description = "The custom domain for the public API gateay"
  value       = aws_api_gateway_domain_name.nrg_dev_wse_api_gw_domain.domain_name
}

####################
# API Gateway output
####################
output "waf_acl_arn_api_gw" {
  description = "The ARN of the WAF WebACL for the API Gateway"
  value = module.nrg_wse_waf_api_gw_dev.waf_acl_arn
}

####################
# S3 outputs
####################
output "s3_sam_bucket_id" {
  description = "The name of the s3 bucket to store serverless artifacts for the AWS account"
  value       = data.terraform_remote_state.nrg_dev_infrastructure_workspace.outputs.s3_sam_bucket_id
}

####################
# VPC Security Group outputs
####################
output "app_security_group" {
  description = "The id of the App security group"
  value       = aws_security_group.wse_app_sg.id
}

####################
# VPC Subnet outputs
# 
# Note: from infrastructure workspace: infrastructure-nrg-dev
####################
output "app_subnets" {
  description = "Map of OE App subnets availability zones with subnet ID"
  value       = data.terraform_remote_state.nrg_dev_infrastructure_workspace.outputs.wse_app_subnets
}

####################
# VPC Endpoint outputs
####################
output "vpc_endpoint_api_gw" {
  description = "VPC Endpoint for the API Gateway"
  value       = aws_vpc_endpoint.nrg_dev_private_api_gw.id
}
output "api_gw_vpc_endpoint_subnet_ids" {
  description = "VPC Endpoint Subnet IDs"
  value       = aws_vpc_endpoint.nrg_dev_private_api_gw.subnet_ids
}
output "api_gw_vpc_endpoint_network_interface_ids" {
  description = "VPC Endpoint Network Interface IDs"
  value       = aws_vpc_endpoint.nrg_dev_private_api_gw.network_interface_ids
}
