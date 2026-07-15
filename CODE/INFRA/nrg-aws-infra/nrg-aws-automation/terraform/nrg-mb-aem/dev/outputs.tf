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

output "dptx_www_cloudfront_distribution_id" {
  description = "The identifier for the DPTX www Cloudfront distribution"
  value       = module.nrg_aem_dptx_www_cloudfront.cloudfront_distribution_id
}

output "dptx_www_cloudfront_distribution_domain_name" {
  description = "The domain name corresponding to the DPTX www Cloudfront distribution"
  value       = module.nrg_aem_dptx_www_cloudfront.cloudfront_distribution_domain_name
}

output "dptx_content_cloudfront_distribution_id" {
  description = "The identifier for the DPTX content Cloudfront distribution"
  value       = module.nrg_aem_dptx_content_cloudfront.cloudfront_distribution_id
}

output "dptx_content_cloudfront_distribution_domain_name" {
  description = "The domain name corresponding to the DPTX content Cloudfront distribution"
  value       = module.nrg_aem_dptx_content_cloudfront.cloudfront_distribution_domain_name
}

output "nrgassets_cloudfront_distribution_id" {
  description = "The identifier for the nrgassets Cloudfront distribution"
  value       = module.nrg_aem_nrgassets_cloudfront.cloudfront_distribution_id
}

output "nrgassets_cloudfront_distribution_domain_name" {
  description = "The domain name corresponding to the nrgassets Cloudfront distribution"
  value       = module.nrg_aem_nrgassets_cloudfront.cloudfront_distribution_domain_name
}

output "cirro_content_cloudfront_distribution_id" {
  description = "The identifier for the cirro content Cloudfront distribution"
  value       = module.nrg_aem_cirro_content_cloudfront.cloudfront_distribution_id
}

output "xoom_content_cloudfront_distribution_id" {
  description = "The identifier for the xoom content Cloudfront distribution"
  value       = module.nrg_aem_xoom_content_cloudfront.cloudfront_distribution_id
}

output "mystream_content_cloudfront_distribution_id" {
  description = "The identifier for the mystream content Cloudfront distribution"
  value       = module.nrg_aem_mystream_content_cloudfront.cloudfront_distribution_id
}

####################
# S3 outputs
####################
output "s3_nrg_dev_digital_ops_assets_bucket_id" {
	description = "The name of the s3 bucket to store operational assets for MB Apps"
  value = aws_s3_bucket.nrg_dev_digital_ops_assets.id
}

output "s3_nrg_dev_logs_bucket_domain_name" {  
  description = "The domain name of the logs s3 bucket"
  value       = aws_s3_bucket.nrg_dev_aem_logs.bucket_domain_name
}