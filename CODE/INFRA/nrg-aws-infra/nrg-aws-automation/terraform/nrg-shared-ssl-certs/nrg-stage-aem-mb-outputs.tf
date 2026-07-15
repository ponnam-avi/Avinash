####################
# Output the AWS Secret ARNs for the NRG Stg - AEM MB (NRG Protects) to SSL certificate body, certificate chain, and certificate private key
# used to create ACM certificates
####################

output "nrg_stg_aem_mb_nrgprotects_www_ssl_cert_body" {
  description = "The Secret arn for the NRG Stg - AEM MB stg-www.nrgprotects.com SSL Certificate Body"
  value       = aws_secretsmanager_secret.nrg_stg_aem_mb_nrgprotects_www_ssl_cert_body.arn
}

output "nrg_stg_aem_mb_nrgprotects_www_ssl_cert_chain" {
  description = "The Secret arn for the NRG Stg - AEM MB stg-www.nrgprotects.com SSL Certificate Chain"
  value       = aws_secretsmanager_secret.nrg_stg_aem_mb_nrgprotects_www_ssl_cert_chain.arn
}

output "nrg_stg_aem_mb_nrgprotects_www_ssl_cert_private_key" {
  description = "The Secret arn for the NRG Stg - AEM MB stg-www.nrgprotects.com SSL Certificate Private Key"
  value       = aws_secretsmanager_secret.nrg_stg_aem_mb_nrgprotects_www_ssl_cert_private_key.arn
}

output "nrg_stg_aem_mb_nrgprotects_content_ssl_cert_body" {
  description = "The Secret arn for the NRG Stg - AEM MB stg-content.nrgprotects.com SSL Certificate Body"
  value       = aws_secretsmanager_secret.nrg_stg_aem_mb_nrgprotects_content_ssl_cert_body.arn
}

output "nrg_stg_aem_mb_nrgprotects_content_ssl_cert_chain" {
  description = "The Secret arn for the NRG Stg - AEM MB stg-content.nrgprotects.com SSL Certificate Chain"
  value       = aws_secretsmanager_secret.nrg_stg_aem_mb_nrgprotects_content_ssl_cert_chain.arn
}

output "nrg_stg_aem_mb_nrgprotects_content_ssl_cert_private_key" {
  description = "The Secret arn for the NRG Stg - AEM MB stg-content.nrgprotects.com SSL Certificate Private Key"
  value       = aws_secretsmanager_secret.nrg_stg_aem_mb_nrgprotects_content_ssl_cert_private_key.arn
}

output "nrg_stg_aem_mb_gme_www_ssl_cert_body" {
  description = "The Secret arn for the NRG Stg - AEM GME MB stg2-www.greenmountainenergy.com SSL Certificate Body"
  value       = aws_secretsmanager_secret.nrg_stg_aem_mb_gme_www_ssl_cert_body.arn
}

output "nrg_stg_aem_mb_gme_www_ssl_cert_chain" {
  description = "The Secret arn for the NRG Stg - AEM GME MB stg2-www.greenmountainenergy.com SSL Certificate Chain"
  value       = aws_secretsmanager_secret.nrg_stg_aem_mb_gme_www_ssl_cert_chain.arn
}

output "nrg_stg_aem_mb_gme_www_ssl_cert_private_key" {
  description = "The Secret arn for the NRG Stg - AEM GME MB stg2-www.greenmountainenergy.com SSL Certificate Private Key"
  value       = aws_secretsmanager_secret.nrg_stg_aem_mb_gme_www_ssl_cert_private_key.arn
}

output "nrg_stg_aem_mb_gme_content_ssl_cert_body" {
  description = "The Secret arn for the NRG Stg - AEM GME MB stg2-content.greenmountainenergy.com SSL Certificate Body"
  value       = aws_secretsmanager_secret.nrg_stg_aem_mb_gme_content_ssl_cert_body.arn
}

output "nrg_stg_aem_mb_gme_content_ssl_cert_chain" {
  description = "The Secret arn for the NRG Stg - AEM GME MB stg2-content.greenmountainenergy.com SSL Certificate Chain"
  value       = aws_secretsmanager_secret.nrg_stg_aem_mb_gme_content_ssl_cert_chain.arn
}

output "nrg_stg_aem_mb_gme_content_ssl_cert_private_key" {
  description = "The Secret arn for the NRG Stg - AEM GME MB stg2-content.greenmountainenergy.com SSL Certificate Private Key"
  value       = aws_secretsmanager_secret.nrg_stg_aem_mb_gme_content_ssl_cert_private_key.arn
}

