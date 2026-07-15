####################
# Output the AWS Secret ARNs for the NRG Prod - AEM Premium Reliant.com to SSL certificate body, certificate chain, and certificate private key
# used to create ACM certificates
####################

output "nrg_prod_aem_premium_reliant_www_ssl_cert_body" {
  description = "The Secret arn for the NRG Prod - AEM Premium www.reliant.com SSL Certificate Body"
  value       = aws_secretsmanager_secret.nrg_prod_aem_premium_reliant_www_ssl_cert_body.arn
}

output "nrg_prod_aem_premium_reliant_www_ssl_cert_chain" {
  description = "The Secret arn for the NRG Prod - AEM Premium www.reliant.com SSL Certificate Chain"
  value       = aws_secretsmanager_secret.nrg_prod_aem_premium_reliant_www_ssl_cert_chain.arn
}

output "nrg_prod_aem_premium_reliant_www_ssl_cert_private_key" {
  description = "The Secret arn for the NRG Prod - AEM Premium www.reliant.com SSL Certificate Private Key"
  value       = aws_secretsmanager_secret.nrg_prod_aem_premium_reliant_www_ssl_cert_private_key.arn
}

output "nrg_prod_aem_premium_reliant_content_ssl_cert_body" {
  description = "The Secret arn for the NRG Prod - AEM Premium content.reliant.com SSL Certificate Body"
  value       = aws_secretsmanager_secret.nrg_prod_aem_premium_reliant_content_ssl_cert_body.arn
}

output "nrg_prod_aem_premium_reliant_content_ssl_cert_chain" {
  description = "The Secret arn for the NRG Prod - AEM Premium content.reliant.com SSL Certificate Chain"
  value       = aws_secretsmanager_secret.nrg_prod_aem_premium_reliant_content_ssl_cert_chain.arn
}

output "nrg_prod_aem_premium_reliant_content_ssl_cert_private_key" {
  description = "The Secret arn for the NRG Prod - AEM Premium content.reliant.com SSL Certificate Private Key"
  value       = aws_secretsmanager_secret.nrg_prod_aem_premium_reliant_content_ssl_cert_private_key.arn
}

####################
# Output the AWS Secret ARNs for the NRG Prod - AEM Premium directenergy.ca to SSL certificate body, certificate chain, and certificate private key
# used to create ACM certificates
####################

output "nrg_prod_aem_premium_de_canada_www_ssl_cert_body" {
  description = "The Secret arn for the NRG Prod - AEM Premium www.directenergy.ca SSL Certificate Body"
  value       = aws_secretsmanager_secret.nrg_prod_aem_premium_de_canada_www_ssl_cert_body.arn
}

output "nrg_prod_aem_premium_de_canada_www_ssl_cert_chain" {
  description = "The Secret arn for the NRG Prod - AEM Premium www.directenergy.ca SSL Certificate Chain"
  value       = aws_secretsmanager_secret.nrg_prod_aem_premium_de_canada_www_ssl_cert_chain.arn
}

output "nrg_prod_aem_premium_de_canada_www_ssl_cert_private_key" {
  description = "The Secret arn for the NRG Prod - AEM Premium www.directenergy.ca SSL Certificate Private Key"
  value       = aws_secretsmanager_secret.nrg_prod_aem_premium_de_canada_www_ssl_cert_private_key.arn
}

output "nrg_prod_aem_premium_de_canada_content_ssl_cert_body" {
  description = "The Secret arn for the NRG Prod - AEM Premium content.directenergy.ca SSL Certificate Body"
  value       = aws_secretsmanager_secret.nrg_prod_aem_premium_de_canada_content_ssl_cert_body.arn
}

output "nrg_prod_aem_premium_de_canada_content_ssl_cert_chain" {
  description = "The Secret arn for the NRG Prod - AEM Premium content.directenergy.ca SSL Certificate Chain"
  value       = aws_secretsmanager_secret.nrg_prod_aem_premium_de_canada_content_ssl_cert_chain.arn
}

output "nrg_prod_aem_premium_de_canada_content_ssl_cert_private_key" {
  description = "The Secret arn for the NRG Prod - AEM Premium content.directenergy.ca SSL Certificate Private Key"
  value       = aws_secretsmanager_secret.nrg_prod_aem_premium_de_canada_content_ssl_cert_private_key.arn
}

####################
# Output the AWS Secret ARNs for the NRG Prod - AEM Premium DE TEXAS directenergy.com to SSL certificate body, certificate chain, and certificate private key
# used to create ACM certificates
####################

output "nrg_prod_aem_premium_de_www_ssl_cert_body" {
  description = "The Secret arn for the NRG Prod - AEM Premium www.directenergy.com SSL Certificate Body"
  value       = aws_secretsmanager_secret.nrg_prod_aem_premium_de_www_ssl_cert_body.arn
}

