####################
# S3 outputs.
####################
output "s3_sam_bucket_id" {
  description = "The name of the s3 bucket to store serverless artifacts for the AWS account"
  value       = module.dptx_application.s3_sam_bucket_id
}
output "s3_logs_bucket_id" {
  description = "The name of the s3 bucket for logs"
  value       = module.dptx_application.s3_logs_bucket_id
}
output "s3_ops_bucket_id" {  
  description = "The name of the s3 bucket for digital ops"
  value       = module.dptx_application.s3_ops_bucket_id
}

output "s3_oam_static_assets_id" {
  description = "The name of the s3 bucket for OAM appliction assets"
  value       = length(module.dptx_application.s3_static_assets_ids) > 1 ? module.dptx_application.s3_static_assets_ids[0] : ""
}
output "s3_shop_static_assets_id" {
  description = "The name of the s3 bucket for Shop appliction assets"
  value       = length(module.dptx_application.s3_static_assets_ids) > 2 ? module.dptx_application.s3_static_assets_ids[1] : ""
  
}
output "s3_signup_tx_static_assets_id" {
  description = "The name of the s3 bucket for Signup appliction assets"
  value       = length(module.dptx_application.s3_static_assets_ids) > 3 ? module.dptx_application.s3_static_assets_ids[2] : ""
}

###########

output "s3_oam_static_assets_regional_domain_name" {
  description = "The name of the s3 bucket for OAM appliction assets"
  value       = length(module.dptx_application.s3_static_assets_bucket_regional_domain_names) > 1 ? module.dptx_application.s3_static_assets_bucket_regional_domain_names[0] : ""
}
output "s3_shop_static_assets_regional_domain_name" {
  description = "The name of the s3 bucket for Shop appliction assets"
  value       = length(module.dptx_application.s3_static_assets_bucket_regional_domain_names) > 2 ? module.dptx_application.s3_static_assets_bucket_regional_domain_names[1] : ""
  
}
output "s3_signup_tx_static_assets_regional_domain_name" {
  description = "The name of the s3 bucket for Signup appliction assets"
  value       = length(module.dptx_application.s3_static_assets_bucket_regional_domain_names) > 3 ? module.dptx_application.s3_static_assets_bucket_regional_domain_names[2] : ""
}

####################
# IAM Roles output
####################
output "lambda_runtime_execution_role" {
  description = "The arn of the OE Lambda Runtime role used by the application"
  value       = module.dptx_application.app_lambda_execution_role_arn
}

output "lambda_deploy_execution_role" {
  description = "The arn of the OE Lambda Deploy role used by the application for deploying resources as part of the ADO pipeline"
  value       = module.dptx_application.app_lambda_deploy_role_arn
}

####################
# API Gateway outputs
####################
output "oam_public_api_gateway_id" {
  description = "The ID of the Public Rest API Gateway for OAM APIs."
  value       = length(module.dptx_application.api_gateway_ids) > 0 ? module.dptx_application.api_gateway_ids[0] : ""
}

output "oam_public_api_gateway_custom_domain" {
  description = "The custom domain for the public API Gateway for OAM APIs."
  value       = length(module.dptx_application.api_gateway_domain_names) > 0 ? module.dptx_application.api_gateway_domain_names[0] : ""
}

output "oe_public_api_gateway_id" {
  description = "The ID of the Public Rest API Gateway for OE APIs."
  value       = length(module.dptx_application.api_gateway_ids) > 1 ? module.dptx_application.api_gateway_ids[1] : ""
}

output "oe_public_api_gateway_custom_domain" {
  description = "The custom domain for the public API Gateway for OE APIs."
  value       = length(module.dptx_application.api_gateway_domain_names) > 1 ? module.dptx_application.api_gateway_domain_names[1] : ""
}

####################
# WAF ACL output
####################
output "api_gw_waf_acl_arn" {
  description = "The ARN of the WAF WebACL for Shop API Gateway"
  value       = module.dptx_application.api_gateway_waf_acl_arn
}

####################
# VPC Security Group outputs
####################
output "app_security_group_id" {
  description = "The id of the App security group"
  value       = module.dptx_application.app_security_group_id
}