output "nrg_stg_aem_mb_nrgstormcenter_www_ssl_cert_body" {
  description = "The Secret arn for the NRG Stg - AEM MB stg1-www.nrgstormcenter.com SSL Certificate Body"
  value       = aws_secretsmanager_secret.nrg_stg_aem_mb_nrgstormcenter_www_ssl_cert_body.arn
}

output "nrg_stg_aem_mb_nrgstormcenter_www_ssl_cert_chain" {
  description = "The Secret arn for the NRG Stg - AEM MB stg1-www.nrgstormcenter.com SSL Certificate Chain"
  value       = aws_secretsmanager_secret.nrg_stg_aem_mb_nrgstormcenter_www_ssl_cert_chain.arn
}

output "nrg_stg_aem_mb_nrgstormcenter_www_ssl_cert_private_key" {
  description = "The Secret arn for the NRG Stg - AEM MB stg1-www.nrgstormcenter.com SSL Certificate Private Key"
  value       = aws_secretsmanager_secret.nrg_stg_aem_mb_nrgstormcenter_www_ssl_cert_private_key.arn
}

output "nrg_stg_aem_mb_nrgstormcenter_content_ssl_cert_body" {
  description = "The Secret arn for the NRG Stg - AEM MB stg1-content.nrgstormcenter.com SSL Certificate Body"
  value       = aws_secretsmanager_secret.nrg_stg_aem_mb_nrgstormcenter_content_ssl_cert_body.arn
}

output "nrg_stg_aem_mb_nrgstormcenter_content_ssl_cert_chain" {
  description = "The Secret arn for the NRG Stg - AEM MB stg1-content.nrgstormcenter.com SSL Certificate Chain"
  value       = aws_secretsmanager_secret.nrg_stg_aem_mb_nrgstormcenter_content_ssl_cert_chain.arn
}

output "nrg_stg_aem_mb_nrgstormcenter_content_ssl_cert_private_key" {
  description = "The Secret arn for the NRG Stg - AEM MB stg1-content.nrgstormcenter.com SSL Certificate Private Key"
  value       = aws_secretsmanager_secret.nrg_stg_aem_mb_nrgstormcenter_content_ssl_cert_private_key.arn
}

output "nrg_stg_aem_mb_microsites_www_ssl_cert_body" {
  description = "The Secret arn for the NRG Stg - AEM MB Microsites stg-www.reliantstormcenter.com SSL Certificate Body"
  value       = aws_secretsmanager_secret.nrg_stg_aem_mb_microsites_www_ssl_cert_body.arn
}

output "nrg_stg_aem_mb_microsites_www_ssl_cert_chain" {
  description = "The Secret arn for the NRG Stg - AEM MB Microsites stg-www.reliantstormcenter.com SSL Certificate Chain"
  value       = aws_secretsmanager_secret.nrg_stg_aem_mb_microsites_www_ssl_cert_chain.arn
}

output "nrg_stg_aem_mb_microsites_www_ssl_cert_private_key" {
  description = "The Secret arn for the NRG Stg - AEM MB Microsites stg-www.reliantstormcenter.com SSL Certificate Private Key"
  value       = aws_secretsmanager_secret.nrg_stg_aem_mb_microsites_www_ssl_cert_private_key.arn
}

output "nrg_stg_aem_mb_csi_www_ssl_cert_body" {
  description = "The Secret arn for the NRG stg - AEM MB csi stg-csi-mb.nrg.com SSL Certificate Body"
  value       = aws_secretsmanager_secret.nrg_stg_aem_mb_csi_www_ssl_cert_body.arn
}

output "nrg_stg_aem_mb_csi_www_ssl_cert_chain" {
  description = "The Secret arn for the NRG stg - AEM MB csi stg-csi-mb.nrg.com SSL Certificate Chain"
  value       = aws_secretsmanager_secret.nrg_stg_aem_mb_csi_www_ssl_cert_chain.arn
}

output "nrg_stg_aem_mb_csi_www_ssl_cert_private_key" {
  description = "The Secret arn for the NRG stg - AEM MB csi stg-csi-mb.nrg.com SSL Certificate Private Key"
  value       = aws_secretsmanager_secret.nrg_stg_aem_mb_csi_www_ssl_cert_private_key.arn
}

output "nrg_stg_aem_mb_dptx_www_ssl_cert_body" {
  description = "The Secret arn for the NRG Stage - AEM MB stg-www.discountpowertx.com SSL Certificate Body"
  value       = aws_secretsmanager_secret.nrg_stg_aem_mb_dptx_www_ssl_cert_body.arn
}

