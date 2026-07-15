####################
# Cloudfront Distribution output
####################
output "nrgassets_cloudfront_distribution_id" {
  description = "The identifier for the nrgassets Cloudfront distribution"
  value       = module.nrg_aem_nrgassets_cloudfront.cloudfront_distribution_id
}

output "nrgassets_cloudfront_distribution_domain_name" {
  description = "The domain name corresponding to the nrgassets Cloudfront distribution"
  value       = module.nrg_aem_nrgassets_cloudfront.cloudfront_distribution_domain_name
}
output "reliant_www_cloudfront_distribution_id" {
  description = "The identifier for the Reliant www Cloudfront distribution"
  value       = module.nrg_aem_reliant_www_cloudfront.cloudfront_distribution_id
}

output "reliant_www_cloudfront_distribution_domain_name" {
  description = "The domain name corresponding to the Reliant www Cloudfront distribution"
  value       = module.nrg_aem_reliant_www_cloudfront.cloudfront_distribution_domain_name
}

output "reliant_content_cloudfront_distribution_id" {
  description = "The identifier for the Reliant content Cloudfront distribution"
  value       = module.nrg_aem_reliant_content_cloudfront.cloudfront_distribution_id
}

output "reliant_content_cloudfront_distribution_domain_name" {
  description = "The domain name corresponding to the Reliant content Cloudfront distribution"
  value       = module.nrg_aem_reliant_content_cloudfront.cloudfront_distribution_domain_name
}

output "de_canada_www_cloudfront_distribution_id" {
  description = "The identifier for the DE Canada www Cloudfront distribution"
  value       = module.nrg_aem_de_canada_www_cloudfront.cloudfront_distribution_id
}

output "de_canada_www_cloudfront_distribution_domain_name" {
  description = "The domain name corresponding to the DE Canada www Cloudfront distribution"
  value       = module.nrg_aem_de_canada_www_cloudfront.cloudfront_distribution_domain_name
}

output "de_canada_content_cloudfront_distribution_id" {
  description = "The identifier for the DE Canada content Cloudfront distribution"
  value       = module.nrg_aem_de_canada_content_cloudfront.cloudfront_distribution_id
}

output "de_canada_content_cloudfront_distribution_domain_name" {
  description = "The domain name corresponding to the DE Canada content Cloudfront distribution"
  value       = module.nrg_aem_de_canada_content_cloudfront.cloudfront_distribution_domain_name
}

output "de_www_cloudfront_distribution_id" {
  description = "The identifier for the DE Texas www Cloudfront distribution"
  value       = module.nrg_aem_de_www_cloudfront.cloudfront_distribution_id
}

output "de_www_cloudfront_distribution_domain_name" {
  description = "The domain name corresponding to the DE Texas www Cloudfront distribution"
  value       = module.nrg_aem_de_www_cloudfront.cloudfront_distribution_domain_name
}

output "de_content_cloudfront_distribution_id" {
  description = "The identifier for the DE Texas content Cloudfront distribution"
  value       = module.nrg_aem_de_content_cloudfront.cloudfront_distribution_id
}

output "de_content_cloudfront_distribution_domain_name" {
  description = "The domain name corresponding to the DE Texas content Cloudfront distribution"
  value       = module.nrg_aem_de_content_cloudfront.cloudfront_distribution_domain_name
}

output "de_business_cloudfront_distribution_id" {
  description = "The identifier for the DE Texas content Cloudfront distribution"
  value       = module.nrg_aem_de_ca_business_cloudfront.cloudfront_distribution_id
}

output "de_business_cloudfront_distribution_domain_name" {
  description = "The domain name corresponding to the DE Texas content Cloudfront distribution"
  value       = module.nrg_aem_de_ca_business_cloudfront.cloudfront_distribution_domain_name
}


output "nrg_www_cloudfront_distribution_id" {
  description = "The identifier for the NRG www Cloudfront distribution"
  value       = module.nrg_aem_nrg_www_cloudfront.cloudfront_distribution_id
}

output "nrg_www_cloudfront_distribution_domain_name" {
  description = "The domain name corresponding to the NRG www Cloudfront distribution"
  value       = module.nrg_aem_nrg_www_cloudfront.cloudfront_distribution_domain_name
}

####################
# Output the AEM KMS Key used to share AEM AMIs with nrg-sandbox, nrg-stage, and nrg-prod
#
# Note: Only needed in nrg-aem-dev project
#
####################
output "aem_kms_arn" {
  description = "The shared KMS key arn for the encrypting shared AMIs"
  value       = aws_kms_key.nrg_dev_aem_kms_key.arn
}

####################
# S3 outputs
####################
output "s3_nrg_dev_digital_ops_assets_bucket_id" {
  description = "The name of the s3 bucket to store operational assets"
  value       = aws_s3_bucket.nrg_dev_digital_ops_assets.id
}