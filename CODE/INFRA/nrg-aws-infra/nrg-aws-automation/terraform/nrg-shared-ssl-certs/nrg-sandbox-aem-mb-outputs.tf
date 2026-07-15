####################
# Output the AWS Secret ARNs for the NRG Sandbox - AEM MB (NRG Protects) to SSL certificate body, certificate chain, and certificate private key
# used to create ACM certificates
####################

output "nrg_sandbox_aem_mb_nrgprotects_www_ssl_cert_body" {
  description = "The Secret arn for the NRG Sandbox - AEM MB sb-www.nrgprotects.com SSL Certificate Body"
  value       = aws_secretsmanager_secret.nrg_sandbox_aem_mb_nrgprotects_www_ssl_cert_body.arn
}

output "nrg_sandbox_aem_mb_nrgprotects_www_ssl_cert_chain" {
  description = "The Secret arn for the NRG Sandbox - AEM MB sb-www.nrgprotects.com SSL Certificate Chain"
  value       = aws_secretsmanager_secret.nrg_sandbox_aem_mb_nrgprotects_www_ssl_cert_chain.arn
}

output "nrg_sandbox_aem_mb_nrgprotects_www_ssl_cert_private_key" {
  description = "The Secret arn for the NRG Sandbox - AEM MB sb-www.nrgprotects.com SSL Certificate Private Key"
  value       = aws_secretsmanager_secret.nrg_sandbox_aem_mb_nrgprotects_www_ssl_cert_private_key.arn
}

output "nrg_sandbox_aem_mb_nrgprotects_content_ssl_cert_body" {
  description = "The Secret arn for the NRG Sandbox - AEM MB sb-content.nrgprotects.com SSL Certificate Body"
  value       = aws_secretsmanager_secret.nrg_sandbox_aem_mb_nrgprotects_content_ssl_cert_body.arn
}

output "nrg_sandbox_aem_mb_nrgprotects_content_ssl_cert_chain" {
  description = "The Secret arn for the NRG Sandbox - AEM MB sb-content.nrgprotects.com SSL Certificate Chain"
  value       = aws_secretsmanager_secret.nrg_sandbox_aem_mb_nrgprotects_content_ssl_cert_chain.arn
}

output "nrg_sandbox_aem_mb_nrgprotects_content_ssl_cert_private_key" {
  description = "The Secret arn for the NRG Sandbox - AEM MB sb-content.nrgprotects.com SSL Certificate Private Key"
  value       = aws_secretsmanager_secret.nrg_sandbox_aem_mb_nrgprotects_content_ssl_cert_private_key.arn
}

output "nrg_sandbox_aem_mb_gme_www_ssl_cert_body" {
  description = "The Secret arn for the NRG Sandbox - AEM GME MB sb-www.greenmountainenergy.com SSL Certificate Body"
  value       = aws_secretsmanager_secret.nrg_sandbox_aem_mb_gme_www_ssl_cert_body.arn
}

output "nrg_sandbox_aem_mb_gme_www_ssl_cert_chain" {
  description = "The Secret arn for the NRG Sandbox - AEM GME MB sb-www.greenmountainenergy.com SSL Certificate Chain"
  value       = aws_secretsmanager_secret.nrg_sandbox_aem_mb_gme_www_ssl_cert_chain.arn
}

output "nrg_sandbox_aem_mb_gme_www_ssl_cert_private_key" {
  description = "The Secret arn for the NRG Sandbox - AEM GME MB sb-www.greenmountainenergy.com SSL Certificate Private Key"
  value       = aws_secretsmanager_secret.nrg_sandbox_aem_mb_gme_www_ssl_cert_private_key.arn
}

output "nrg_sandbox_aem_mb_gme_content_ssl_cert_body" {
  description = "The Secret arn for the NRG Sandbox - AEM GME MB sb-content.greenmountainenergy.com SSL Certificate Body"
  value       = aws_secretsmanager_secret.nrg_sandbox_aem_mb_gme_content_ssl_cert_body.arn
}

