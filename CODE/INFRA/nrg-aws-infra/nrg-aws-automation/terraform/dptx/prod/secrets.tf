####################
# api-oe.discountpowertx.com SSL Cert
####################
data "aws_secretsmanager_secret_version" "nrg_api_oe_discountpowertx_com_cert_body" {
  secret_id = data.terraform_remote_state.nrg_shared_ssl_certs_workspace.outputs.digital_shared_ssl_cert_body_secrets_arns.dptx-prod[local.external_sites.api-oe.domain_name]
}
data "aws_secretsmanager_secret_version" "nrg_api_oe_discountpowertx_com_cert_chain" {
  secret_id = data.terraform_remote_state.nrg_shared_ssl_certs_workspace.outputs.digital_shared_ssl_cert_chain_secrets_arns.dptx-prod[local.external_sites.api-oe.domain_name]
}
data "aws_secretsmanager_secret_version" "nrg_api_oe_discountpowertx_com_cert_private_key" {
  secret_id = data.terraform_remote_state.nrg_shared_ssl_certs_workspace.outputs.digital_shared_ssl_cert_private_key_secrets_arns.dptx-prod[local.external_sites.api-oe.domain_name]
}
#####################
# api-oam.discountpowertx.com SSL Cert
#####################
data "aws_secretsmanager_secret_version" "nrg_api_oam_discountpowertx_com_cert_body" {
  secret_id = data.terraform_remote_state.nrg_shared_ssl_certs_workspace.outputs.digital_shared_ssl_cert_body_secrets_arns.dptx-prod[local.external_sites.api-oam.domain_name]
}
data "aws_secretsmanager_secret_version" "nrg_api_oam_discountpowertx_com_cert_chain" {
  secret_id = data.terraform_remote_state.nrg_shared_ssl_certs_workspace.outputs.digital_shared_ssl_cert_chain_secrets_arns.dptx-prod[local.external_sites.api-oam.domain_name]
}
data "aws_secretsmanager_secret_version" "nrg_api_oam_discountpowertx_com_cert_private_key" {
  secret_id = data.terraform_remote_state.nrg_shared_ssl_certs_workspace.outputs.digital_shared_ssl_cert_private_key_secrets_arns.dptx-prod[local.external_sites.api-oam.domain_name]
}
####################
# oam.discountpowertx.com SSL Cert
####################
data "aws_secretsmanager_secret_version" "nrg_oam_discountpowertx_com_cert_body" {
  secret_id = data.terraform_remote_state.nrg_shared_ssl_certs_workspace.outputs.digital_shared_ssl_cert_body_secrets_arns.dptx-prod[local.external_sites.oam.domain_name]
}
data "aws_secretsmanager_secret_version" "nrg_oam_discountpowertx_com_cert_chain" {
  secret_id = data.terraform_remote_state.nrg_shared_ssl_certs_workspace.outputs.digital_shared_ssl_cert_chain_secrets_arns.dptx-prod[local.external_sites.oam.domain_name]
}
data "aws_secretsmanager_secret_version" "nrg_oam_discountpowertx_com_cert_private_key" {
  secret_id = data.terraform_remote_state.nrg_shared_ssl_certs_workspace.outputs.digital_shared_ssl_cert_private_key_secrets_arns.dptx-prod[local.external_sites.oam.domain_name]
}
####################
# signup.discountpowertx.com SSL Cert
####################
data "aws_secretsmanager_secret_version" "nrg_signup_discountpowertx_com_cert_body" {
  secret_id = data.terraform_remote_state.nrg_shared_ssl_certs_workspace.outputs.digital_shared_ssl_cert_body_secrets_arns.dptx-prod[local.external_sites.signup.domain_name]
}
data "aws_secretsmanager_secret_version" "nrg_signup_discountpowertx_com_cert_chain" {
  secret_id = data.terraform_remote_state.nrg_shared_ssl_certs_workspace.outputs.digital_shared_ssl_cert_chain_secrets_arns.dptx-prod[local.external_sites.signup.domain_name]
}
data "aws_secretsmanager_secret_version" "nrg_signup_discountpowertx_com_cert_private_key" {
  secret_id = data.terraform_remote_state.nrg_shared_ssl_certs_workspace.outputs.digital_shared_ssl_cert_private_key_secrets_arns.dptx-prod[local.external_sites.signup.domain_name]
}
####################
# shop.discountpowertx.com SSL Cert
####################
data "aws_secretsmanager_secret_version" "nrg_shop_discountpowertx_com_cert_body" {
  secret_id = data.terraform_remote_state.nrg_shared_ssl_certs_workspace.outputs.digital_shared_ssl_cert_body_secrets_arns.dptx-prod[local.external_sites.shop.domain_name]
}
data "aws_secretsmanager_secret_version" "nrg_shop_discountpowertx_com_cert_chain" {
  secret_id = data.terraform_remote_state.nrg_shared_ssl_certs_workspace.outputs.digital_shared_ssl_cert_chain_secrets_arns.dptx-prod[local.external_sites.shop.domain_name]
}
data "aws_secretsmanager_secret_version" "nrg_shop_discountpowertx_com_cert_private_key" {
  secret_id = data.terraform_remote_state.nrg_shared_ssl_certs_workspace.outputs.digital_shared_ssl_cert_private_key_secrets_arns.dptx-prod[local.external_sites.shop.domain_name]
}