####################
# CloudFront outputs
####################
output "oam_cloudfront_distribution_domain_name" {
  description = "The domain name of the CloudFront distribution"
  value       = length(module.dptx_application.cloudfront_distribution_domain_names) > 1 ? module.dptx_application.cloudfront_distribution_domain_names[0] : ""
}
output "shop_site_domain_name_cloudfront_distribution_domain_name" {
  description = "The domain name of the CloudFront distribution"
  value       = length(module.dptx_application.cloudfront_distribution_domain_names) > 2 ? module.dptx_application.cloudfront_distribution_domain_names[1] : ""
}

output "signup_cloudfront_distribution_domain_name" {
  description = "The domain name of the CloudFront distribution"
  value       = length(module.dptx_application.cloudfront_distribution_domain_names) > 3 ? module.dptx_application.cloudfront_distribution_domain_names[2] : ""
}

output "oam_cloudfront_distribution_arn" {
  description = "The arn of the CloudFront distribution"
  value       = length(module.dptx_application.cloudfront_distribution_arns) > 1 ? module.dptx_application.cloudfront_distribution_arns[0] : ""
}
output "shop_cloudfront_distribution_arn" {
  description = "The arn of the CloudFront distribution"
  value       = length(module.dptx_application.cloudfront_distribution_arns) > 2 ? module.dptx_application.cloudfront_distribution_arns[1] : ""
}

output "signup_cloudfront_distribution_arn" {
  description = "The arn of the CloudFront distribution"
  value       = length(module.dptx_application.cloudfront_distribution_arns) > 3 ? module.dptx_application.cloudfront_distribution_arns[2] : ""
}

output "admin_creds_secret_name" {
  description = "The name of the secret for Admin credentials in secrets manager"
  value       = module.dptx_application.admin_creds_secret_name
}

output "app_jwt_creds_secret_name" {
  description = "The name of the secret for Application JWT credentials in secrets manager"
  value       = module.dptx_application.app_jwt_creds_secret_name
}

output "lae_add_security_headers_qualified_arns" {
  value = values(module.lae_add_security_headers)[*]["qualified_arn"]
  description = "Lambda at Edge qualified arn for lae_add_security_headers"
}

output "lae_maintenance_and_redirects_qualified_arns" {
  value = values(module.lae_maintenance_and_redirects)[*]["qualified_arn"]
  description = "Lambda at Edge qualified arn for lae_maintenance_and_redirects"
}

output "lae_index_rewrite_qualified_arns" {
  value = values(module.lae_index_rewrite)[*]["qualified_arn"]
  description = "Lambda at Edge qualified arn for lae_index_rewrite"
}

####################
# WAF outputs
####################
output "digital_cloudfront_wafv2_acl_arn" {
  value = module.digital_cloudfront_wafv2_acl.waf_acl_arn
  description = "Web ACL ARN for Digital CloudFronts"
}

output "digital_regional_wafv2_acl_arn" {
  value = module.digital_regional_wafv2_acl.waf_acl_arn
  description = "Web ACL ARN for Digital Regional resources"
}

####################
# SQS outputs
####################

   
output "forgot_username_queue_name" {
  value       = module.forgot-username-queue.queue_name
  description = "Name of the queue created"
}

output "forgot_username_queue_name_arn" {
  value       = module.forgot-username-queue.queue_arn
  description = "ARN of the queue created"
}

output "forgot_username_dlq_name_dlq_name" {
  value       = module.forgot-username-queue.dead_letter_queue_name
  description = "Name of the dead letter queue created"
}

output "forgot_username_dlq_name_dlq_arn" {
  value       = module.forgot-username-queue.dead_letter_queue_arn
  description = "ARN of the dead letter queue created"
}

output "forgot_username_queue_name_url" {
  value       = module.forgot-username-queue.queue_url
  description = "The URL for the created Amazon SQS queue"
}

output "forgot_username_dlq_name_dlq_url" {
  value       = module.forgot-username-queue.dead_letter_queue_url
  description = "The URL for the created Amazon SQS queue"
}

####################
# SNS outputs
####################
output "sns_topic_arns" {
  value       = module.dptx_application.app_sns_topic_arn
  description = "ARNs of all created SNS topics"
}

output "oam_ops_alerts_sns_topic_arn" {
  value       = length(module.dptx_application.app_sns_topic_arn) > 0 ? module.dptx_application.app_sns_topic_arn[0] : ""
  description = "ARN of the OAM Ops Alerts SNS topic"
}