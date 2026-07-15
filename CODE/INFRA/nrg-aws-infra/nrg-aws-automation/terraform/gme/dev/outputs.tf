####################
# S3 outputs
####################
output "s3_sam_bucket_id" {
  description = "The name of the s3 bucket to store serverless artifacts for the AWS account"
  value       = module.gme_application.s3_sam_bucket_id
}
output "s3_logs_bucket_id" {
  description = "The name of the s3 bucket for logs"
  value       = module.gme_application.s3_logs_bucket_id
}
output "s3_ops_bucket_id" {  
  description = "The name of the s3 bucket for digital ops"
  value       = module.gme_application.s3_ops_bucket_id
}

output "s3_account_static_assets_id" {
  description = "The name of the s3 bucket for account appliction assets"
  value       = length(module.gme_application.s3_static_assets_ids) > 0 ? module.gme_application.s3_static_assets_ids[0] : ""
}
output "s3_oam_static_assets_id" {
  description = "The name of the s3 bucket for oam appliction assets"
  value       = length(module.gme_application.s3_static_assets_ids) > 1 ? module.gme_application.s3_static_assets_ids[1] : ""
}
output "s3_shop_static_assets_id" {
  description = "The name of the s3 bucket for Shop appliction assets"
  value       = length(module.gme_application.s3_static_assets_ids) > 2 ? module.gme_application.s3_static_assets_ids[2] : ""
  
}
output "s3_signup_static_assets_id" {
  description = "The name of the s3 bucket for Signup appliction assets"
  value       = length(module.gme_application.s3_static_assets_ids) > 3 ? module.gme_application.s3_static_assets_ids[3] : ""
}

output "s3_signup_east_static_assets_id" {
  description = "The name of the s3 bucket for Signup appliction assets"
  value       = length(module.gme_application.s3_static_assets_ids) > 4 ? module.gme_application.s3_static_assets_ids[4] : ""
}

output "s3_signup_ga_static_assets_id" {
  description = "The name of the s3 bucket for ga appliction assets"
  value       = length(module.gme_application.s3_static_assets_ids) > 5 ? module.gme_application.s3_static_assets_ids[5] : ""
}

####################
# IAM Roles output
####################
output "lambda_runtime_execution_role" {
  description = "The arn of the OE Lambda Runtime role used by the application"
  value       = module.gme_application.app_lambda_execution_role_arn
}

output "lambda_deploy_execution_role" {
  description = "The arn of the OE Lambda Deploy role used by the application for deploying resources as part of the ADO pipeline"
  value       = module.gme_application.app_lambda_deploy_role_arn
}

####################
# API Gateway outputs
####################

output "account_public_api_gateway_id" {
  description = "The ID of the Public Rest API Gateway for account OAM APIs."
  value       = length(module.gme_application.api_gateway_ids) > 0 ? module.gme_application.api_gateway_ids[0] : ""
}

output "account_public_api_gateway_custom_domain" {
  description = "The custom domain for the public API Gateway account for OAM APIs."
  value       = length(module.gme_application.api_gateway_domain_names) > 0 ? module.gme_application.api_gateway_domain_names[0] : ""
}

output "oam_public_api_gateway_id" {
  description = "The ID of the Public Rest API Gateway for OAM APIs."
  value       = length(module.gme_application.api_gateway_ids) > 1 ? module.gme_application.api_gateway_ids[1] : ""
}

output "oam_public_api_gateway_custom_domain" {
  description = "The custom domain for the public API Gateway for OAM APIs."
  value       = length(module.gme_application.api_gateway_domain_names) > 1 ? module.gme_application.api_gateway_domain_names[1] : ""
}

output "ga_public_api_gateway_id" {
  description = "The ID of the Public Rest API Gateway for ga APIs."
  value       = length(module.gme_application.api_gateway_ids) > 2 ? module.gme_application.api_gateway_ids[2] : ""
}

output "ga_public_api_gateway_custom_domain" {
  description = "The custom domain for the public API Gateway for ga APIs."
  value       = length(module.gme_application.api_gateway_domain_names) > 2 ? module.gme_application.api_gateway_domain_names[2] : ""
}

