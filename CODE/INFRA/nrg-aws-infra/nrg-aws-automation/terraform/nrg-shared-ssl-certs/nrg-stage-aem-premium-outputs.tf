####################
# Output the AWS Secret ARNs for the NRG Stage - AEM Premium Reliant.com to SSL certificate body, certificate chain, and certificate private key
# used to create ACM certificates
####################

output "nrg_stage_aem_premium_reliant_www_ssl_cert_body" {
  description = "The Secret arn for the NRG Stage - AEM Premium stg-www.reliant.com SSL Certificate Body"
  value       = aws_secretsmanager_secret.nrg_stage_aem_premium_reliant_www_ssl_cert_body.arn
}

output "nrg_stage_aem_premium_reliant_www_ssl_cert_chain" {
  description = "The Secret arn for the NRG Stage - AEM Premium stg-www.reliant.com SSL Certificate Chain"
  value       = aws_secretsmanager_secret.nrg_stage_aem_premium_reliant_www_ssl_cert_chain.arn
}

output "nrg_stage_aem_premium_reliant_www_ssl_cert_private_key" {
  description = "The Secret arn for the NRG Stage - AEM Premium stg-www.reliant.com SSL Certificate Private Key"
  value       = aws_secretsmanager_secret.nrg_stage_aem_premium_reliant_www_ssl_cert_private_key.arn
}

output "nrg_stage_aem_premium_reliant_content_ssl_cert_body" {
  description = "The Secret arn for the NRG Stage - AEM Premium stg-content.reliant.com SSL Certificate Body"
  value       = aws_secretsmanager_secret.nrg_stage_aem_premium_reliant_content_ssl_cert_body.arn
}

output "nrg_stage_aem_premium_reliant_content_ssl_cert_chain" {
  description = "The Secret arn for the NRG Stage - AEM Premium stg-content.reliant.com SSL Certificate Chain"
  value       = aws_secretsmanager_secret.nrg_stage_aem_premium_reliant_content_ssl_cert_chain.arn
}

output "nrg_stage_aem_premium_reliant_content_ssl_cert_private_key" {
  description = "The Secret arn for the NRG Stage - AEM Premium stg-content.reliant.com SSL Certificate Private Key"
  value       = aws_secretsmanager_secret.nrg_stage_aem_premium_reliant_content_ssl_cert_private_key.arn
}

####################
# Output the AWS Secret ARNs for the NRG Stage - AEM Premium directenergy.ca to SSL certificate body, certificate chain, and certificate private key
# used to create ACM certificates
####################

output "nrg_stage_aem_premium_de_canada_www_ssl_cert_body" {
  description = "The Secret arn for the NRG Stage - AEM Premium stg-www.directenergy.ca SSL Certificate Body"
  value       = aws_secretsmanager_secret.nrg_stage_aem_premium_de_canada_www_ssl_cert_body.arn
}

output "nrg_stage_aem_premium_de_canada_www_ssl_cert_chain" {
  description = "The Secret arn for the NRG Stage - AEM Premium stg-www.directenergy.ca SSL Certificate Chain"
  value       = aws_secretsmanager_secret.nrg_stage_aem_premium_de_canada_www_ssl_cert_chain.arn
}

output "nrg_stage_aem_premium_de_canada_www_ssl_cert_private_key" {
  description = "The Secret arn for the NRG Stage - AEM Premium stg-www.directenergy.ca SSL Certificate Private Key"
  value       = aws_secretsmanager_secret.nrg_stage_aem_premium_de_canada_www_ssl_cert_private_key.arn
}

output "nrg_stage_aem_premium_de_canada_content_ssl_cert_body" {
  description = "The Secret arn for the NRG Stage - AEM Premium stg-content.directenergy.ca SSL Certificate Body"
  value       = aws_secretsmanager_secret.nrg_stage_aem_premium_de_canada_content_ssl_cert_body.arn
}

output "nrg_stage_aem_premium_de_canada_content_ssl_cert_chain" {
  description = "The Secret arn for the NRG Stage - AEM Premium stg-content.directenergy.ca SSL Certificate Chain"
  value       = aws_secretsmanager_secret.nrg_stage_aem_premium_de_canada_content_ssl_cert_chain.arn
}

output "nrg_stage_aem_premium_de_canada_content_ssl_cert_private_key" {
  description = "The Secret arn for the NRG Stage - AEM Premium stg-content.directenergy.ca SSL Certificate Private Key"
  value       = aws_secretsmanager_secret.nrg_stage_aem_premium_de_canada_content_ssl_cert_private_key.arn
}

####################
# Output the AWS Secret ARNs for the NRG Stage - AEM Premium DE TEXAS directenergy.com to SSL certificate body, certificate chain, and certificate private key
# used to create ACM certificates
####################

output "nrg_stage_aem_premium_de_www_ssl_cert_body" {
  description = "The Secret arn for the NRG Stage - AEM Premium stg-www.directenergy.com SSL Certificate Body"
  value       = aws_secretsmanager_secret.nrg_stage_aem_premium_de_www_ssl_cert_body.arn
}

output "nrg_stage_aem_premium_de_www_ssl_cert_chain" {
  description = "The Secret arn for the NRG Stage - AEM Premium stg-www.directenergy.com SSL Certificate Chain"
  value       = aws_secretsmanager_secret.nrg_stage_aem_premium_de_www_ssl_cert_chain.arn
}

output "nrg_stage_aem_premium_de_www_ssl_cert_private_key" {
  description = "The Secret arn for the NRG Stage - AEM Premium stg-www.directenergy.com SSL Certificate Private Key"
  value       = aws_secretsmanager_secret.nrg_stage_aem_premium_de_www_ssl_cert_private_key.arn
}

