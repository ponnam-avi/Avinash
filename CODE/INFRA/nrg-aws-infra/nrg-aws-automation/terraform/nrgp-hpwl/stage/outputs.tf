####################
# Project Name
####################
output "project_name" {
  description = "The name of the project, defined in locals"
  value       = local.project
}

####################
# S3 outputs
####################
output "s3_static_assets_bucket_id" {
  description = "The name of the s3 bucket to store static assets for www site"
  value       = aws_s3_bucket.homeprotection_stage_nrgp_hwpl_s3_static_assets.id
}

output "s3_sam_bucket_id" {
  description = "The name of the s3 bucket to store serverless artifacts for the AWS account"
  value       = data.terraform_remote_state.infrastructure_homeprotection_stage.outputs.s3_sam_bucket_id
}

####################
# VPC Security Group outputs
####################
output "lambda_security_group" {
  description = "The id of the Lambda security group"
  value       = aws_security_group.homeprotection_stage_nrgp_hpwl_lambda_sg.id
}

####################
# VPC Subnet outputs
####################
output "lambda_subnets" {
  description = "Map of Lambda subnets availability zones with subnet ID"
  value       = data.terraform_remote_state.infrastructure_homeprotection_stage.outputs.nrgp_hpwl_lambda_subnets
}

####################
# VPC endpoint outputs
####################
output "vpc_endpoint_s3" {
  description = "VPC endpoint ID for the S3 service"
  value       = aws_vpc_endpoint.homeprotection_stage_s3.id
}

output "vpc_endpoint_api" {
  description = "VPC endpoint ID for the API Gateway"
  value       = aws_vpc_endpoint.homeprotection_stage_api_gateway.id
}

####################
# Cognito outputs
####################
output "cognito_user_pool_id" {
  description = "The id of the Cognito user pool"
  value       = aws_cognito_user_pool.homeprotection_stage_nrgp_hpwl_user_pool.id
}

output "cognito_user_pool_client_id" {
  description = "The id of the Cognito user pool client"
  value       = aws_cognito_user_pool_client.homeprotection_stage_nrgp_hpwl_user_pool_client.id
}

####################
# Redis outputs
####################
output "redis_endpoint_address" {
  description = "Host name of the customer cache Redis node"
  value       = aws_elasticache_cluster.homeprotection_stage_nrgp_hpwl_redis.cache_nodes[0].address
}

output "redis_endpoint_port" {
  description = "Port number of the customer cache Redis node"
  value       = aws_elasticache_cluster.homeprotection_stage_nrgp_hpwl_redis.cache_nodes[0].port
}

####################
# IAM Roles outputs
####################
output "lambda_deploy_role_arn" {
  description = "Service account for executing serverless SAW template deployments"
  value       = module.homeprotection_stage_nrgp_hpwl_lambda_deploy_role.role_arn
}

output "lambda_execution_role_arn" {
  description = "IAM execution role for the Lambda runtime"
  value       = module.homeprotection_stage_nrgp_hpwl_lambda_execution_role.role_arn
}

####################
# API Gateway ID
####################
output "api_gateway_id" {
  description = "The ID of the Rest API Gateway."
  value       = aws_api_gateway_rest_api.homeprotection_stage_nrgp_hpwl_api.id
}

####################
# CloudWatch Log group ARN for payment consent records
####################
output "payment_consent_log_group_arn" {
  description = "Payment consent CloudWatch Log group ARN"
  value       = aws_cloudwatch_log_group.nrgp_hpwl_payment_consent_log_group.arn
}
