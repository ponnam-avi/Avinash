####################
# Output the AWS Secret ARNs for the NRG to SSL certificate body, certificate chain, and certificate private key
# used to create ACM certificates
####################

output "digital_shared_ssl_cert_body_secrets_arns" {
  description = "The Secret arns for the NRG SSL Certificate Body"
  value       = { for aws_account, module_instance in module.digital_shared_ssl_certs_secrets : replace(aws_account, "_", "-") => module_instance.ssl_cert_body_secrets_arns }
}

output "digital_shared_ssl_cert_chain_secrets_arns" {
  description = "The Secret arns for the NRG  SSL Certificate Chain"
  value       = { for aws_account, module_instance in module.digital_shared_ssl_certs_secrets : replace(aws_account, "_", "-") => module_instance.ssl_cert_chain_secrets_arns }
}

output "digital_shared_ssl_cert_private_key_secrets_arns" {
  description = "The Secret arns for the NRG SSL Certificate Private Key"
  value       = { for aws_account, module_instance in module.digital_shared_ssl_certs_secrets : replace(aws_account, "_", "-") => module_instance.ssl_cert_private_key_secrets_arns }
}
