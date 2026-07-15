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
  description = "The arn of the OE Lambda Runtime role used by the application"
  value       = module.oe_lambda_execution_role_prelive.role_arn
}

####################
# API Gateway outputs
####################

output "public_api_gateway_id" {
  description = "The ID of the Public Rest API Gateway."
  value       = aws_api_gateway_rest_api.reliant_prelive_oe_api_gw.id
}

output "public_api_gateway_custom_domain" {
  description = "The custom domain for the public API gateay"
  value       = aws_api_gateway_domain_name.reliant_prelive_api_reliant_com_gw_domain.domain_name
}

####################
# WAF ACL output
####################
output "waf_acl_arn" {
  description = "The ARN of the WAF WebACL"
  value       = data.terraform_remote_state.reliant_prelive_workspace.outputs.digital_regional_wafv2_acl_arn
}

####################
# CloudFront outputs
####################

output "shop_reliant_cloudfront_distribution_domain_name" {
  description = "The domain name of the CloudFront distribution"
  value       = module.nrg_shop_reliant_cloudfront.cloudfront_distribution_domain_name
}

output "shop_reliant_cloudfront_distribution_id" {
  description = "The identifier for the reliant shop Cloudfront distribution"
  value       = module.nrg_shop_reliant_cloudfront.cloudfront_distribution_id
}

output "cloudfront_distribution_domain_name" {
  description = "The domain name of the CloudFront distribution"
  value       = module.nrg_reliant_oe_cloudfront.cloudfront_distribution_domain_name
}

output "reliant_oe_cloudfront_distribution_id" {
  description = "The identifier for the reliant oe Cloudfront distribution"
  value       = module.nrg_reliant_oe_cloudfront.cloudfront_distribution_id
}

####################
# S3 outputs
####################
output "s3_www_static_assets_bucket_id" {
  description = "The name of the s3 bucket to store static assets for www site"
  value       = aws_s3_bucket.reliant_prelive_static_assets.id
}

output "s3_oe_artifacts_bucket_id" {
  description = "The name of the s3 bucket to store OE artifacts from the enrollment process"
  value       = aws_s3_bucket.reliant_prelive_oe_artifacts.id
}

output "s3_www_shop_static_assets_bucket_id" {
  description = "The name of the s3 bucket to store static assets for shop.reliant site"
  value       = aws_s3_bucket.shop_reliant_prelive_static_assets.id
}
####################
# VPC Security Group outputs
####################
output "app_security_group" {
  description = "The id of the App security group"
  value       = aws_security_group.oe_app_sg.id
}

####################
# VPC Subnet outputs
####################
output "oe_app_subnets" {
  description = "Map of OE App subnets availability zones with subnet ID"
  value       = data.terraform_remote_state.reliant_prelive_infrastructure_workspace.outputs.oe_app_subnets
}

output "oe_web_subnets" {
  description = "Map of OE Web subnets availability zones with subnet ID"
  value       = data.terraform_remote_state.reliant_prelive_infrastructure_workspace.outputs.oe_web_subnets
}

# Note:
# Removing for Prelive Environment as we are not using CloudFront Distributions in Prelive due to NRG Security requirement
# that no internet access to Prelive environment until Silverline is implemented
# output "acm_domain_validation_options_cloudfront" {
#   description = "Domain name of certificate registered in ACM for CloudFront distribution"
#   value       = aws_acm_certificate.relient_oe_prelive_cf_cert.domain_validation_options
# }

# Note:
# Removing for Prelive Environment as we are not using CloudFront Distributions in Prelive due to NRG Security requirement
# that no internet access to Prelive environment until Silverline is implemented
# output "acm_domain_validation_options_api_gw" {
#   description = "Domain name of certificate registered in ACM for API Gateway"
#   value       = aws_acm_certificate.relient_oe_prelive_api_cert.domain_validation_options
# }

####################
# ACM DNS Validation outputs
####################
output "acm_domain_validation_options_www" {
  description = "DNS validation options for certificate registered in ACM for WWW"
  value       = aws_acm_certificate.reliant_oe_prelive_cf_www_cert.domain_validation_options
}

output "acm_domain_validation_options_api" {
  description = "DNS validation options for certificate registered in ACM for API"
  value       = aws_acm_certificate.reliant_oe_prelive_api_gw_cert.domain_validation_options
}

output "acm_domain_validation_options_shop_reliant_www" {
  description = "DNS validation options for certificate registered in ACM for Shop Reliant WWW"
  value       = aws_acm_certificate.nrg_reliant_shop_prelive.domain_validation_options
}
