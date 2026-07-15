####################
# Output the AWS Secret ARNs for the NRG Dev - AEM MB (NRG Protects) to SSL certificate body, certificate chain, and certificate private key
# used to create ACM certificates
####################

output "nrg_dev_aem_mb_nrgprotects_www_ssl_cert_body" {
  description = "The Secret arn for the NRG Dev - AEM MB dev-www.nrgprotects.com SSL Certificate Body"
  value       = aws_secretsmanager_secret.nrg_dev_aem_mb_nrgprotects_www_ssl_cert_body.arn
}

output "nrg_dev_aem_mb_nrgprotects_www_ssl_cert_chain" {
  description = "The Secret arn for the NRG Dev - AEM MB dev-www.nrgprotects.com SSL Certificate Chain"
  value       = aws_secretsmanager_secret.nrg_dev_aem_mb_nrgprotects_www_ssl_cert_chain.arn
}

output "nrg_dev_aem_mb_nrgprotects_www_ssl_cert_private_key" {
  description = "The Secret arn for the NRG Dev - AEM MB dev-www.nrgprotects.com SSL Certificate Private Key"
  value       = aws_secretsmanager_secret.nrg_dev_aem_mb_nrgprotects_www_ssl_cert_private_key.arn
}

output "nrg_dev_aem_mb_nrgstormcenter_www_ssl_cert_body" {
  description = "The Secret arn for the NRG Dev - AEM MB dev1-www.nrgstormcenter.com SSL Certificate Body"
  value       = aws_secretsmanager_secret.nrg_dev_aem_mb_nrgstormcenter_www_ssl_cert_body.arn
}

output "nrg_dev_aem_mb_nrgstormcenter_www_ssl_cert_chain" {
  description = "The Secret arn for the NRG Dev - AEM MB dev1-www.nrgstormcenter.com SSL Certificate Chain"
  value       = aws_secretsmanager_secret.nrg_dev_aem_mb_nrgstormcenter_www_ssl_cert_chain.arn
}

output "nrg_dev_aem_mb_nrgstormcenter_www_ssl_cert_private_key" {
  description = "The Secret arn for the NRG Dev - AEM MB dev1-www.nrgstormcenter.com SSL Certificate Private Key"
  value       = aws_secretsmanager_secret.nrg_dev_aem_mb_nrgstormcenter_www_ssl_cert_private_key.arn
}

output "nrg_dev_aem_mb_gme_www_ssl_cert_body" {
  description = "The Secret arn for the NRG Dev - AEM GME MB dev2-www.greenmountainenergy.com SSL Certificate Body"
  value       = aws_secretsmanager_secret.nrg_dev_aem_mb_gme_www_ssl_cert_body.arn
}

output "nrg_dev_aem_mb_gme_www_ssl_cert_chain" {
  description = "The Secret arn for the NRG Dev - AEM GME MB dev2-www.greenmountainenergy.com SSL Certificate Chain"
  value       = aws_secretsmanager_secret.nrg_dev_aem_mb_gme_www_ssl_cert_chain.arn
}

output "nrg_dev_aem_mb_gme_www_ssl_cert_private_key" {
  description = "The Secret arn for the NRG Dev - AEM GME MB dev2-www.greenmountainenergy.com SSL Certificate Private Key"
  value       = aws_secretsmanager_secret.nrg_dev_aem_mb_gme_www_ssl_cert_private_key.arn
}

output "nrg_dev_aem_mb_gme_content_ssl_cert_body" {
  description = "The Secret arn for the NRG Dev - AEM GME MB dev2-content.greenmountainenergy.com SSL Certificate Body"
  value       = aws_secretsmanager_secret.nrg_dev_aem_mb_gme_content_ssl_cert_body.arn
}

output "nrg_dev_aem_mb_gme_content_ssl_cert_chain" {
  description = "The Secret arn for the NRG Dev - AEM GME MB dev2-content.greenmountainenergy.com SSL Certificate Chain"
  value       = aws_secretsmanager_secret.nrg_dev_aem_mb_gme_content_ssl_cert_chain.arn
}

output "nrg_dev_aem_mb_gme_content_ssl_cert_private_key" {
  description = "The Secret arn for the NRG Dev - AEM GME MB dev2-content.greenmountainenergy.com SSL Certificate Private Key"
  value       = aws_secretsmanager_secret.nrg_dev_aem_mb_gme_content_ssl_cert_private_key.arn
}

