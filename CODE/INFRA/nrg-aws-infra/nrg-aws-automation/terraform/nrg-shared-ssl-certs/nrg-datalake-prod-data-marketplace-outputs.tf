####################
# Output the AWS Secret ARNs for the NRG Datalake Prod - DataMarketplace to SSL certificate body, certificate chain, and certificate private key
# used to create ACM certificates
####################

####################
# mktpl.nrg.com Certs
####################
output "nrg_datalake_prod_data_marketplace_mktpl_nrg_com_ssl_cert_body" {
  description = "The Secret arn for the NRG Datalake Prod - DataMarketplace SSL Certificate Body for mktpl.nrg.com Cert"
  value       = aws_secretsmanager_secret.nrg_datalake_prod_data_marketplace_mktpl_nrg_com_ssl_cert_body.arn
}

output "nrg_datalake_prod_data_marketplace_mktpl_nrg_com_ssl_cert_chain" {
  description = "The Secret arn for the NRG Datalake Prod - DataMarketplace SSL Certificate Chain for mktpl.nrg.com Cert"
  value       = aws_secretsmanager_secret.nrg_datalake_prod_data_marketplace_mktpl_nrg_com_ssl_cert_chain.arn
}

output "nrg_datalake_prod_data_marketplace_mktpl_nrg_com_ssl_cert_private_key" {
  description = "The Secret arn for the NRG Datalake Prod - DataMarketplace SSL Certificate Private Key for mktpl.nrg.com Cert"
  value       = aws_secretsmanager_secret.nrg_datalake_prod_data_marketplace_mktpl_nrg_com_ssl_cert_private_key.arn
}

####################
# api.mktpl.nrg.com
####################
output "nrg_datalake_prod_data_marketplace_api_mktpl_nrg_com_ssl_cert_body" {
  description = "The Secret arn for the NRG Datalake Prod - DataMarketplace SSL Certificate Body for api.mktpl.nrg.com"
  value       = aws_secretsmanager_secret.nrg_datalake_prod_data_marketplace_api_mktpl_nrg_com_ssl_cert_body.arn
}

output "nrg_datalake_prod_data_marketplace_api_mktpl_nrg_com_ssl_cert_chain" {
  description = "The Secret arn for the NRG Datalake Prod - DataMarketplace SSL Certificate Chain for api.mktpl.nrg.com"
  value       = aws_secretsmanager_secret.nrg_datalake_prod_data_marketplace_api_mktpl_nrg_com_ssl_cert_chain.arn
}

output "nrg_datalake_prod_data_marketplace_api_mktpl_nrg_com_ssl_cert_private_key" {
  description = "The Secret arn for the NRG Datalake Prod - DataMarketplace SSL Certificate Private Key for api.mktpl.nrg.com"
  value       = aws_secretsmanager_secret.nrg_datalake_prod_data_marketplace_api_mktpl_nrg_com_ssl_cert_private_key.arn
}


####################
# Output the KMS Key used to encrypt AWS Secrets for NRG Datalake Prod - DataMarketplace SSL certificate Body, certificate chain, and certificate private key
####################
output "nrg_datalake_prod_data_marketplace_kms_key" {
  description = "The KMS key arn for the NRG Datalake Prod - DataMarketplace SSL Certificate info"
  value       = aws_kms_key.nrg_datalake_prod_data_marketplace_kms_key.arn
}
