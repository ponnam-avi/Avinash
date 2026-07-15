####################
# Output the AWS Secret ARNs for the NRG Prod - Sitecore to SSL certificate body, certificate chain, and certificate private key
# used to create ACM certificates
####################

####################
# Cloudfront Distribution SAN Cert
####################
output "nrg_prod_sitecore_cloudfront_san_ssl_cert_body" {
  description = "The Secret arn for the NRG Prod - Sitecore SSL Certificate Body for Cloudfront Distribution SAN Cert"
  value       = aws_secretsmanager_secret.nrg_prod_sitecore_cloudfront_san_ssl_cert_body.arn
}

output "nrg_prod_sitecore_cloudfront_san_ssl_cert_chain" {
  description = "The Secret arn for the NRG Prod - Sitecore SSL Certificate Chain for Cloudfront Distribution SAN Cert"
  value       = aws_secretsmanager_secret.nrg_prod_sitecore_cloudfront_san_ssl_cert_chain.arn
}

output "nrg_prod_sitecore_cloudfront_san_ssl_cert_private_key" {
  description = "The Secret arn for the NRG Prod - Sitecore SSL Certificate Private Key for Cloudfront Distribution SAN Cert"
  value       = aws_secretsmanager_secret.nrg_prod_sitecore_cloudfront_san_ssl_cert_private_key.arn
}
####################
# brand.greenmountain.com
####################
output "nrg_prod_sitecore_brand_greenmountain_com_ssl_cert_body" {
  description = "The Secret arn for the NRG Prod - Sitecore SSL Certificate Body for brand.greenmountain.com"
  value       = aws_secretsmanager_secret.nrg_prod_sitecore_brand_greenmountain_com_ssl_cert_body.arn
}

output "nrg_prod_sitecore_brand_greenmountain_com_ssl_cert_chain" {
  description = "The Secret arn for the NRG Prod - Sitecore SSL Certificate Chain for brand.greenmountain.com"
  value       = aws_secretsmanager_secret.nrg_prod_sitecore_brand_greenmountain_com_ssl_cert_chain.arn
}

output "nrg_prod_sitecore_brand_greenmountain_com_ssl_cert_private_key" {
  description = "The Secret arn for the NRG Prod - Sitecore SSL Certificate Private Key for brand.greenmountain.com"
  value       = aws_secretsmanager_secret.nrg_prod_sitecore_brand_greenmountain_com_ssl_cert_private_key.arn
}

####################
# Output the KMS Key used to encrypt AWS Secrets for NRG Prod - Sitecore SSL certificate Body, certificate chain, and certificate private key
####################
output "nrg_prod_sitecore_kms_key" {
  description = "The KMS key arn for the NRG Prod - Sitecore SSL Certificate info"
  value       = aws_kms_key.nrg_prod_sitecore_kms_key.arn
}
