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
  description = "The arn of the CNI BusinessAPI Lambda Runtime role used by the application"
  value       = module.businessapi_lambda_execution_role_stage.role_arn
}

output "api_gw_cloudwatch_logging_role" {
  description = "The arn of the role to allow API Gatweway to enable CloudWatch logging"
  value       = module.cni_cloudwatch_role_stage.role_arn
}

####################
# API Gateway output
####################
output "public_api_gateway_id" {
  description = "The ID of the Public Rest API Gateway."
  value       = aws_api_gateway_rest_api.cni_stage_businessapi_api_gw.id
}

output "public_api_enrollment_gateway_id" {
  description = "The ID of the Public Rest API Gateway."
  value       = aws_api_gateway_rest_api.nrg_stage_enroll_api_gw.id
}

output "public_api_gateway_custom_domain" {
  description = "The custom domain for the public API gateay"
  value       = aws_api_gateway_domain_name.cni_stage_businessapi_api_gw_domain.domain_name
}

output "public_api_gateway_custom_domain_enrollment" {
  description = "The custom domain for the public API gateay"
  value       = aws_api_gateway_domain_name.nrg_stage_enroll_api_gw_domain.domain_name
}

####################
# S3 SAM Output
####################
output "s3_sam_bucket_id" {
  description = "The name of the s3 bucket to store serverless artifacts for the AWS account"
  value       = data.terraform_remote_state.cni_stage_infrastructure_workspace.outputs.s3_sam_bucket_id
}

####################
# WAF ACL output
####################
output "waf_acl_arn" {
  description = "The ARN of the WAF WebACL"
  value       = module.cni_businessapi_waf_stage.waf_acl_arn
}

output "waf_acl_arn_api_gw" {
  description = "The ARN of the WAF WebACL"
  value       = module.cni_businessapi_waf_api_gw_stage.waf_acl_arn
}

####################
# VPC Security Group outputs
####################
output "app_security_group" {
  description = "The id of the App security group"
  value       = aws_security_group.businessapi_app_sg.id
}

####################
# VPC Subnet outputs
# 
# Note: from infrastructure workspace: infrastructure-cni-stage
####################
output "app_subnets" {
  description = "Map of OE App subnets availability zones with subnet ID"
  value       = data.terraform_remote_state.cni_stage_infrastructure_workspace.outputs.businessapi_app_subnets
}

####################
# Cognito outputs
####################
output "cognito_user_pool_id" {
  description = "The id of the Cognito user pool"
  value       = aws_cognito_user_pool.cni_stage_user_pool.id
}

output "cognito_user_pool_client_id" {
  description = "The id of the Cognito user pool client"
  value       = aws_cognito_user_pool_client.cni_stage_user_pool_client.id
}

####################
# VPC Endpoint outputs
####################
output "vpc_endpoint_api_gw" {
  description = "VPC Endpoint for the API Gateway"
  value       = aws_vpc_endpoint.cni_stage_businessapi_api_gw.id
}
