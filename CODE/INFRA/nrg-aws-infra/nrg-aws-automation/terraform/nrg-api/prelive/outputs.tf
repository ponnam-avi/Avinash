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
  description = "The arn of the NRG Brokerapi Lambda Runtime role used by the application"
  value       = module.brokerapi_lambda_execution_role_prelive.role_arn
}

output "api_gw_cloudwatch_logging_role" {
  description = "The arn of the role to allow API Gatweway to enable CloudWatch logging"
  value       = module.nrg_cloudwatch_role_prelive.role_arn
}

####################
# API Gateway output
####################
output "public_api_gateway_id" {
  description = "The ID of the Public Rest API Gateway."
  value       = aws_api_gateway_rest_api.nrg_prelive_brokerapi_api_gw.id
}

output "public_api_gateway_custom_domain" {
  description = "The custom domain for the public API gateay"
  value       = aws_api_gateway_domain_name.nrg_prelive_brokerapi_api_gw_domain.domain_name
}


####################
# VPC Subnet outputs
# 
# Note: from infrastructure workspace: infrastructure-nrg-prelive
####################
output "app_subnets" {
  description = "Map of OE App subnets availability zones with subnet ID"
  value       = data.terraform_remote_state.nrg_prelive_infrastructure_workspace.outputs.lambda_subnets
}

####################
# Cognito outputs
####################
output "cognito_user_pool_id" {
  description = "The id of the Cognito user pool"
  value       = aws_cognito_user_pool.nrg_prelive_user_pool.id
}

output "cognito_user_pool_client_id" {
  description = "The id of the Cognito user pool client"
  value       = aws_cognito_user_pool_client.nrg_prelive_user_pool_client.id
}

####################
# S3 SAM Output
####################
output "sam_bucket" {
  description = "The name of the s3 bucket to store serverless artifacts for the AWS account"
  value       = aws_s3_bucket.sam_bucket.id
}

####################
# WAF ACL output
####################
output "waf_acl_arn_api_gw" {
  description = "The ARN of the WAF WebACL"
  value       = module.brokerapi_waf_api_gw_prelive.waf_acl_arn
}