output "nrg_stg_aem_mb_dptx_www_ssl_cert_chain" {
  description = "The Secret arn for the NRG Stage - AEM MB stg-www.discountpowertx.com SSL Certificate Chain"
  value       = aws_secretsmanager_secret.nrg_stg_aem_mb_dptx_www_ssl_cert_chain.arn
}

output "nrg_stg_aem_mb_dptx_www_ssl_cert_private_key" {
  description = "The Secret arn for the NRG Stage - AEM MB stg-www.discountpowertx.com SSL Certificate Private Key"
  value       = aws_secretsmanager_secret.nrg_stg_aem_mb_dptx_www_ssl_cert_private_key.arn
}

output "nrg_stg_aem_mb_dptx_content_ssl_cert_body" {
  description = "The Secret arn for the NRG Stage - AEM MB stg-content.discountpowertx.com SSL Certificate Body"
  value       = aws_secretsmanager_secret.nrg_stg_aem_mb_dptx_content_ssl_cert_body.arn
}

output "nrg_stg_aem_mb_dptx_content_ssl_cert_chain" {
  description = "The Secret arn for the NRG Stage - AEM MB stg-content.discountpowertx.com SSL Certificate Chain"
  value       = aws_secretsmanager_secret.nrg_stg_aem_mb_dptx_content_ssl_cert_chain.arn
}

output "nrg_stg_aem_mb_dptx_content_ssl_cert_private_key" {
  description = "The Secret arn for the NRG Stage - AEM MB stg-content.discountpowertx.com SSL Certificate Private Key"
  value       = aws_secretsmanager_secret.nrg_stg_aem_mb_dptx_content_ssl_cert_private_key.arn
}

output "nrg_stg_aem_mb_nrgassets_ssl_cert_body" {
  description = "The Secret arn for the NRG Stage - AEM MB stg-assets-mb.nrg.com SSL Certificate Body"
  value       = aws_secretsmanager_secret.nrg_stg_aem_mb_nrgassets_ssl_cert_body.arn
}
output "nrg_stg_aem_mb_nrgassets_ssl_cert_chain" {
  description = "The Secret arn for the NRG Stage - AEM MB stg-assets-mb.nrg.com SSL Certificate Chain"
  value       = aws_secretsmanager_secret.nrg_stg_aem_mb_nrgassets_ssl_cert_chain.arn
}
output "nrg_stg_aem_mb_nrgassets_ssl_cert_private_key" {
  description = "The Secret arn for the NRG Stage - AEM MB stg-assets-mb.nrg.com SSL Certificate Private Key"
  value       = aws_secretsmanager_secret.nrg_stg_aem_mb_nrgassets_ssl_cert_private_key.arn
} 

output "nrg_stg_aem_mb_cirro_content_ssl_cert_body" {
  description = "The Secret arn for the NRG stage - AEM MB stg-content.cirroenergy.com SSL Certificate Body"
  value       = aws_secretsmanager_secret.nrg_stg_aem_mb_cirro_content_ssl_cert_body.arn
}

output "nrg_stg_aem_mb_cirro_content_ssl_cert_chain" {
  description = "The Secret arn for the NRG stage - AEM MB stg-content.cirroenergy.com SSL Certificate Chain"
  value       = aws_secretsmanager_secret.nrg_stg_aem_mb_cirro_content_ssl_cert_chain.arn
}

output "nrg_stg_aem_mb_cirro_content_ssl_cert_private_key" {
  description = "The Secret arn for the NRG stage - AEM MB stg-content.cirroenergy.com SSL Certificate Private Key"
  value       = aws_secretsmanager_secret.nrg_stg_aem_mb_cirro_content_ssl_cert_private_key.arn
}
output "nrg_stg_aem_mb_xoom_content_ssl_cert_body" {
  description = "The Secret arn for the NRG stage - AEM MB stg-content.xoomenergy.com SSL Certificate Body"
  value       = aws_secretsmanager_secret.nrg_stg_aem_mb_xoom_content_ssl_cert_body.arn
}

output "nrg_stg_aem_mb_xoom_content_ssl_cert_chain" {
  description = "The Secret arn for the NRG stage - AEM MB stg-content.xoomenergy.com SSL Certificate Chain"
  value       = aws_secretsmanager_secret.nrg_stg_aem_mb_xoom_content_ssl_cert_chain.arn
}

output "nrg_stg_aem_mb_xoom_content_ssl_cert_private_key" {
  description = "The Secret arn for the NRG stage - AEM MB stg-content.xoomenergy.com SSL Certificate Private Key"
  value       = aws_secretsmanager_secret.nrg_stg_aem_mb_xoom_content_ssl_cert_private_key.arn
}