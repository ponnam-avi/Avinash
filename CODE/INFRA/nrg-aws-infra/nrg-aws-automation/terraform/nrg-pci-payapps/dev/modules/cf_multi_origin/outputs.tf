####################
# API Gateways output
####################
output "api_gateway_ids" {
  //value = module.digital_api_gateways[*].id
  value = values(module.digital_api_gateways)[*]["id"]
  description = "API Gateway IDs"
}
output "api_gateway_domain_names" {
  //value = module.digital_api_gateways[*].domain_name
  value = values(module.digital_api_gateways)[*]["domain_name"]
  description = "API Gateway Domain Names"
}

####################
# CloudFront outputs
####################
output "cloudfront_distribution_id" {
  value = module.digital_multi_origin_cloudfront.cloudfront_distribution_id
}
output "cloudfront_distribution_arn" {
  value = module.digital_multi_origin_cloudfront.cloudfront_distribution_arn
}
output "cloudfront_distribution_domain_name" {
  value = module.digital_multi_origin_cloudfront.cloudfront_distribution_domain_name
}

output "s3_module_keys" {
  value = keys(module.digital_app_buckets_s3)
}