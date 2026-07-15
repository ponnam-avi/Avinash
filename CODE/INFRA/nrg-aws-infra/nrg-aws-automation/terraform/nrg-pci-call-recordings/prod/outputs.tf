####################
# S3 outputs
####################
output "s3_voxai_bucket_id" {
  description = "S3 bucket id for voxai "
  value       = module.call_recordings_archival_s3s["voxai"].bucket_id
}
output "s3_tpv_bucket_id" {
  description = "S3 bucket id for tpv"
  value       = module.call_recordings_archival_s3s["tpv"].bucket_id
}

output "s3_cxone_bucket_id" {
  description = "S3 bucket id for cxone"
  value       = module.call_recordings_archival_s3s["cxone"].bucket_id
}

output "s3_btverint_bucket_id" {
  description = "S3 bucket id for btverint"
  value       = module.call_recordings_archival_s3s["btverint"].bucket_id
}

output "s3_verint_bucket_id" {
  description = "S3 bucket id for verint"
  value       = module.call_recordings_archival_s3s["verint"].bucket_id
}

output "s3_calabrio_bucket_id" {
  description = "S3 bucket id for verint"
  value       = module.call_recordings_archival_s3s["calabrio"].bucket_id
}


output "s3_agr_bucket_id" {
  description = "S3 bucket id for agr"
  value       = module.call_recordings_archival_s3s["agr"].bucket_id
}

####################
# API Gateway outputs
####################
output "private_api_gateway_ids" {
  description = "Private API Gateway IDs"
  value       = values(aws_api_gateway_rest_api.call_retrieval_private_api_gateways)[*]["id"]
}

####################
# S3 outputs
####################
output "s3_call_retrieval_static_assests_id" {
  description = "The name of the s3 bucket for auth cpatures"
  value       = one(module.call_retrieval_static_assests_s3[*].bucket_id)
}
output "s3_digital_ops_assets_id" {
  description = "The names of the s3 bucket for ops assets"
  value       = local.s3_ops_bucket_name
}

output "s3_sam_artifacts_id" {
  description = "The names of the s3 bucket for SAM artifacts"
  value       = one(module.sam-artifacts-s3[*].bucket_id)
}

output "sam_bucket_call_retrieval_app_folder_path" {
  description = "The name of OE API folder in SAM Artifacts bucket"
  value       = local.sam_bucket_call_retrieval_app_folder_path
}

####################
# CloudFront outputs
####################
output "app_cloudfront_distribution_domain_name" {
  description = "The domain name of the CloudFront distribution"
  value       = module.app_cloudfronts.cloudfront_distribution_domain_name
}

output "app_cloudfront_distribution_id" {
  description = "The id of the CloudFront distribution"
  value       = module.app_cloudfronts.cloudfront_distribution_id
}

output "app_cloudfront_distribution_arn" {
  description = "The arn of the CloudFront distribution"
  value       = module.app_cloudfronts.cloudfront_distribution_arn
}

####################
# WAF ACL output
####################
output "call_retrieval_cloudfront_waf_acl_arn" {
  description = "The ARN of the WAF WebACL for NRG Call Retrieval App"
  value       = module.cloudfront_waf.waf_acl_arn
}

############
# Cognito Pool Details
############
output "cognito_user_pool_id" {
  value       = module.app_cognito_pools.cognito_user_pool_id
  description = "Cognito User Pool ID"
}

output "cognito_user_pool_arn" {
  value       = module.app_cognito_pools.cognito_user_pool_arn
  description = "Cognito User Pool ARN"
}

output "cognito_user_pool_client_id" {
  value       = module.app_cognito_pools.cognito_user_pool_client_id
  description = "Cognito User Pool Client ID"
}

############
# VPC Endpoint
############
output "nrg_pci_s3_vpc_endpoint" {
  value       = aws_vpc_endpoint.nrg_pci_prod_s3_vpc_endpoint.id
  description = "S3 VPC Endpoint"
}