####################
# Output the AWS Secret ARNs for the EE Compare Plans Prod to SSL certificate body, certificate chain, and certificate private key
####################
output "ee_prod_compareplans_api_everythingenergy_com_ssl_cert_body_secret_arn" {
  description = "The Secret arn for the EE Prod ComparePlans SSL Certificate Body for api.everythingenergy.com"
  value       = aws_secretsmanager_secret.ee_prod_compareplans_api_everythingenergy_com_ssl_cert_body.arn
}

output "ee_prod_compareplans_api_everythingenergy_com_ssl_cert_chain_secret_arn" {
  description = "The Secret arn for the EE Prod ComparePlans SSL Certificate Chain for api.everythingenergy.com"
  value       = aws_secretsmanager_secret.ee_prod_compareplans_api_everythingenergy_com_ssl_cert_chain.arn
}

output "ee_prod_compareplans_api_everythingenergy_com_ssl_cert_private_key_secret_arn" {
  description = "The Secret arn for the EE Prod ComparePlans SSL Certificate Private Key for api.everythingenergy.com"
  value       = aws_secretsmanager_secret.ee_prod_compareplans_api_everythingenergy_com_ssl_cert_private_key.arn
}

####################
# Output the KMS Key used to encrypt AWS Secrets for EE ComparePlans Prod SSL certificate Body, certificate chain, and certificate private key
####################
output "ee_prod_compareplans_kms_key" {
  description = "The KMS key arn for the EE ComparePlans Prod SSL Certificate info"
  value       = aws_kms_key.ee_prod_compareplans_kms_key.arn
}