output "nrg_stage_aem_premium_de_content_ssl_cert_body" {
  description = "The Secret arn for the NRG Stage - AEM Premium stg-content.directenergy.com SSL Certificate Body"
  value       = aws_secretsmanager_secret.nrg_stage_aem_premium_de_content_ssl_cert_body.arn
}

output "nrg_stage_aem_premium_de_content_ssl_cert_chain" {
  description = "The Secret arn for the NRG Stage - AEM Premium stg-content.directenergy.com SSL Certificate Chain"
  value       = aws_secretsmanager_secret.nrg_stage_aem_premium_de_content_ssl_cert_chain.arn
}

output "nrg_stage_aem_premium_de_content_ssl_cert_private_key" {
  description = "The Secret arn for the NRG stg - AEM Premium stg-content.directenergy.com SSL Certificate Private Key"
  value       = aws_secretsmanager_secret.nrg_stage_aem_premium_de_content_ssl_cert_private_key.arn
}

####################
# Output the AWS Secret ARNs for the NRG stage - AEM Premium csi stg-csi-pb.nrg.com to SSL certificate body, certificate chain, and certificate private key
# used to create ACM certificates
####################
output "nrg_stage_aem_premium_csi_ssl_cert_body" {
  description = "The Secret arn for the NRG stage - AEM Premium stg-csi-pb.nrg.com SSL Certificate Body"
  value       = aws_secretsmanager_secret.nrg_stage_aem_premium_csi_ssl_cert_body.arn
}

output "nrg_stage_aem_premium_csi_ssl_cert_chain" {
  description = "The Secret arn for the NRG stage - AEM Premium stg-csi-pb.nrg.com SSL Certificate Chain"
  value       = aws_secretsmanager_secret.nrg_stage_aem_premium_csi_ssl_cert_chain.arn
}

output "nrg_stage_aem_premium_csi_ssl_cert_private_key" {
  description = "The Secret arn for the NRG stage - AEM Premium stg-csi-pb.nrg.com SSL Certificate Private Key"
  value       = aws_secretsmanager_secret.nrg_stage_aem_premium_csi_ssl_cert_private_key.arn
}

####################
# Output the AWS Secret ARNs for the NRG Stage - AEM Premium stg-assets.nrg.com to SSL certificate body, certificate chain, and certificate private key
# used to create ACM certificates
####################
output "nrg_stage_aem_premium_nrgassets_ssl_cert_body" {
  description = "The Secret arn for the NRG stage - AEM Premium stg-assets.nrg.com SSL Certificate Body"
  value       = aws_secretsmanager_secret.nrg_stage_aem_premium_nrgassets_ssl_cert_body.arn
}
output "nrg_stage_aem_premium_nrgassets_ssl_cert_chain" {
  description = "The Secret arn for the NRG stage - AEM Premium stg-assets.nrg.com SSL Certificate Chain"
  value       = aws_secretsmanager_secret.nrg_stage_aem_premium_nrgassets_ssl_cert_chain.arn
}
output "nrg_stage_aem_premium_nrgassets_ssl_cert_private_key" {
  description = "The Secret arn for the NRG stage - AEM Premium stg-assets.nrg.com SSL Certificate Private Key"
  value       = aws_secretsmanager_secret.nrg_stage_aem_premium_nrgassets_ssl_cert_private_key.arn
}

####################
# Output the AWS Secret ARNs for the NRG Stg - AEM Premium  stg1-business.directenergy.ca to SSL certificate body, certificate chain, and certificate private key
# used to create ACM certificates
####################

output "nrg_stg_aem_premium_de_canada_business_ssl_cert_private_key" {
  description = "The Secret arn for the NRG Stage - AEM Premium stg1-business.directenergy.ca SSL Certificate Private Key"
  value       = aws_secretsmanager_secret.nrg_stg_aem_premium_de_canada_business_ssl_cert_private_key.arn
}

output "nrg_stg_aem_premium_de_canada_business_ssl_cert_body" {
  description = "The Secret arn for the NRG Stage - AEM Premium stg1-business.directenergy.ca SSL Certificate Body"
  value       = aws_secretsmanager_secret.nrg_stg_aem_premium_de_canada_business_ssl_cert_body.arn
}

output "nrg_stg_aem_premium_de_canada_business_ssl_cert_chain" {
  description = "The Secret arn for the NRG Stage - AEM Premium stg1-business.directenergy.ca SSL Certificate Chain"
  value       = aws_secretsmanager_secret.nrg_stg_aem_premium_de_canada_business_ssl_cert_chain.arn
}

####################
# Output the AWS Secret ARNs for the NRG Stage - AEM Premium nrg.com to SSL certificate body, certificate chain, and certificate private key
# used to create ACM certificates
####################

output "nrg_stage_aem_premium_nrg_www_ssl_cert_body" {
  description = "The Secret arn for the NRG Stage - AEM Premium stg1-www.nrg.com SSL Certificate Body"
  value       = aws_secretsmanager_secret.nrg_stage_aem_premium_nrg_www_ssl_cert_body.arn
}

output "nrg_stage_aem_premium_nrg_www_ssl_cert_chain" {
  description = "The Secret arn for the NRG Stage - AEM Premium stg1-www.nrg.com SSL Certificate Chain"
  value       = aws_secretsmanager_secret.nrg_stage_aem_premium_nrg_www_ssl_cert_chain.arn
}

output "nrg_stage_aem_premium_nrg_www_ssl_cert_private_key" {
  description = "The Secret arn for the NRG Stage - AEM Premium stg1-www.nrg.com SSL Certificate Private Key"
  value       = aws_secretsmanager_secret.nrg_stage_aem_premium_nrg_www_ssl_cert_private_key.arn
}

