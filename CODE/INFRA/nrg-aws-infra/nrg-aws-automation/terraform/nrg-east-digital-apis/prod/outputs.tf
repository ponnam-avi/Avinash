####################
# Project Name
####################
output "project_name" {
  description = "The name of the project, defined in locals"
  value       = local.project
}

####################
# API Gateways output
####################
output "public_api_gateway_ids" {
  value       = values(module.digital_public_api_gateways)[*]["id"]
  description = "Public API Gateway IDs"
}
output "public_api_gateway_domain_names" {
  value       = values(module.digital_public_api_gateways)[*]["domain_name"]
  description = "Public API Gateway Domain Names"
}

####################
# API Gateway outputs
####################
output "private_api_gateway_ids" {
  description = "Private API Gateway IDs"
  value       = values(aws_api_gateway_rest_api.digital_east_private_api_gateways)[*]["id"]
}

###################
# WAF ACL output
####################
output "api_gw_waf_acl_arn" {
  description = "The ARN of the WAF WebACL for API Gateway"
  value = length(module.api_gw_waf) > 0 ? one(module.api_gw_waf).waf_acl_arn : null
}


####################
# S3 outputs
####################

output "oe_api_sam_artifacts_folder_path" {
  description = "The name of OE API folder in SAM Artifacts bucket"
  value       = local.sam_bucket_oe_folder_path
}

output "oam_sam_artifacts_folder_path" {
  description = "The name of OAM folder in SAM Artifacts bucket"
  value       = local.sam_bucket_oam_folder_path
}

output "sam_bucket_digital_api_folder_path" {
  description = "The name of Digital API folder in SAM Artifacts bucket"
  value       = local.sam_bucket_digital_api_folder_path
}

output "s3_digital_api_auth_capture_id" {
  description = "The names of the s3 bucket for plan documents"
  value       = one(module.digital_api_auth_captures_s3[*].bucket_id)
}


####################
# ALB Outputs to be added later
####################