output "nrg_dev_aem_mb_nrgprotects_content_ssl_cert_body" {
  description = "The Secret arn for the NRG Dev - AEM MB dev-content.nrgprotects.com SSL Certificate Body"
  value       = aws_secretsmanager_secret.nrg_dev_aem_mb_nrgprotects_content_ssl_cert_body.arn
}

output "nrg_dev_aem_mb_nrgprotects_content_ssl_cert_chain" {
  description = "The Secret arn for the NRG Dev - AEM MB dev-content.nrgprotects.com SSL Certificate Chain"
  value       = aws_secretsmanager_secret.nrg_dev_aem_mb_nrgprotects_content_ssl_cert_chain.arn
}

output "nrg_dev_aem_mb_nrgprotects_content_ssl_cert_private_key" {
  description = "The Secret arn for the NRG Dev - AEM MB dev-content.nrgprotects.com SSL Certificate Private Key"
  value       = aws_secretsmanager_secret.nrg_dev_aem_mb_nrgprotects_content_ssl_cert_private_key.arn
}

output "nrg_dev_aem_mb_nrgstormcenter_content_ssl_cert_body" {
  description = "The Secret arn for the NRG Dev - AEM MB dev1-content.nrgstormcenter.com SSL Certificate Body"
  value       = aws_secretsmanager_secret.nrg_dev_aem_mb_nrgstormcenter_content_ssl_cert_body.arn
}

output "nrg_dev_aem_mb_nrgstormcenter_content_ssl_cert_chain" {
  description = "The Secret arn for the NRG Dev - AEM MB dev1-content.nrgstormcenter.com SSL Certificate Chain"
  value       = aws_secretsmanager_secret.nrg_dev_aem_mb_nrgstormcenter_content_ssl_cert_chain.arn
}

output "nrg_dev_aem_mb_nrgstormcenter_content_ssl_cert_private_key" {
  description = "The Secret arn for the NRG Dev - AEM MB dev1-content.nrgstormcenter.com SSL Certificate Private Key"
  value       = aws_secretsmanager_secret.nrg_dev_aem_mb_nrgstormcenter_content_ssl_cert_private_key.arn
}

output "nrg_dev_aem_mb_microsites_www_ssl_cert_body" {
  description = "The Secret arn for the NRG Dev - AEM MB Microsites dev-www.reliantstormcenter.com SSL Certificate Body"
  value       = aws_secretsmanager_secret.nrg_dev_aem_mb_microsites_www_ssl_cert_body.arn
}

output "nrg_dev_aem_mb_microsites_www_ssl_cert_chain" {
  description = "The Secret arn for the NRG Dev - AEM MB Microsites dev-www.reliantstormcenter.com SSL Certificate Chain"
  value       = aws_secretsmanager_secret.nrg_dev_aem_mb_microsites_www_ssl_cert_chain.arn
}

output "nrg_dev_aem_mb_microsites_www_ssl_cert_private_key" {
  description = "The Secret arn for the NRG Dev - AEM MB Microsites dev-www.reliantstormcenter.com SSL Certificate Private Key"
  value       = aws_secretsmanager_secret.nrg_dev_aem_mb_microsites_www_ssl_cert_private_key.arn
}

output "nrg_dev_aem_mb_csi_www_ssl_cert_body" {
  description = "The Secret arn for the NRG Dev - AEM MB csi dev-csi-mb.nrg.com SSL Certificate Body"
  value       = aws_secretsmanager_secret.nrg_dev_aem_mb_csi_www_ssl_cert_body.arn
}

output "nrg_dev_aem_mb_csi_www_ssl_cert_chain" {
  description = "The Secret arn for the NRG Dev - AEM MB csi dev-csi-mb.nrg.com SSL Certificate Chain"
  value       = aws_secretsmanager_secret.nrg_dev_aem_mb_csi_www_ssl_cert_chain.arn
}

output "nrg_dev_aem_mb_csi_www_ssl_cert_private_key" {
  description = "The Secret arn for the NRG Dev - AEM MB csi dev-csi-mb.nrg.com SSL Certificate Private Key"
  value       = aws_secretsmanager_secret.nrg_dev_aem_mb_csi_www_ssl_cert_private_key.arn
}

output "nrg_dev_aem_mb_dptx_www_ssl_cert_body" {
  description = "The Secret arn for the NRG Dev - AEM MB dev-www.discountpowertx.com SSL Certificate Body"
  value       = aws_secretsmanager_secret.nrg_dev_aem_mb_dptx_www_ssl_cert_body.arn
}

output "nrg_dev_aem_mb_dptx_www_ssl_cert_chain" {
  description = "The Secret arn for the NRG Dev - AEM MB dev-www.discountpowertx.com SSL Certificate Chain"
  value       = aws_secretsmanager_secret.nrg_dev_aem_mb_dptx_www_ssl_cert_chain.arn
}

