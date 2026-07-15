####################
# Output the AWS Secret ARNs for the NRG Prelive - AEM MB (NRG Protects) to SSL certificate body, certificate chain, and certificate private key
# used to create ACM certificates
####################

output "nrg_prelive_aem_mb_nrgprotects_www_ssl_cert_body" {
  description = "The Secret arn for the NRG Prelive - AEM MB prelive-www.nrgprotects.com SSL Certificate Body"
  value       = aws_secretsmanager_secret.nrg_prelive_aem_mb_nrgprotects_www_ssl_cert_body.arn
}

output "nrg_prelive_aem_mb_nrgprotects_www_ssl_cert_chain" {
  description = "The Secret arn for the NRG Prelive - AEM MB prelive-www.nrgprotects.com SSL Certificate Chain"
  value       = aws_secretsmanager_secret.nrg_prelive_aem_mb_nrgprotects_www_ssl_cert_chain.arn
}

output "nrg_prelive_aem_mb_nrgprotects_www_ssl_cert_private_key" {
  description = "The Secret arn for the NRG Prelive - AEM MB prelive-www.nrgprotects.com SSL Certificate Private Key"
  value       = aws_secretsmanager_secret.nrg_prelive_aem_mb_nrgprotects_www_ssl_cert_private_key.arn
}

output "nrg_prelive_aem_mb_nrgprotects_content_ssl_cert_body" {
  description = "The Secret arn for the NRG Prelive - AEM MB prelive-content.nrgprotects.com SSL Certificate Body"
  value       = aws_secretsmanager_secret.nrg_prelive_aem_mb_nrgprotects_content_ssl_cert_body.arn
}

output "nrg_prelive_aem_mb_nrgprotects_content_ssl_cert_chain" {
  description = "The Secret arn for the NRG Prelive - AEM MB prelive-content.nrgprotects.com SSL Certificate Chain"
  value       = aws_secretsmanager_secret.nrg_prelive_aem_mb_nrgprotects_content_ssl_cert_chain.arn
}

output "nrg_prelive_aem_mb_nrgprotects_content_ssl_cert_private_key" {
  description = "The Secret arn for the NRG Prelive - AEM MB prelive-content.nrgprotects.com SSL Certificate Private Key"
  value       = aws_secretsmanager_secret.nrg_prelive_aem_mb_nrgprotects_content_ssl_cert_private_key.arn
}

output "nrg_prelive_aem_mb_gme_www_ssl_cert_body" {
  description = "The Secret arn for the NRG Prelive - AEM MB prelive2-www.greenmountainenergy.com SSL Certificate Body"
  value       = aws_secretsmanager_secret.nrg_prelive_aem_mb_gme_www_ssl_cert_body.arn
}

output "nrg_prelive_aem_mb_gme_www_ssl_cert_chain" {
  description = "The Secret arn for the NRG Prelive - AEM MB prelive2-www.greenmountainenergy.com SSL Certificate Chain"
  value       = aws_secretsmanager_secret.nrg_prelive_aem_mb_gme_www_ssl_cert_chain.arn
}

output "nrg_prelive_aem_mb_gme_www_ssl_cert_private_key" {
  description = "The Secret arn for the NRG Prelive - AEM MB prelive2-www.greenmountainenergy.com SSL Certificate Private Key"
  value       = aws_secretsmanager_secret.nrg_prelive_aem_mb_gme_www_ssl_cert_private_key.arn
}

output "nrg_prelive_aem_mb_gme_content_ssl_cert_body" {
  description = "The Secret arn for the NRG Prelive - AEM MB prelive-content.greenmountainenergy.com SSL Certificate Body"
  value       = aws_secretsmanager_secret.nrg_prelive_aem_mb_gme_content_ssl_cert_body.arn
}

output "nrg_prelive_aem_mb_gme_content_ssl_cert_chain" {
  description = "The Secret arn for the NRG Prelive - AEM MB prelive-content.greenmountainenergy.com SSL Certificate Chain"
  value       = aws_secretsmanager_secret.nrg_prelive_aem_mb_gme_content_ssl_cert_chain.arn
}

output "nrg_prelive_aem_mb_gme_content_ssl_cert_private_key" {
  description = "The Secret arn for the NRG Prelive - AEM MB prelive-content.greenmountainenergy.com SSL Certificate Private Key"
  value       = aws_secretsmanager_secret.nrg_prelive_aem_mb_gme_content_ssl_cert_private_key.arn
}

