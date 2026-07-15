####################
# Output the AWS Secret ARNs for the NRG Dev - AEM Premium Reliant.com to SSL certificate body, certificate chain, and certificate private key
# used to create ACM certificates
####################

output "nrg_dev_aem_premium_reliant_www_ssl_cert_body" {
  description = "The Secret arn for the NRG Dev - AEM Premium dev-www.reliant.com SSL Certificate Body"
  value       = aws_secretsmanager_secret.nrg_dev_aem_premium_reliant_www_ssl_cert_body.arn
}

output "nrg_dev_aem_premium_reliant_www_ssl_cert_chain" {
  description = "The Secret arn for the NRG Dev - AEM Premium dev-www.reliant.com SSL Certificate Chain"
  value       = aws_secretsmanager_secret.nrg_dev_aem_premium_reliant_www_ssl_cert_chain.arn
}

output "nrg_dev_aem_premium_reliant_www_ssl_cert_private_key" {
  description = "The Secret arn for the NRG Dev - AEM Premium dev-www.reliant.com SSL Certificate Private Key"
  value       = aws_secretsmanager_secret.nrg_dev_aem_premium_reliant_www_ssl_cert_private_key.arn
}

output "nrg_dev_aem_premium_reliant_content_ssl_cert_body" {
  description = "The Secret arn for the NRG Dev - AEM Premium dev-content.reliant.com SSL Certificate Body"
  value       = aws_secretsmanager_secret.nrg_dev_aem_premium_reliant_content_ssl_cert_body.arn
}

output "nrg_dev_aem_premium_reliant_content_ssl_cert_chain" {
  description = "The Secret arn for the NRG Dev - AEM Premium dev-content.reliant.com SSL Certificate Chain"
  value       = aws_secretsmanager_secret.nrg_dev_aem_premium_reliant_content_ssl_cert_chain.arn
}

output "nrg_dev_aem_premium_reliant_content_ssl_cert_private_key" {
  description = "The Secret arn for the NRG Dev - AEM Premium dev-content.reliant.com SSL Certificate Private Key"
  value       = aws_secretsmanager_secret.nrg_dev_aem_premium_reliant_content_ssl_cert_private_key.arn
}

####################
# Output the AWS Secret ARNs for the NRG Dev - AEM Premium directenergy.ca to SSL certificate body, certificate chain, and certificate private key
# used to create ACM certificates
####################

output "nrg_dev_aem_premium_de_canada_www_ssl_cert_body" {
  description = "The Secret arn for the NRG Dev - AEM Premium dev-www.directenergy.ca SSL Certificate Body"
  value       = aws_secretsmanager_secret.nrg_dev_aem_premium_de_canada_www_ssl_cert_body.arn
}

output "nrg_dev_aem_premium_de_canada_www_ssl_cert_chain" {
  description = "The Secret arn for the NRG Dev - AEM Premium dev-www.directenergy.ca SSL Certificate Chain"
  value       = aws_secretsmanager_secret.nrg_dev_aem_premium_de_canada_www_ssl_cert_chain.arn
}

output "nrg_dev_aem_premium_de_canada_www_ssl_cert_private_key" {
  description = "The Secret arn for the NRG Dev - AEM Premium dev-www.directenergy.ca SSL Certificate Private Key"
  value       = aws_secretsmanager_secret.nrg_dev_aem_premium_de_canada_www_ssl_cert_private_key.arn
}

output "nrg_dev_aem_premium_de_canada_content_ssl_cert_body" {
  description = "The Secret arn for the NRG Dev - AEM Premium dev-content.directenergy.ca SSL Certificate Body"
  value       = aws_secretsmanager_secret.nrg_dev_aem_premium_de_canada_content_ssl_cert_body.arn
}

output "nrg_dev_aem_premium_de_canada_content_ssl_cert_chain" {
  description = "The Secret arn for the NRG Dev - AEM Premium dev-content.directenergy.ca SSL Certificate Chain"
  value       = aws_secretsmanager_secret.nrg_dev_aem_premium_de_canada_content_ssl_cert_chain.arn
}

output "nrg_dev_aem_premium_de_canada_content_ssl_cert_private_key" {
  description = "The Secret arn for the NRG Dev - AEM Premium dev-content.directenergy.ca SSL Certificate Private Key"
  value       = aws_secretsmanager_secret.nrg_dev_aem_premium_de_canada_content_ssl_cert_private_key.arn
}

####################
# Output the AWS Secret ARNs for the NRG Dev - AEM Premium DE TEXAS directenergy.com to SSL certificate body, certificate chain, and certificate private key
# used to create ACM certificates
####################

output "nrg_dev_aem_premium_de_www_ssl_cert_body" {
  description = "The Secret arn for the NRG Dev - AEM Premium dev-www.directenergy.com SSL Certificate Body"
  value       = aws_secretsmanager_secret.nrg_dev_aem_premium_de_www_ssl_cert_body.arn
}

output "nrg_dev_aem_premium_de_www_ssl_cert_chain" {
  description = "The Secret arn for the NRG Dev - AEM Premium dev-www.directenergy.com SSL Certificate Chain"
  value       = aws_secretsmanager_secret.nrg_dev_aem_premium_de_www_ssl_cert_chain.arn
}

output "nrg_dev_aem_premium_de_www_ssl_cert_private_key" {
  description = "The Secret arn for the NRG Dev - AEM Premium dev-www.directenergy.com SSL Certificate Private Key"
  value       = aws_secretsmanager_secret.nrg_dev_aem_premium_de_www_ssl_cert_private_key.arn
}

