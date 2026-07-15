####################
# Cloudfront Distribution output
####################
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

output "reliant_prelive_www_cloudfront_distribution_id" {
  description = "The identifier for the Reliant prelive-www Cloudfront distribution"
  value       = module.nrg_aem_reliant_prelive_www_cloudfront.cloudfront_distribution_id
}

output "reliant_prelive-www_cloudfront_distribution_domain_name" {
  description = "The domain name corresponding to the Reliant prelive-www Cloudfront distribution"
  value       = module.nrg_aem_reliant_prelive_www_cloudfront.cloudfront_distribution_domain_name
}

output "reliant_prelive_content_cloudfront_distribution_id" {
  description = "The identifier for the Reliant prelive-content Cloudfront distribution"
  value       = module.nrg_aem_reliant_prelive_content_cloudfront.cloudfront_distribution_id
}

output "reliant_prelive_content_cloudfront_distribution_domain_name" {
  description = "The domain name corresponding to the Reliant prelive-content Cloudfront distribution"
  value       = module.nrg_aem_reliant_prelive_content_cloudfront.cloudfront_distribution_domain_name
}
####################
# DE Canada Prod Cloudfront distribution outputs
####################
output "de_canada_www_cloudfront_distribution_id" {
  description = "The identifier for the DE Canada(Prod) www Cloudfront distribution"
  value       = module.nrg_aem_de_canada_www_cloudfront.cloudfront_distribution_id
}

output "de_canada_www_cloudfront_distribution_domain_name" {
  description = "The domain name corresponding to the DE Canada(Prod) www Cloudfront distribution"
  value       = module.nrg_aem_de_canada_www_cloudfront.cloudfront_distribution_domain_name
}

output "de_canada_content_cloudfront_distribution_id" {
  description = "The identifier for the DE Canada(Prod) content Cloudfront distribution"
  value       = module.nrg_aem_de_canada_content_cloudfront.cloudfront_distribution_id
}

output "de_canada_content_cloudfront_distribution_domain_name" {
  description = "The domain name corresponding to the DE Canada(Prod) content Cloudfront distribution"
  value       = module.nrg_aem_de_canada_content_cloudfront.cloudfront_distribution_domain_name
}

####################
# DE Canada prelive Cloudfront distribution outputs
####################
output "de_canada_prelive_www_cloudfront_distribution_id" {
  description = "The identifier for the DE Canada prelive-www Cloudfront distribution"
  value       = module.nrg_aem_de_canada_prelive_www_cloudfront.cloudfront_distribution_id
}

output "de_canada_prelive-www_cloudfront_distribution_domain_name" {
  description = "The domain name corresponding to the DE Canada prelive-www Cloudfront distribution"
  value       = module.nrg_aem_de_canada_prelive_www_cloudfront.cloudfront_distribution_domain_name
}

output "de_canada_prelive_content_cloudfront_distribution_id" {
  description = "The identifier for the DE Canada prelive-content Cloudfront distribution"
  value       = module.nrg_aem_de_canada_prelive_content_cloudfront.cloudfront_distribution_id
}

output "de_canada_prelive_content_cloudfront_distribution_domain_name" {
  description = "The domain name corresponding to the DE Canada prelive-content Cloudfront distribution"
  value       = module.nrg_aem_de_canada_prelive_content_cloudfront.cloudfront_distribution_domain_name
}

####################
# DE Prod Cloudfront distribution outputs
####################
output "de_www_cloudfront_distribution_id" {
  description = "The identifier for the DE(Prod) www Cloudfront distribution"
  value       = module.nrg_aem_de_www_cloudfront.cloudfront_distribution_id
}

output "de_www_cloudfront_distribution_domain_name" {
  description = "The domain name corresponding to the DE(Prod) www Cloudfront distribution"
  value       = module.nrg_aem_de_www_cloudfront.cloudfront_distribution_domain_name
}

output "de_content_cloudfront_distribution_id" {
  description = "The identifier for the DE(Prod) content Cloudfront distribution"
  value       = module.nrg_aem_de_content_cloudfront.cloudfront_distribution_id
}

output "de_content_cloudfront_distribution_domain_name" {
  description = "The domain name corresponding to the DE(Prod) content Cloudfront distribution"
  value       = module.nrg_aem_de_content_cloudfront.cloudfront_distribution_domain_name
}

