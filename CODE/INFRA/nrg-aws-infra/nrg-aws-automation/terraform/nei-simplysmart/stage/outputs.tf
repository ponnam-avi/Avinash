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
  value       = module.simplysmart_lambda_execution_role_stage.role_arn
}

output "api_gw_cloudwatch_logging_role" {
  description = "The arn of the role to allow API Gatweway to enable CloudWatch logging"
  value       = module.nei_cloudwatch_role_stage.role_arn
}

# Note:
# Removing for Stage Environment as we are not using public API Gateway in Stage due to NRG Security requirement
# that no internet access to Stage environment until Silverline is implemented
# output "api_gateway_id" {
#   description = "The ID of the Rest API Gateway."
#   value       = module.nrg_nei_simplysmart_stage_api_gw.api_gw_id
# }

####################
# API Gateway outputs
####################
output "private_api_gateway_id" {
  description = "The ID of the Private Rest API Gateway."
  value       = aws_api_gateway_rest_api.nrg_nei_private_api_gw.id
}

# Note:
# Removing for Stage Environment as we are not using CloudFront Distributions in Stage due to NRG Security requirement
# that no internet access to Stage environment until Silverline is implemented
# output "cf_domain_name" {
#   description = "Domain name of CloudFront Distribution"
#   value       = module.nrg_nei_simplysmart_stage_cf.cf_domain_name
# }

# Note:
# Removing for Stage Environment as we are not using CloudFront Distributions in Stage due to NRG Security requirement
# that no internet access to Stage environment until Silverline is implemented
# output "cf_distribution_id" {
#   description = "The ID of the CloudFront Distribution"
#   value       = module.nrg_nei_simplysmart_stage_cf.cf_distribution_id
# }

# Note:
# Removing for Stage Environment as we are not using CloudFront Distributions in Stage due to NRG Security requirement
# that no internet access to Stage environment until Silverline is implemented
# output "s3_static_assets_bucket_id" {
#   description = "The name of the s3 bucket to store static assets for CloudFront"
#   value       = module.nrg_nei_simplysmart_stage_cf.s3_sam_bucket_id
# }

####################
# S3 outputs
####################
output "s3_www_static_assets_bucket_id" {
  description = "The name of the s3 bucket to store static assets for www site"
  value       = aws_s3_bucket.nrg_nei_stage_www.id
}

output "s3_admin_static_assets_bucket_id" {
  description = "The name of the s3 bucket to store static assets for admin site"
  value       = aws_s3_bucket.nrg_nei_stage_admin.id
}

output "s3_urjanet_bucket_id" {
  description = "The name of the s3 bucket to store files for the urjanet integration"
  value       = aws_s3_bucket.nrg_nei_stage_urjanet.id
}

output "s3_sam_bucket_id" {
  description = "The name of the s3 bucket to store serverless artifacts for the AWS account"
  value       = data.terraform_remote_state.nei_stage_infrastructure_workspace.outputs.s3_sam_bucket_id
}

####################
# VPC Security Group outputs
####################
output "app_security_group" {
  description = "The id of the App security group"
  value       = aws_security_group.simplysmart_app_sg.id
}

####################
# VPC Subnet outputs
####################
output "app_subnets" {
  description = "Map of OE App subnets availability zones with subnet ID"
  value       = data.terraform_remote_state.nei_stage_infrastructure_workspace.outputs.app_subnets
}

output "db_subnets" {
  description = "Map of OE App subnets availability zones with subnet ID"
  value       = data.terraform_remote_state.nei_stage_infrastructure_workspace.outputs.db_subnets
}

# Note:
# Removing for Stage Environment as we are not using CloudFront Distributions in Stage due to NRG Security requirement
# that no internet access to Stage environment until Silverline is implemented
# output "acm_domain_validation_options" {
#   description = "Domain name of certificate registered in ACM"
#   value       = aws_acm_certificate.nei_simplysmart_stage_cert.domain_validation_options
# }

####################
# Cognito outputs
####################
output "cognito_user_pool_id" {
  description = "The id of the Cognito user pool"
  value       = aws_cognito_user_pool.nei_stage_user_pool.id
}

output "cognito_user_pool_client_id" {
  description = "The id of the Cognito user pool client"
  value       = aws_cognito_user_pool_client.nei_stage_user_pool_client.id
}

####################
# RDS outputs
####################
output "rds_cluster_endpoint" {
  description = "The endpoint that you can use to connect to the RDS cluster. "
  value       = aws_rds_cluster.simplysmart_rds_cluster.endpoint
}

output "rds_proxy_endpoint" {
  description = "The endpoint that you can use to connect to the RDS proxy. "
  value       = aws_db_proxy.simplysmart_rds_proxy.endpoint
}

output "rds_db_secret_name" {
  description = "The name of RDS DB Secret in Secrets Manager. "
  value       = aws_secretsmanager_secret.simplysmart_db_creds_secret.name
}

####################
# VPC Endpoint outputs
####################
output "api_gw_vpc_endpoint_id" {
  description = "The id of the VPC Endpoint for the API Gateway"
  value       = aws_vpc_endpoint.nei_stage_private_api_gw.id
}
