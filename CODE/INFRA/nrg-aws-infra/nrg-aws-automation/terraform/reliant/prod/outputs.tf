####################
# S3 outputs.
####################
output "s3_sam_bucket_id" {
  description = "The name of the s3 bucket to store serverless artifacts for the AWS account"
  value       = module.reliant_application.s3_sam_bucket_id
}

output "s3_logs_bucket_id" {
  description = "The name of the s3 bucket for logs"
  value       = module.reliant_application.s3_logs_bucket_id
}

output "s3_ops_bucket_id" {  
  description = "The name of the s3 bucket for digital ops"
  value       = module.reliant_application.s3_ops_bucket_id
}

output "s3_oam_static_assets_id" {
  description = "The name of the s3 bucket for OAM appliction assets"
  value       = length(module.reliant_application.s3_static_assets_ids) > 1 ? module.reliant_application.s3_static_assets_ids[1] : ""
}

###########

output "s3_oam_static_assets_regional_domain_name" {
  description = "The name of the s3 bucket for OAM appliction assets"
  value       = length(module.reliant_application.s3_static_assets_bucket_regional_domain_names) > 1 ? module.reliant_application.s3_static_assets_bucket_regional_domain_names[1] : ""
}


####################
# IAM Roles output
####################
output "lambda_runtime_execution_role" {
  description = "The arn of the OE Lambda Runtime role used by the application"
  value       = module.reliant_application.app_lambda_execution_role_arn
}

output "lambda_deploy_execution_role" {
  description = "The arn of the OE Lambda Deploy role used by the application for deploying resources as part of the ADO pipeline"
  value       = module.reliant_application.app_lambda_deploy_role_arn
}

output "lambda_at_edge_execution_role_arn" {
  description = "The arn of the OAM Lambda edge Runtime role used by the application"
  value = module.reliant_application.lambda_at_edge_execution_role_arn
}


####################
# API Gateway outputs
####################
output "oam_public_api_gateway_id" {
  description = "The ID of the Public Rest API Gateway for OAM APIs."
  value       = length(module.reliant_application.api_gateway_ids) > 0 ? module.reliant_application.api_gateway_ids[0] : ""
}

output "oam_public_api_gateway_custom_domain" {
  description = "The custom domain for the public API Gateway for OAM APIs."
  value       = length(module.reliant_application.api_gateway_domain_names) > 0 ? module.reliant_application.api_gateway_domain_names[0] : ""
}

####################
# WAF ACL output
####################
output "api_gw_waf_acl_arn" {
  description = "The ARN of the WAF WebACL for Shop API Gateway"
  value       = module.reliant_application.api_gateway_waf_acl_arn
}

####################
# VPC Security Group outputs
####################
output "app_security_group_id" {
  description = "The id of the App security group"
  value       = module.reliant_application.app_security_group_id
}

####################
# CloudFront outputs
####################
output "oam_cloudfront_distribution_domain_name" {
  description = "The domain name of the CloudFront distribution"
  value       = length(module.reliant_application.cloudfront_distribution_domain_names) > 1 ? module.reliant_application.cloudfront_distribution_domain_names[1] : ""
}

output "oam_cloudfront_distribution_arn" {
  description = "The arn of the CloudFront distribution"
  value       = length(module.reliant_application.cloudfront_distribution_arns) > 1 ? module.reliant_application.cloudfront_distribution_arns[1] : ""
}

output "admin_creds_secret_name" {
  description = "The name of the secret for Admin credentials in secrets manager"
  value       = module.reliant_application.admin_creds_secret_name
}

####################
# VPC Endpoint Output
####################
output "s3_gateway_vpcendpoint" {
    description = "S3 endpoint for reliant-prod account "
    value       = module.reliant_application.s3_vpc_gateway_endpoint_id
}

##################
# ACL arn Output
##################
output "digital_cloudfront_wafv2_acl_arn" {
  value       = module.digital_cloudfront_wafv2_acl.waf_acl_arn
  description = "Web ACL ARN for Digital CloudFronts"
}

output "digital_regional_wafv2_acl_arn" {
  value       = module.digital_regional_wafv2_acl.waf_acl_arn
  description = "Web ACL ARN for Digital Regional resources"
}