output "nrg_prod_aem_premium_de_www_ssl_cert_chain" {
  description = "The Secret arn for the NRG Prod - AEM Premium www.directenergy.com SSL Certificate Chain"
  value       = aws_secretsmanager_secret.nrg_prod_aem_premium_de_www_ssl_cert_chain.arn
}

output "nrg_prod_aem_premium_de_www_ssl_cert_private_key" {
  description = "The Secret arn for the NRG Prod - AEM Premium www.directenergy.com SSL Certificate Private Key"
  value       = aws_secretsmanager_secret.nrg_prod_aem_premium_de_www_ssl_cert_private_key.arn
}

output "nrg_prod_aem_premium_de_content_ssl_cert_body" {
  description = "The Secret arn for the NRG Prod - AEM Premium content.directenergy.com SSL Certificate Body"
  value       = aws_secretsmanager_secret.nrg_prod_aem_premium_de_content_ssl_cert_body.arn
}

output "nrg_prod_aem_premium_de_content_ssl_cert_chain" {
  description = "The Secret arn for the NRG Prod - AEM Premium content.directenergy.com SSL Certificate Chain"
  value       = aws_secretsmanager_secret.nrg_prod_aem_premium_de_content_ssl_cert_chain.arn
}

output "nrg_prod_aem_premium_de_content_ssl_cert_private_key" {
  description = "The Secret arn for the NRG Prod - AEM Premium content.directenergy.com SSL Certificate Private Key"
  value       = aws_secretsmanager_secret.nrg_prod_aem_premium_de_content_ssl_cert_private_key.arn
}

####################
# Output the AWS Secret ARNs for the NRG prod - AEM Premium csi csi-pb.nrg.com to SSL certificate body, certificate chain, and certificate private key
# used to create ACM certificates
####################
output "nrg_prod_aem_premium_csi_ssl_cert_body" {
  description = "The Secret arn for the NRG prod - AEM Premium csi-pb.nrg.com SSL Certificate Body"
  value       = aws_secretsmanager_secret.nrg_prod_aem_premium_csi_ssl_cert_body.arn
}

output "nrg_prod_aem_premium_csi_ssl_cert_chain" {
  description = "The Secret arn for the NRG prod - AEM Premium csi-pb.nrg.com SSL Certificate Chain"
  value       = aws_secretsmanager_secret.nrg_prod_aem_premium_csi_ssl_cert_chain.arn
}

output "nrg_prod_aem_premium_csi_ssl_cert_private_key" {
  description = "The Secret arn for the NRG prod - AEM Premium csi-pb.nrg.com SSL Certificate Private Key"
  value       = aws_secretsmanager_secret.nrg_prod_aem_premium_csi_ssl_cert_private_key.arn
}

####################
# Output the AWS Secret ARNs for the NRG Prod - AEM Premium assets.nrg.com to SSL certificate body, certificate chain, and certificate private key
# used to create ACM certificates
####################

output "nrg_prod_aem_premium_nrgassets_ssl_cert_body" {
  description = "The Secret arn for the NRG Prod - AEM Premium assets.nrg.com SSL Certificate Body"
  value       = aws_secretsmanager_secret.nrg_prod_aem_premium_nrgassets_ssl_cert_body.arn
}

output "nrg_prod_aem_premium_nrgassets_ssl_cert_chain" {
  description = "The Secret arn for the NRG Prod - AEM Premium assets.nrg.com SSL Certificate Chain"
  value       = aws_secretsmanager_secret.nrg_prod_aem_premium_nrgassets_ssl_cert_chain.arn
}

output "nrg_prod_aem_premium_nrgassets_ssl_cert_private_key" {
  description = "The Secret arn for the NRG Prod - AEM Premium assets.nrg.com SSL Certificate Private Key"
  value       = aws_secretsmanager_secret.nrg_prod_aem_premium_nrgassets_ssl_cert_private_key.arn
}

####################
# Output the AWS Secret ARNs for the NRG PROD - AEM Premium  business.directenergy.ca to SSL certificate body, certificate chain, and certificate private key
# used to create ACM certificates
####################

output "nrg_prod_aem_premium_de_canada_business_ssl_cert_private_key" {
  description = "The Secret arn for the NRG PROD - AEM Premium business.directenergy.ca SSL Certificate Private Key"
  value       = aws_secretsmanager_secret.nrg_prod_aem_premium_de_canada_business_ssl_cert_private_key.arn
}

output "nrg_prod_aem_premium_de_canada_business_ssl_cert_body" {
  description = "The Secret arn for the NRG PROD - AEM Premium business.directenergy.ca SSL Certificate Body"
  value       = aws_secretsmanager_secret.nrg_prod_aem_premium_de_canada_business_ssl_cert_body.arn
}

output "nrg_prod_aem_premium_de_canada_business_ssl_cert_chain" {
  description = "The Secret arn for the NRG PROD - AEM Premium business.directenergy.ca SSL Certificate Chain"
  value       = aws_secretsmanager_secret.nrg_prod_aem_premium_de_canada_business_ssl_cert_chain.arn
}