output "nrg_dev_aem_mb_dptx_www_ssl_cert_private_key" {
  description = "The Secret arn for the NRG Dev - AEM MB dev-www.discountpowertx.com SSL Certificate Private Key"
  value       = aws_secretsmanager_secret.nrg_dev_aem_mb_dptx_www_ssl_cert_private_key.arn
}

output "nrg_dev_aem_mb_dptx_content_ssl_cert_body" {
  description = "The Secret arn for the NRG Dev - AEM MB dev-content.discountpowertx.com SSL Certificate Body"
  value       = aws_secretsmanager_secret.nrg_dev_aem_mb_dptx_content_ssl_cert_body.arn
}

output "nrg_dev_aem_mb_dptx_content_ssl_cert_chain" {
  description = "The Secret arn for the NRG Dev - AEM MB dev-content.discountpowertx.com SSL Certificate Chain"
  value       = aws_secretsmanager_secret.nrg_dev_aem_mb_dptx_content_ssl_cert_chain.arn
}

output "nrg_dev_aem_mb_dptx_content_ssl_cert_private_key" {
  description = "The Secret arn for the NRG Dev - AEM MB dev-content.discountpowertx.com SSL Certificate Private Key"
  value       = aws_secretsmanager_secret.nrg_dev_aem_mb_dptx_content_ssl_cert_private_key.arn
}
output "nrg_dev_aem_mb_nrgassets_ssl_cert_body" {
  description = "The Secret arn for the NRG Dev - AEM nrgassets MB dev-assets-mb.nrg.com SSL Certificate Body"
  value       = aws_secretsmanager_secret.nrg_dev_aem_mb_nrgassets_ssl_cert_body.arn
}

output "nrg_dev_aem_mb_nrgassets_ssl_cert_chain" {
  description = "The Secret arn for the NRG Dev - AEM nrgassets MB dev-assets-mb.nrg.com SSL Certificate Chain"
  value       = aws_secretsmanager_secret.nrg_dev_aem_mb_nrgassets_ssl_cert_chain.arn
}

output "nrg_dev_aem_mb_nrgassets_ssl_cert_private_key" {
  description = "The Secret arn for the NRG Dev - AEM nrgassets MB dev-assets-mb.nrg.com SSL Certificate Private Key"
  value       = aws_secretsmanager_secret.nrg_dev_aem_mb_nrgassets_ssl_cert_private_key.arn
}

output "nrg_dev_aem_mb_cirro_content_ssl_cert_body" {
  description = "The Secret arn for the NRG Dev - AEM MB dev-content.cirroenergy.com SSL Certificate Body"
  value       = aws_secretsmanager_secret.nrg_dev_aem_mb_cirro_content_ssl_cert_body.arn
}

output "nrg_dev_aem_mb_cirro_content_ssl_cert_chain" {
  description = "The Secret arn for the NRG Dev - AEM MB dev-content.cirroenergy.com SSL Certificate Chain"
  value       = aws_secretsmanager_secret.nrg_dev_aem_mb_cirro_content_ssl_cert_chain.arn
}

output "nrg_dev_aem_mb_cirro_content_ssl_cert_private_key" {
  description = "The Secret arn for the NRG Dev - AEM MB dev-content.cirroenergy.com SSL Certificate Private Key"
  value       = aws_secretsmanager_secret.nrg_dev_aem_mb_cirro_content_ssl_cert_private_key.arn
}

output "nrg_dev_aem_mb_xoom_content_ssl_cert_body" {
  description = "The Secret arn for the NRG Dev - AEM MB dev-content.xoomenergy.com SSL Certificate Body"
  value       = aws_secretsmanager_secret.nrg_dev_aem_mb_xoom_content_ssl_cert_body.arn
}
output "nrg_dev_aem_mb_xoom_content_ssl_cert_chain" {
  description = "The Secret arn for the NRG Dev - AEM MB dev-content.xoomenergy.com SSL Certificate Chain"
  value       = aws_secretsmanager_secret.nrg_dev_aem_mb_xoom_content_ssl_cert_chain.arn
}
output "nrg_dev_aem_mb_xoom_content_ssl_cert_private_key" {
  description = "The Secret arn for the NRG Dev - AEM MB dev-content.xoomenergy.com SSL Certificate Private Key"
  value       = aws_secretsmanager_secret.nrg_dev_aem_mb_xoom_content_ssl_cert_private_key.arn
}