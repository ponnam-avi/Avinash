####################
# S3 outputs
####################
output "s3_sam_bucket_id" {
  description = "The name of the s3 bucket to store serverless artifacts for the AWS account"
  value       = module.reliant_oam_sandbox_application.s3_sam_bucket_id
}
output "s3_logs_bucket_id" {
  description = "The name of the s3 bucket for logs"
  value       = module.reliant_oam_sandbox_application.s3_logs_bucket_id
}
output "s3_ops_bucket_id" {  
  description = "The name of the s3 bucket for digital ops"
  value       = module.reliant_oam_sandbox_application.s3_ops_bucket_id
}
output "s3_test_apps1_static_assets_id" {
  description = "The name of the s3 bucket for test app1 static assets"
  value       = try(module.reliant_oam_sandbox_application.s3_static_assets_ids_map["test-app1"], "")
}

output "s3_test_apps2_static_assets_id" {
  description = "The name of the s3 bucket for test app2 static assets"
  value       = try(module.reliant_oam_sandbox_application.s3_static_assets_ids_map["test-app2"], "")
}

output "s3_test_apps3_static_assets_id" {
  description = "The name of the s3 bucket for test app3 static assets"
  value       = try(module.reliant_oam_sandbox_application.s3_static_assets_ids_map["test-app3"], "")
}

output "s3_test_apps4_static_assets_id" {
  description = "The name of the s3 bucket for test app4 static assets"
  value       = try(module.reliant_oam_sandbox_application.s3_static_assets_ids_map["test-app4"], "")
}

###################
# API Gateway outputs
####################
output "public_api_gateway_id" {
  description = "The ID of the Public Rest API Gateway for test APIs."
  value       = length(module.reliant_oam_sandbox_application.api_gateway_ids) > 0 ? module.reliant_oam_sandbox_application.api_gateway_ids[0] : ""
}

output "public_api_gateway_custom_domain" {
  description = "The custom domain for the public API Gateway for test APIs."
  value       = length(module.reliant_oam_sandbox_application.api_gateway_domain_names) > 0 ? module.reliant_oam_sandbox_application.api_gateway_domain_names[0] : ""
}

####################
# WAF ACL output
####################
output "api_gw_waf_acl_arn" {
  description = "The ARN of the WAF WebACL for public API Gateway"
  value       = module.reliant_oam_sandbox_application.api_gateway_waf_acl_arn
}

####################
# CloudFront outputs
####################
output "test_app1_cloudfront_distribution_domain_name" {
  description = "The domain name of the CloudFront distribution for test app1"
  value       = try(module.reliant_oam_sandbox_application.cloudfront_distribution_domain_names_map["test-app1"], "")
}

####################
# CloudFront outputs
####################
output "test_app2_cloudfront_distribution_domain_name" {
  description = "The domain name of the CloudFront distribution for test app2"
  value       = try(module.reliant_oam_sandbox_application.cloudfront_distribution_domain_names_map["test-app2"], "")
}

####################
# CloudFront outputs
####################
output "test_app3_cloudfront_distribution_domain_name" {
  description = "The domain name of the CloudFront distribution for test app3"
  value       = try(module.reliant_oam_sandbox_application.cloudfront_distribution_domain_names_map["test-app3"], "")
}

####################
# CloudFront outputs
####################
output "test_app4_cloudfront_distribution_domain_name" {
  description = "The domain name of the CloudFront distribution for test app4"
  value       = try(module.reliant_oam_sandbox_application.cloudfront_distribution_domain_names_map["test-app4"], "")
}

####################
# CloudFront ARN outputs
####################
output "test_app1_cloudfront_distribution_arn" {
  description = "The ARN of the CloudFront distribution for test app1"
  value       = try(module.reliant_oam_sandbox_application.cloudfront_distribution_arns_map["test-app1"], "")
}

output "test_app2_cloudfront_distribution_arn" {
  description = "The ARN of the CloudFront distribution for test app2"
  value       = try(module.reliant_oam_sandbox_application.cloudfront_distribution_arns_map["test-app2"], "")
}

output "test_app3_cloudfront_distribution_arn" {
  description = "The ARN of the CloudFront distribution for test app3"
  value       = try(module.reliant_oam_sandbox_application.cloudfront_distribution_arns_map["test-app3"], "")
}

output "test_app4_cloudfront_distribution_arn" {
  description = "The ARN of the CloudFront distribution for test app4"
  value       = try(module.reliant_oam_sandbox_application.cloudfront_distribution_arns_map["test-app4"], "")
}