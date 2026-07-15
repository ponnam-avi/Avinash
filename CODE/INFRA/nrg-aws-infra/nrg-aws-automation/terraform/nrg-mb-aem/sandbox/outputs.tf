####################
# Cloudfront Distribution output
####################
output "nrgprotects_www_cloudfront_distribution_id" {
  description = "The identifier for the Nrgprotects www Cloudfront distribution"
  value       = module.nrg_aem_nrgprotects_www_cloudfront.cloudfront_distribution_id
}

output "nrgprotects_www_cloudfront_distribution_domain_name" {
  description = "The domain name corresponding to the Nrgprotects www Cloudfront distribution"
  value       = module.nrg_aem_nrgprotects_www_cloudfront.cloudfront_distribution_domain_name
}

output "nrgprotects_content_cloudfront_distribution_id" {
  description = "The identifier for the Nrgprotects content Cloudfront distribution"
  value       = module.nrg_aem_nrgprotects_content_cloudfront.cloudfront_distribution_id
}

output "nrgprotects_content_cloudfront_distribution_domain_name" {
  description = "The domain name corresponding to the Nrgprotects content Cloudfront distribution"
  value       = module.nrg_aem_nrgprotects_content_cloudfront.cloudfront_distribution_domain_name
}

output "nrgstormcenter_www_cloudfront_distribution_id" {
  description = "The identifier for the nrgstormcenter www Cloudfront distribution"
  value       = module.nrg_aem_nrgstormcenter_www_cloudfront.cloudfront_distribution_id
}

output "nrgstormcenter_www_cloudfront_distribution_domain_name" {
  description = "The domain name corresponding to the nrgstormcenter www Cloudfront distribution"
  value       = module.nrg_aem_nrgstormcenter_www_cloudfront.cloudfront_distribution_domain_name
}

output "nrgstormcenter_content_cloudfront_distribution_id" {
  description = "The identifier for the nrgstormcenter content Cloudfront distribution"
  value       = module.nrg_aem_nrgstormcenter_content_cloudfront.cloudfront_distribution_id
}

output "nrgstormcenter_content_cloudfront_distribution_domain_name" {
  description = "The domain name corresponding to the nrgstormcenter content Cloudfront distribution"
  value       = module.nrg_aem_nrgstormcenter_content_cloudfront.cloudfront_distribution_domain_name
}

output "microsites_www_cloudfront_distribution_domain_name" {
  description = "The domain name corresponding to the microsites www Cloudfront distribution"
  value       = module.nrg_aem_microsites_www_cloudfront.cloudfront_distribution_domain_name
}
####################
# S3 outputs
####################
output "s3_nrg_sandbox_digital_ops_assets_bucket_id" {
	description = "The name of the s3 bucket to store operational assets for MB Apps"
  value = aws_s3_bucket.nrg_sandbox_digital_ops_assets.id
}