output "nrg_prelive_aem_mb_nrgstormcenter_www_ssl_cert_body" {
  description = "The Secret arn for the NRG prelive - AEM MB prelive1-www.nrgstormcenter.com SSL Certificate Body"
  value       = aws_secretsmanager_secret.nrg_prelive_aem_mb_nrgstormcenter_www_ssl_cert_body.arn
}

output "nrg_prelive_aem_mb_nrgstormcenter_www_ssl_cert_chain" {
  description = "The Secret arn for the NRG prelive - AEM MB prelive1-www.nrgstormcenter.com SSL Certificate Chain"
  value       = aws_secretsmanager_secret.nrg_prelive_aem_mb_nrgstormcenter_www_ssl_cert_chain.arn
}

output "nrg_prelive_aem_mb_nrgstormcenter_www_ssl_cert_private_key" {
  description = "The Secret arn for the NRG prelive - AEM MB prelive1-www.nrgstormcenter.com SSL Certificate Private Key"
  value       = aws_secretsmanager_secret.nrg_prelive_aem_mb_nrgstormcenter_www_ssl_cert_private_key.arn
}

output "nrg_prelive_aem_mb_nrgstormcenter_content_ssl_cert_body" {
  description = "The Secret arn for the NRG prelive - AEM MB prelive1-content.nrgstormcenter.com SSL Certificate Body"
  value       = aws_secretsmanager_secret.nrg_prelive_aem_mb_nrgstormcenter_content_ssl_cert_body.arn
}

output "nrg_prelive_aem_mb_nrgstormcenter_content_ssl_cert_chain" {
  description = "The Secret arn for the NRG prelive - AEM MB prelive1-content.nrgstormcenter.com SSL Certificate Chain"
  value       = aws_secretsmanager_secret.nrg_prelive_aem_mb_nrgstormcenter_content_ssl_cert_chain.arn
}

output "nrg_prelive_aem_mb_nrgstormcenter_content_ssl_cert_private_key" {
  description = "The Secret arn for the NRG prelive - AEM MB prelive1-content.nrgstormcenter.com SSL Certificate Private Key"
  value       = aws_secretsmanager_secret.nrg_prelive_aem_mb_nrgstormcenter_content_ssl_cert_private_key.arn
}

output "nrg_prelive_aem_mb_microsites_www_ssl_cert_body" {
  description = "The Secret arn for the NRG Prelive - AEM MB Microsites prelive-www.reliantstormcenter.com SSL Certificate Body"
  value       = aws_secretsmanager_secret.nrg_prelive_aem_mb_microsites_www_ssl_cert_body.arn
}

output "nrg_prelive_aem_mb_microsites_www_ssl_cert_chain" {
  description = "The Secret arn for the NRG Prelive - AEM MB Microsites prelive-www.reliantstormcenter.com SSL Certificate Chain"
  value       = aws_secretsmanager_secret.nrg_prelive_aem_mb_microsites_www_ssl_cert_chain.arn
}

output "nrg_prelive_aem_mb_microsites_www_ssl_cert_private_key" {
  description = "The Secret arn for the NRG Prelive - AEM MB Microsites prelive-www.reliantstormcenter.com SSL Certificate Private Key"
  value       = aws_secretsmanager_secret.nrg_prelive_aem_mb_microsites_www_ssl_cert_private_key.arn
}

