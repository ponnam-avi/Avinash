####################
# Get reference to secrets for api.everythingenergy.com SSL certs in NRG-Shared-Network account
####################
data "aws_secretsmanager_secret_version" "ee_prod_compareplans_api_everythingenergy_com_ssl_cert_body" {
  secret_id = data.terraform_remote_state.nrg_shared_ssl_certs_workspace.outputs.ee_prod_compareplans_api_everythingenergy_com_ssl_cert_body_secret_arn
}

data "aws_secretsmanager_secret_version" "ee_prod_compareplans_api_everythingenergy_com_ssl_cert_chain" {
  secret_id = data.terraform_remote_state.nrg_shared_ssl_certs_workspace.outputs.ee_prod_compareplans_api_everythingenergy_com_ssl_cert_chain_secret_arn
}

data "aws_secretsmanager_secret_version" "ee_prod_compareplans_api_everythingenergy_com_ssl_cert_private_key" {
  secret_id = data.terraform_remote_state.nrg_shared_ssl_certs_workspace.outputs.ee_prod_compareplans_api_everythingenergy_com_ssl_cert_private_key_secret_arn
}