output "oe_public_api_gateway_id" {
  description = "The ID of the Public Rest API Gateway for OE APIs."
  value       = length(module.gme_application.api_gateway_ids) > 3 ? module.gme_application.api_gateway_ids[3] : ""
}

output "oe_public_api_gateway_custom_domain" {
  description = "The custom domain for the public API Gateway for OE APIs."
  value       = length(module.gme_application.api_gateway_domain_names) > 3 ? module.gme_application.api_gateway_domain_names[3] : ""
}

####################
# WAF ACL output
####################
output "oe_api_gw_waf_acl_arn" {
  description = "The ARN of the WAF WebACL for Shop API Gateway"
  value       = module.gme_application.api_gateway_waf_acl_arn
}

output "oam_api_gw_waf_acl_arn" {
  description = "The ARN of the WAF WebACL for oam API Gateway"
  value       = module.gme_application.api_gateway_waf_acl_arn
}

output "account_api_gw_waf_acl_arn" {
  description = "The ARN of the WAF WebACL for account API Gateway"
  value       = module.gme_application.api_gateway_waf_acl_arn
}

output "ga_api_gw_waf_acl_arn" {
  description = "The ARN of the WAF WebACL for ga API Gateway"
  value       = module.gme_application.api_gateway_waf_acl_arn
}
####################
# VPC Security Group outputs
####################
output "app_security_group_id" {
  description = "The id of the App security group"
  value       = module.gme_application.app_security_group_id
}

####################
# VPC Subnet outputs
####################
/*output "app_subnets" {
  description = "Map of Application subnets availability zones with subnet ID"
  value       = data.terraform_remote_state.infrastructure_gme_dev.outputs.app_subnets
}

output "vpc_subnets" {
  description = "Map of Application subnets availability zones with subnet ID"
  value       = data.terraform_remote_state.infrastructure_gme_dev.outputs.vpc_endpoint_subnets
}*/

####################
# CloudFront outputs
####################
output "account_cloudfront_distribution_domain_name" {
  description = "The domain name of the account CloudFront distribution"
  value       = length(module.gme_application.cloudfront_distribution_domain_names) > 0 ? module.gme_application.cloudfront_distribution_domain_names[0] : ""
}

output "oam_cloudfront_distribution_domain_name" {
  description = "The domain name of the oam CloudFront distribution"
  value       = length(module.gme_application.cloudfront_distribution_domain_names) > 1 ? module.gme_application.cloudfront_distribution_domain_names[1] : ""
}

output "shop_cloudfront_distribution_domain_name" {
  description = "The domain name of the CloudFront distribution"
  value       = length(module.gme_application.cloudfront_distribution_domain_names) > 2 ? module.gme_application.cloudfront_distribution_domain_names[2] : ""
}

output "signup_cloudfront_distribution_domain_name" {
  description = "The domain name of the CloudFront distribution"
  value       = length(module.gme_application.cloudfront_distribution_domain_names) > 3 ? module.gme_application.cloudfront_distribution_domain_names[3] : ""
}

output "signup-east_cloudfront_distribution_domain_name" {
  description = "The domain name of the sign-up east CloudFront distribution"
  value       = length(module.gme_application.cloudfront_distribution_domain_names) > 4 ? module.gme_application.cloudfront_distribution_domain_names[4] : ""
}

output "signup_ga_cloudfront_distribution_domain_name" {
  description = "The domain name of the sign-up ga CloudFront distribution"
  value       = length(module.gme_application.cloudfront_distribution_domain_names) > 5 ? module.gme_application.cloudfront_distribution_domain_names[5] : ""
}
####################
# CloudWatch Log group ARN for gme apps
####################
output "gme_log_group_arn" {
  description = "CloudWatch Log group ARN"
  value       = module.gme_application.app_cloudwatch_log_group_arn
}

####################
# WAF ACL output
####################
output "gme_cloudfront_waf_acl_arn" {
  description = "The ARN of the WAF WebACL for Shop and Signup Gateway"
  value       = module.gme_application.app_cloudfront_waf_acl_arn
}
