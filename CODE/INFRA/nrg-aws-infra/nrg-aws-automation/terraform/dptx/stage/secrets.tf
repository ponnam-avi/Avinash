####################
# stg-api-oe.discountpowertx.com SSL Cert
####################
data "aws_secretsmanager_secret_version" "nrg_stg_api_oe_discountpowertx_com_cert_body" {
  secret_id = data.terraform_remote_state.nrg_shared_ssl_certs_workspace.outputs.digital_shared_ssl_cert_body_secrets_arns.dptx-stage[local.external_sites.api-oe.domain_name]
}

data "aws_secretsmanager_secret_version" "nrg_stg_api_oe_discountpowertx_com_cert_chain" {
  secret_id = data.terraform_remote_state.nrg_shared_ssl_certs_workspace.outputs.digital_shared_ssl_cert_chain_secrets_arns.dptx-stage[local.external_sites.api-oe.domain_name]
}

data "aws_secretsmanager_secret_version" "nrg_stg_api_oe_discountpowertx_com_cert_private_key" {
  secret_id = data.terraform_remote_state.nrg_shared_ssl_certs_workspace.outputs.digital_shared_ssl_cert_private_key_secrets_arns.dptx-stage[local.external_sites.api-oe.domain_name]
}

####################
# stg-api-oam.discountpowertx.com SSL Cert
####################
data "aws_secretsmanager_secret_version" "nrg_stg_api_oam_discountpowertx_com_cert_body" {
  secret_id = data.terraform_remote_state.nrg_shared_ssl_certs_workspace.outputs.digital_shared_ssl_cert_body_secrets_arns.dptx-stage[local.external_sites.api-oam.domain_name]
}

data "aws_secretsmanager_secret_version" "nrg_stg_api_oam_discountpowertx_com_cert_chain" {
  secret_id = data.terraform_remote_state.nrg_shared_ssl_certs_workspace.outputs.digital_shared_ssl_cert_chain_secrets_arns.dptx-stage[local.external_sites.api-oam.domain_name]
}

data "aws_secretsmanager_secret_version" "nrg_stg_api_oam_discountpowertx_com_cert_private_key" {
  secret_id = data.terraform_remote_state.nrg_shared_ssl_certs_workspace.outputs.digital_shared_ssl_cert_private_key_secrets_arns.dptx-stage[local.external_sites.api-oam.domain_name]
}

####################
# stg-oam.discountpowertx.com SSL Cert
####################
data "aws_secretsmanager_secret_version" "nrg_stg_oam_discountpowertx_com_cert_body" {
  secret_id = data.terraform_remote_state.nrg_shared_ssl_certs_workspace.outputs.digital_shared_ssl_cert_body_secrets_arns.dptx-stage[local.external_sites.oam.domain_name]
}

data "aws_secretsmanager_secret_version" "nrg_stg_oam_discountpowertx_com_cert_chain" {
  secret_id = data.terraform_remote_state.nrg_shared_ssl_certs_workspace.outputs.digital_shared_ssl_cert_chain_secrets_arns.dptx-stage[local.external_sites.oam.domain_name]
}

data "aws_secretsmanager_secret_version" "nrg_stg_oam_discountpowertx_com_cert_private_key" {
  secret_id = data.terraform_remote_state.nrg_shared_ssl_certs_workspace.outputs.digital_shared_ssl_cert_private_key_secrets_arns.dptx-stage[local.external_sites.oam.domain_name]
}

####################
# stg-signup.discountpowertx.com SSL Cert
####################
data "aws_secretsmanager_secret_version" "nrg_stg_signup_discountpowertx_com_cert_body" {
  secret_id = data.terraform_remote_state.nrg_shared_ssl_certs_workspace.outputs.digital_shared_ssl_cert_body_secrets_arns.dptx-stage[local.external_sites.signup.domain_name]
}

data "aws_secretsmanager_secret_version" "nrg_stg_signup_discountpowertx_com_cert_chain" {
  secret_id = data.terraform_remote_state.nrg_shared_ssl_certs_workspace.outputs.digital_shared_ssl_cert_chain_secrets_arns.dptx-stage[local.external_sites.signup.domain_name]
}

data "aws_secretsmanager_secret_version" "nrg_stg_signup_discountpowertx_com_cert_private_key" {
  secret_id = data.terraform_remote_state.nrg_shared_ssl_certs_workspace.outputs.digital_shared_ssl_cert_private_key_secrets_arns.dptx-stage[local.external_sites.signup.domain_name]
}

####################
# stg-shop.discountpowertx.com SSL Cert
####################
data "aws_secretsmanager_secret_version" "nrg_stg_shop_discountpowertx_com_cert_body" {
  secret_id = data.terraform_remote_state.nrg_shared_ssl_certs_workspace.outputs.digital_shared_ssl_cert_body_secrets_arns.dptx-stage[local.external_sites.shop.domain_name]
}

data "aws_secretsmanager_secret_version" "nrg_stg_shop_discountpowertx_com_cert_chain" {
  secret_id = data.terraform_remote_state.nrg_shared_ssl_certs_workspace.outputs.digital_shared_ssl_cert_chain_secrets_arns.dptx-stage[local.external_sites.shop.domain_name]
}

data "aws_secretsmanager_secret_version" "nrg_stg_shop_discountpowertx_com_cert_private_key" {
  secret_id = data.terraform_remote_state.nrg_shared_ssl_certs_workspace.outputs.digital_shared_ssl_cert_private_key_secrets_arns.dptx-stage[local.external_sites.shop.domain_name]
}