####################
# DE prelive Cloudfront distribution outputs
####################
output "de_prelive_www_cloudfront_distribution_id" {
  description = "The identifier for the DE prelive-www Cloudfront distribution"
  value       = module.nrg_aem_de_prelive_www_cloudfront.cloudfront_distribution_id
}

output "de_prelive-www_cloudfront_distribution_domain_name" {
  description = "The domain name corresponding to the DE prelive-www Cloudfront distribution"
  value       = module.nrg_aem_de_prelive_www_cloudfront.cloudfront_distribution_domain_name
}

output "de_prelive_content_cloudfront_distribution_id" {
  description = "The identifier for the DE prelive-content Cloudfront distribution"
  value       = module.nrg_aem_de_prelive_content_cloudfront.cloudfront_distribution_id
}

output "de_prelive_content_cloudfront_distribution_domain_name" {
  description = "The domain name corresponding to the DE prelive-content Cloudfront distribution"
  value       = module.nrg_aem_de_prelive_content_cloudfront.cloudfront_distribution_domain_name
}

####################
# NRG Assets prelive Cloudfront distribution outputs
####################
output "nrgassets_prelive_cloudfront_distribution_id" {
  description = "The identifier for the Nrg Assets prelive Cloudfront distribution"
  value       = module.nrg_aem_nrgassets_prelive_cloudfront.cloudfront_distribution_id
}

output "nrgassets_prelive_cloudfront_distribution_domain_name" {
  description = "The domain name corresponding to the Nrg Assets prelive Cloudfront distribution"
  value       = module.nrg_aem_nrgassets_prelive_cloudfront.cloudfront_distribution_domain_name
}

####################
# NRG Assets prod Cloudfront distribution outputs
####################
output "nrgassets_prod_cloudfront_distribution_id" {
  description = "The identifier for the Nrg Assets prod Cloudfront distribution"
  value       = module.nrg_aem_nrgassets_cloudfront.cloudfront_distribution_id
}

output "nrgassets_prod_cloudfront_distribution_domain_name" {
  description = "The domain name corresponding to the Nrg Assets prod Cloudfront distribution"
  value       = module.nrg_aem_nrgassets_cloudfront.cloudfront_distribution_domain_name
}

####################
# DE Canada Prelive Cloudfront distribution outputs
####################

output "de_prelive_business_cloudfront_distribution_id" {
  description = "The identifier for the DE Texas content Cloudfront distribution"
  value       = module.nrg_aem_de_canada_prelive_business_cloudfront.cloudfront_distribution_id
}

output "de_prelive_business_cloudfront_distribution_domain_name" {
  description = "The domain name corresponding to the DE Texas content Cloudfront distribution"
  value       = module.nrg_aem_de_canada_prelive_business_cloudfront.cloudfront_distribution_domain_name
}

####################
# DE Canada Prod Cloudfront distribution outputs
####################

output "de_business_cloudfront_distribution_id" {
  description = "The identifier for the DE Texas content Cloudfront distribution"
  value       = module.nrg_aem_de_canada_business_cloudfront.cloudfront_distribution_id
}

output "de_business_cloudfront_distribution_domain_name" {
  description = "The domain name corresponding to the DE Texas content Cloudfront distribution"
  value       = module.nrg_aem_de_canada_business_cloudfront.cloudfront_distribution_domain_name
}

output "nrg_prelive_www_cloudfront_distribution_id" {
  description = "The identifier for the NRG prelive www Cloudfront distribution"
  value       = module.nrg_aem_nrg_prelive_www_cloudfront.cloudfront_distribution_id
}

output "nrg_prelive_www_cloudfront_distribution_domain_name" {
  description = "The domain name corresponding to the NRG prelive www Cloudfront distribution"
  value       = module.nrg_aem_nrg_prelive_www_cloudfront.cloudfront_distribution_domain_name
}

####################
# S3 outputs
####################
output "s3_nrg_prod_digital_ops_assets_bucket_id" {
  description = "The name of the s3 bucket to store operational assets"
  value       = aws_s3_bucket.nrg_prod_digital_ops_assets.id
}
