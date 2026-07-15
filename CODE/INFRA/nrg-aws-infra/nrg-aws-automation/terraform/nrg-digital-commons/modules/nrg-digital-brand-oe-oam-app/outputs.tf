####################
# S3 outputs
####################
output "s3_sam_bucket_id" {
  description = "The name of the s3 bucket to store serverless artifacts for the AWS account"
  value       = one(module.sam-artifacts-s3[*].bucket_id)
}
output "s3_ops_bucket_id" {  
  description = "The name of the s3 bucket for digital ops"
  value       = one(module.digital_ops_assets_s3[*].bucket_id)
}
output "s3_logs_bucket_id" {  
  description = "The name of the s3 bucket for application logs"
  value       = one(module.logs_s3[*].bucket_id)
}
output "s3_logs_bucket_domain_name" {  
  description = "The name of the s3 bucket for application logs domain name"
  value       = one(module.logs_s3[*].bucket_domain_name)
}

output "s3_static_assets_ids" {  
  description = "The names of the s3 bucket for static assets"
  value       = values(module.app_static_assets_s3s)[*]["bucket_id"] 
}

output "s3_static_assets_ids_map" {
  description = "Map of static assets bucket_id by app key"
  value = {
    for name, m in module.app_static_assets_s3s :
    name => m.bucket_id
  }
}
 
output "s3_static_assets_bucket_regional_domain_names" {  
  description = "The names of the bucket regional domain name for static assets s3 buckets"
  value       = values(module.app_static_assets_s3s)[*]["bucket_regional_domain_name"] 
}

output "s3_static_assets_bucket_regional_domain_names_map" {
  description = "Map of static assets bucket regional domain name by app key"
  value = {
    for name, m in module.app_static_assets_s3s :
    name => m.bucket_regional_domain_name
  }
}
 
####################
# IAM Roles output
####################
output "app_lambda_execution_role_arn" {
  description = "The arn of the Lambda Runtime role used by the application"
  value       = module.app_lambda_execution_role.role_arn
}

output "app_lambda_deploy_role_arn" {
  description = "The arn of the Lambda Deploy role used by the application for deploying resources as part of the ADO pipeline"
  value       = module.app_lambda_deploy_role.role_arn
}

output "lambda_at_edge_execution_role_arn" {
  description = "The ARN of the Lambda@Edge execution role"
  value       = var.create_lambda_at_edge_execution_role ? module.lambda_at_edge_execution_role[0].role_arn : null
}

####################
# API Gateways output
####################
output "api_gateway_ids" {
  //value = module.app_api_gateways[*].id
  value = values(module.app_api_gateways)[*]["id"]
  description = "API Gateway IDs"
}
output "api_gateway_domain_names" {
  //value = module.app_api_gateways[*].domain_name
  value = values(module.app_api_gateways)[*]["domain_name"]
  description = "API Gateway Domain Names"
}
output "api_gateway_waf_acl_arn" {
  value = one(module.api_gw_waf[*].waf_acl_arn)
  description = "API Gateway WAF ACL Arn"
}

output "lae_add_security_headers_qualified_arns" {
  value = values(module.app_lae_add_security_headers)[*]["qualified_arn"]
  description = "Lambda at Edge qualified arn for lae_add_security_headers"
}

output "lae_maintenance_and_redirects_qualified_arns" {
  value = values(module.app_lae_maintenance_and_redirects)[*]["qualified_arn"]
  description = "Lambda at Edge qualified arn for lae_maintenance_and_redirects"
}

output "lae_index_rewrite_qualified_arns" {
  value = values(module.app_lae_index_rewrite)[*]["qualified_arn"]
  description = "Lambda at Edge qualified arn for lae_index_rewrite"
}
  
############
# Cognito Pool Details
############
output "cognito_user_pool_ids" {  
  value = values(module.app_cognito_pools)[*]["cognito_user_pool_id"]
  description = "Cognito User Pool IDs"
}

output "cognito_user_pool_arns" {  
  value = values(module.app_cognito_pools)[*]["cognito_user_pool_arn"]
  description = "Cognito User Pool ARNs"
}

output "cognito_user_pool_client_ids" {  
  value = values(module.app_cognito_pools)[*]["cognito_user_pool_client_id"]
  description = "Cognito User Pool Client IDs"
}

####################
# VPC Security Group outputs
####################
output "app_security_group_id" {
  description = "The id of the App security group"
  value       = one(aws_security_group.app_sg[*].id)
}

####################
# CloudFront outputs
####################
output "cloudfront_distribution_domain_names" {
  description = "Cloudfront distributions' domain names"
  //value       = module.app_cloudfronts[*].cloudfront_distribution_domain_name
  value = values(module.app_cloudfronts)[*]["cloudfront_distribution_domain_name"]
}

output "cloudfront_distribution_domain_names_map" {
 description = "Map of CloudFront distribution domain names by app key"
 value = {
   for name, m in module.app_cloudfronts :
   name => m.cloudfront_distribution_domain_name
 }
}

output "cloudfront_distribution_arns" {
  description = "Cloudfront distributions' arns"
  value = values(module.app_cloudfronts)[*]["cloudfront_distribution_arn"]
}

output "cloudfront_distribution_arns_map" {
  description = "Map of CloudFront distribution arns by app key"
  value = {
    for name, m in module.app_cloudfronts :
    name => m.cloudfront_distribution_arn
  }
} 

####################
# CloudWatch Log group ARN for gme apps
####################
output "app_cloudwatch_log_group_arn" {
  description = "CloudWatch Log group ARN"
  value       = aws_cloudwatch_log_group.app_cloudwatch_log_group.arn
}

####################
# WAF ACL output
####################
output "app_cloudfront_waf_acl_arn" {
  description = "The ARN of the WAF WebACL for Shop and Signup Gateway"
  value       = module.cloudfront_waf.waf_acl_arn
}

####################
# SNS output
####################
output "app_sns_topic_arn" {
  description = "The ARN of the SNS topics"
  value = values(module.sns_topics)[*]["topic_arn"]
}

####################
# VPC gateway Endpoint ids
####################
output "s3_vpc_gateway_endpoint_id" {
  description = "S3 vpc gateway endpoint id"
  value       = aws_vpc_endpoint.app_vpc_gateway_endpoints["s3"].id
}

output "app_cloudfront_oac_ids" {
  description = "The arn of the CloudFront distribution"
  value       = values(aws_cloudfront_origin_access_control.app_cloudfront_oacs)[*].id
}

output "admin_creds_secret_name" {
  description = "The name of the secret for Admin credentials in secrets manager"
  value       = aws_secretsmanager_secret.admin_creds.id
}

output "app_common_creds_secret_name" {
  description = "The name of the secret for Common Application credentials in secrets manager"
  value       = aws_secretsmanager_secret.app_common_creds[*].id
}

output "app_jwt_creds_secret_name" {
  description = "The name of the secret for Application JWT credentials in secrets manager"
  value       = aws_secretsmanager_secret.app_jwt_creds[*].id
}