output "nrg_sandbox_aem_mb_gme_content_ssl_cert_chain" {
  description = "The Secret arn for the NRG Sandbox - AEM GME MB sb-content.greenmountainenergy.com SSL Certificate Chain"
  value       = aws_secretsmanager_secret.nrg_sandbox_aem_mb_gme_content_ssl_cert_chain.arn
}

output "nrg_sandbox_aem_mb_gme_content_ssl_cert_private_key" {
  description = "The Secret arn for the NRG Sandbox - AEM GME MB sb-content.greenmountainenergy.com SSL Certificate Private Key"
  value       = aws_secretsmanager_secret.nrg_sandbox_aem_mb_gme_content_ssl_cert_private_key.arn
}

output "nrg_sandbox_aem_mb_nrgstormcenter_www_ssl_cert_body" {
  description = "The Secret arn for the NRG Sandbox - AEM MB sb-www.nrgstormcenter.com SSL Certificate Body"
  value       = aws_secretsmanager_secret.nrg_sandbox_aem_mb_nrgstormcenter_www_ssl_cert_body.arn
}

output "nrg_sandbox_aem_mb_nrgstormcenter_www_ssl_cert_chain" {
  description = "The Secret arn for the NRG Sandbox - AEM MB sb-www.nrgstormcenter.com SSL Certificate Chain"
  value       = aws_secretsmanager_secret.nrg_sandbox_aem_mb_nrgstormcenter_www_ssl_cert_chain.arn
}

output "nrg_sandbox_aem_mb_nrgstormcenter_www_ssl_cert_private_key" {
  description = "The Secret arn for the NRG Sandbox - AEM MB sb-www.nrgstormcenter.com SSL Certificate Private Key"
  value       = aws_secretsmanager_secret.nrg_sandbox_aem_mb_nrgstormcenter_www_ssl_cert_private_key.arn
}

output "nrg_sandbox_aem_mb_nrgstormcenter_content_ssl_cert_body" {
  description = "The Secret arn for the NRG Sandbox - AEM MB sb-content.nrgstormcenter.com SSL Certificate Body"
  value       = aws_secretsmanager_secret.nrg_sandbox_aem_mb_nrgstormcenter_content_ssl_cert_body.arn
}

output "nrg_sandbox_aem_mb_nrgstormcenter_content_ssl_cert_chain" {
  description = "The Secret arn for the NRG Sandbox - AEM MB sb-content.nrgstormcenter.com SSL Certificate Chain"
  value       = aws_secretsmanager_secret.nrg_sandbox_aem_mb_nrgstormcenter_content_ssl_cert_chain.arn
}

output "nrg_sandbox_aem_mb_nrgstormcenter_content_ssl_cert_private_key" {
  description = "The Secret arn for the NRG Sandbox - AEM MB sb-content.nrgstormcenter.com SSL Certificate Private Key"
  value       = aws_secretsmanager_secret.nrg_sandbox_aem_mb_nrgstormcenter_content_ssl_cert_private_key.arn
}

output "nrg_sandbox_aem_mb_microsites_www_ssl_cert_body" {
  description = "The Secret arn for the NRG Sandbox - AEM MB Microsites sb-www.reliantstormcenter.com SSL Certificate Body"
  value       = aws_secretsmanager_secret.nrg_sandbox_aem_mb_microsites_www_ssl_cert_body.arn
}

output "nrg_sandbox_aem_mb_microsites_www_ssl_cert_chain" {
  description = "The Secret arn for the NRG Sandbox - AEM MB Microsites sb-www.reliantstormcenter.com SSL Certificate Chain"
  value       = aws_secretsmanager_secret.nrg_sandbox_aem_mb_microsites_www_ssl_cert_chain.arn
}

output "nrg_sandbox_aem_mb_microsites_www_ssl_cert_private_key" {
  description = "The Secret arn for the NRG Sandbox - AEM MB Microsites sb-www.reliantstormcenter.com SSL Certificate Private Key"
  value       = aws_secretsmanager_secret.nrg_sandbox_aem_mb_microsites_www_ssl_cert_private_key.arn
}
