####################
# ALB Outputs
####################
# output "nrg_spec_alb_arn" {
#   value = aws_lb.pci_stage.arn
# }
# output "nrg_spec_alb_domain" {
#   value = aws_lb.pci_stage.dns_name
# }

####################
# API Gateways output
####################
output "external_public_api_gateway_ids" {
  value       = values(module.external_digital_public_api_gateways)[*]["id"]
  description = "Public API Gateway IDs"
}
output "external_public_api_gateway_domain_names" {
  value       = values(module.external_digital_public_api_gateways)[*]["domain_name"]
  description = "Public API Gateway Domain Names"
}

output "internal_public_api_gateway_ids" {
  value       = values(module.internal_digital_public_api_gateways)[*]["id"]
  description = "Public API Gateway IDs"
}
output "internal_public_api_gateway_domain_names" {
  value       = values(module.internal_digital_public_api_gateways)[*]["domain_name"]
  description = "Public API Gateway Domain Names"
}

####################
# S3 outputs
####################

output "paycc_sam_artifacts_folder_path" {
  description = "The name of OE API folder in SAM Artifacts bucket"
  value       = local.sam_bucket_pci_payapps_folder_path
}

output "s3_paycc_internal_static_assets_bucket_id" {
  description = "The names of the s3 bucket for static assets"
  value       = one(module.paycc_internal_static_assets_s3[*].bucket_id)
}

output "s3_paycc_external_static_assets_bucket_id" {
  description = "The names of the s3 bucket for static assets"
  value       = one(module.paycc_external_static_assets_s3[*].bucket_id)
}

output "s3_logs_bucket_id" {
  description = "The name of the s3 bucket for Cloudfront logs"
  value       = module.digital_logs_s3.bucket_id
}

output "s3_digital_ops_assets_bucket_id" {
  description = "The name of the s3 bucket to store operational assets"
  value       = module.digital_ops_assets_s3.bucket_id
}

output "s3_digital_ops_assets_bucket_arn" {
  description = "The ARN of the s3 bucket to store operational assets"
  value       = module.digital_ops_assets_s3.arn
}

output "s3_digital_ops_assets_bucket_domain_name" {
  description = "The Domain Name of the s3 bucket to store operational assets"
  value       = module.digital_ops_assets_s3.bucket_regional_domain_name
}


####################
# WAF ACL output
####################
output "cf_waf_acl_arn" {
  description = "The ARN of the PAYCC CLOUDFRONT WAF WebACL"
  value       = module.cloudfront_waf.waf_acl_arn
}

output "api_gw_waf_acl_arn" {
  description = "The ARN of the PAYCC API GATEWAY WAF WebACL"
  value       = module.api_gw_waf.waf_acl_arn
}

####################
# Security Group outputs
####################
output "app_security_group" {
  description = "The id of the App security group"
  value       = aws_security_group.paycc_app_sg.id
}

####################
# CloudFront outputs
####################
output "paycc_cloudfront_distribution_domain_name" {
  description = "The domain name of the CloudFront distribution"
  value       = module.paycc_cloudfront.cloudfront_distribution_domain_name
}

output "pay_ccr_cloudfront_distribution_domain_name" {
  description = "The domain name of the CloudFront distribution"
  value       = module.pay_ccr_cloudfront.cloudfront_distribution_domain_name
}