output "nrg_prelive_aem_mb_dptx_www_ssl_cert_body" {
  description = "The Secret arn for the NRG Prelive - AEM MB prelive-www.discountpowertx.com SSL Certificate Body"
  value       = aws_secretsmanager_secret.nrg_prelive_aem_mb_dptx_www_ssl_cert_body.arn
}
output "nrg_prelive_aem_mb_dptx_www_ssl_cert_chain" {
  description = "The Secret arn for the NRG Prelive - AEM MB prelive-www.discountpowertx.com SSL Certificate Chain"
  value       = aws_secretsmanager_secret.nrg_prelive_aem_mb_dptx_www_ssl_cert_chain.arn
}
output "nrg_prelive_aem_mb_dptx_www_ssl_cert_private_key" {
  description = "The Secret arn for the NRG Prelive - AEM MB prelive-www.discountpowertx.com SSL Certificate Private Key"
  value       = aws_secretsmanager_secret.nrg_prelive_aem_mb_dptx_www_ssl_cert_private_key.arn
}
output "nrg_prelive_aem_mb_dptx_content_ssl_cert_body" {
  description = "The Secret arn for the NRG Prelive - AEM MB prelive-content.discountpowertx.com SSL Certificate Body"
  value       = aws_secretsmanager_secret.nrg_prelive_aem_mb_dptx_content_ssl_cert_body.arn
}
output "nrg_prelive_aem_mb_dptx_content_ssl_cert_chain" {
  description = "The Secret arn for the NRG Prelive - AEM MB prelive-content.discountpowertx.com SSL Certificate Chain"
  value       = aws_secretsmanager_secret.nrg_prelive_aem_mb_dptx_content_ssl_cert_chain.arn
}
output "nrg_prelive_aem_mb_dptx_content_ssl_cert_private_key" {
  description = "The Secret arn for the NRG Prelive - AEM MB prelive-content.discountpowertx.com SSL Certificate Private Key"
  value       = aws_secretsmanager_secret.nrg_prelive_aem_mb_dptx_content_ssl_cert_private_key.arn
}

output "nrg_prelive_aem_mb_nrgassets_ssl_cert_body" {
  description = "The Secret arn for the NRG Prelive - AEM MB prelive-assets-mb.nrg.com SSL Certificate Body"
  value       = aws_secretsmanager_secret.nrg_prelive_aem_mb_nrgassets_ssl_cert_body.arn
}
output "nrg_prelive_aem_mb_nrgassets_ssl_cert_chain" {
  description = "The Secret arn for the NRG Prelive - AEM MB prelive-assets-mb.nrg.com SSL Certificate Chain"
  value       = aws_secretsmanager_secret.nrg_prelive_aem_mb_nrgassets_ssl_cert_chain.arn
}
output "nrg_prelive_aem_mb_nrgassets_ssl_cert_private_key" {
  description = "The Secret arn for the NRG Prelive - AEM MB prelive-assets-mb.nrg.com SSL Certificate Private Key"
  value       = aws_secretsmanager_secret.nrg_prelive_aem_mb_nrgassets_ssl_cert_private_key.arn
}
output "nrg_prelive_aem_mb_cirro_content_ssl_cert_body" {
  description = "The Secret arn for the NRG Prelive - AEM MB prelive-content.cirroenergy.com SSL Certificate Body"
  value       = aws_secretsmanager_secret.nrg_prelive_aem_mb_cirro_content_ssl_cert_body.arn
}

output "nrg_prelive_aem_mb_cirro_content_ssl_cert_chain" {
  description = "The Secret arn for the NRG Prelive - AEM MB prelive-content.cirroenergy.com SSL Certificate Chain"
  value       = aws_secretsmanager_secret.nrg_prelive_aem_mb_cirro_content_ssl_cert_chain.arn
}

output "nrg_prelive_aem_mb_cirro_content_ssl_cert_private_key" {
  description = "The Secret arn for the NRG Prelive - AEM MB prelive-content.cirroenergy.com SSL Certificate Private Key"
  value       = aws_secretsmanager_secret.nrg_prelive_aem_mb_cirro_content_ssl_cert_private_key.arn
}

output "nrg_prelive_aem_mb_xoom_content_ssl_cert_body" {
  description = "The Secret arn for the NRG Prelive - AEM MB prelive-content.xoomenergy.com SSL Certificate Body"
  value       = aws_secretsmanager_secret.nrg_prelive_aem_mb_xoom_content_ssl_cert_body.arn
}

output "nrg_prelive_aem_mb_xoom_content_ssl_cert_chain" {
  description = "The Secret arn for the NRG Prelive - AEM MB prelive-content.xoomenergy.com SSL Certificate Chain"
  value       = aws_secretsmanager_secret.nrg_prelive_aem_mb_xoom_content_ssl_cert_chain.arn
}

output "nrg_prelive_aem_mb_xoom_content_ssl_cert_private_key" {
  description = "The Secret arn for the NRG Prelive - AEM MB prelive-content.xoomenergy.com SSL Certificate Private Key"
  value       = aws_secretsmanager_secret.nrg_prelive_aem_mb_xoom_content_ssl_cert_private_key.arn
}