output "nrg_dev_aem_premium_de_content_ssl_cert_body" {
  description = "The Secret arn for the NRG Dev - AEM Premium dev-content.directenergy.com SSL Certificate Body"
  value       = aws_secretsmanager_secret.nrg_dev_aem_premium_de_content_ssl_cert_body.arn
}

output "nrg_dev_aem_premium_de_content_ssl_cert_chain" {
  description = "The Secret arn for the NRG Dev - AEM Premium dev-content.directenergy.com SSL Certificate Chain"
  value       = aws_secretsmanager_secret.nrg_dev_aem_premium_de_content_ssl_cert_chain.arn
}

output "nrg_dev_aem_premium_de_content_ssl_cert_private_key" {
  description = "The Secret arn for the NRG Dev - AEM Premium dev-content.directenergy.com SSL Certificate Private Key"
  value       = aws_secretsmanager_secret.nrg_dev_aem_premium_de_content_ssl_cert_private_key.arn
}

####################
# Output the AWS Secret ARNs for the NRG Dev - AEM Premium csi dev-csi-pb.nrg.com to SSL certificate body, certificate chain, and certificate private key
# used to create ACM certificates
####################
output "nrg_dev_aem_premium_csi_ssl_cert_body" {
  description = "The Secret arn for the NRG Dev - AEM Premium dev-csi-pb.nrg.com SSL Certificate Body"
  value       = aws_secretsmanager_secret.nrg_dev_aem_premium_csi_ssl_cert_body.arn
}

output "nrg_dev_aem_premium_csi_ssl_cert_chain" {
  description = "The Secret arn for the NRG Dev - AEM Premium dev-csi-pb.nrg.com SSL Certificate Chain"
  value       = aws_secretsmanager_secret.nrg_dev_aem_premium_csi_ssl_cert_chain.arn
}

output "nrg_dev_aem_premium_csi_ssl_cert_private_key" {
  description = "The Secret arn for the NRG Dev - AEM Premium dev-csi-pb.nrg.com SSL Certificate Private Key"
  value       = aws_secretsmanager_secret.nrg_dev_aem_premium_csi_ssl_cert_private_key.arn
}

####################
# Output the AWS Secret ARNs for the NRG Dev - AEM Premium assets.nrg.com to SSL certificate body, certificate chain, and certificate private key
# used to create ACM certificates
####################

output "nrg_dev_aem_premium_nrgassets_ssl_cert_body" {
  description = "The Secret arn for the NRG Dev - AEM Premium dev-assets.nrg.com SSL Certificate Body"
  value       = aws_secretsmanager_secret.nrg_dev_aem_premium_nrgassets_ssl_cert_body.arn
}

output "nrg_dev_aem_premium_nrgassets_ssl_cert_chain" {
  description = "The Secret arn for the NRG Dev - AEM Premium dev-assets.nrg.com SSL Certificate Chain"
  value       = aws_secretsmanager_secret.nrg_dev_aem_premium_nrgassets_ssl_cert_chain.arn
}

output "nrg_dev_aem_premium_nrgassets_ssl_cert_private_key" {
  description = "The Secret arn for the NRG Dev - AEM Premium dev-assets.nrg.com SSL Certificate Private Key"
  value       = aws_secretsmanager_secret.nrg_dev_aem_premium_nrgassets_ssl_cert_private_key.arn
}

####################
# Output the AWS Secret ARNs for the NRG Dev - AEM Premium  dev1-business.directenergy.ca to SSL certificate body, certificate chain, and certificate private key
# used to create ACM certificates
####################

output "nrg_dev_aem_premium_de_canada_business_ssl_cert_private_key" {
  description = "The Secret arn for the NRG Dev - AEM Premium dev1-business.directenergy.ca SSL Certificate Private Key"
  value       = aws_secretsmanager_secret.nrg_dev_aem_premium_de_canada_business_ssl_cert_private_key.arn
}

output "nrg_dev_aem_premium_de_canada_business_ssl_cert_body" {
  description = "The Secret arn for the NRG Dev - AEM Premium dev1-business.directenergy.ca SSL Certificate Body"
  value       = aws_secretsmanager_secret.nrg_dev_aem_premium_de_canada_business_ssl_cert_body.arn
}

output "nrg_dev_aem_premium_de_canada_business_ssl_cert_chain" {
  description = "The Secret arn for the NRG Dev - AEM Premium dev1-business.directenergy.ca SSL Certificate Chain"
  value       = aws_secretsmanager_secret.nrg_dev_aem_premium_de_canada_business_ssl_cert_chain.arn
}

####################
# Output the AWS Secret ARNs for the NRG Stage - AEM Premium www.nrg.com to SSL certificate body, certificate chain, and certificate private key
# used to create ACM certificates
####################

output "nrg_dev_aem_premium_nrg_www_ssl_cert_body" {
  description = "The Secret arn for the NRG Dev - AEM Premium dev1-www.nrg.com SSL Certificate Body"
  value       = aws_secretsmanager_secret.nrg_dev_aem_premium_nrg_www_ssl_cert_body.arn
}

output "nrg_dev_aem_premium_nrg_www_ssl_cert_chain" {
  description = "The Secret arn for the NRG Dev - AEM Premium dev1-www.nrg.com SSL Certificate Chain"
  value       = aws_secretsmanager_secret.nrg_dev_aem_premium_nrg_www_ssl_cert_chain.arn
}

output "nrg_dev_aem_premium_nrg_www_ssl_cert_private_key" {
  description = "The Secret arn for the NRG Dev - AEM Premium dev1-www.nrg.com SSL Certificate Private Key"
  value       = aws_secretsmanager_secret.nrg_dev_aem_premium_nrg_www_ssl_cert_private_key.arn
}

