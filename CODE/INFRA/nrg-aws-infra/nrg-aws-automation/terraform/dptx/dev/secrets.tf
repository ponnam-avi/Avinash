####################
# dev-api-oe.discountpowertx.com SSL Cert
####################
data "aws_secretsmanager_secret_version" "nrg_dev_api_oe_discountpowertx_com_cert_body" {
  secret_id = data.terraform_remote_state.nrg_shared_ssl_certs_workspace.outputs.digital_shared_ssl_cert_body_secrets_arns.dptx-dev[local.external_sites.api-oe.domain_name]
}

data "aws_secretsmanager_secret_version" "nrg_dev_api_oe_discountpowertx_com_cert_chain" {
  secret_id = data.terraform_remote_state.nrg_shared_ssl_certs_workspace.outputs.digital_shared_ssl_cert_chain_secrets_arns.dptx-dev[local.external_sites.api-oe.domain_name]
}

data "aws_secretsmanager_secret_version" "nrg_dev_api_oe_discountpowertx_com_cert_private_key" {
  secret_id = data.terraform_remote_state.nrg_shared_ssl_certs_workspace.outputs.digital_shared_ssl_cert_private_key_secrets_arns.dptx-dev[local.external_sites.api-oe.domain_name]
}

####################
# dev-api-oam.discountpowertx.com SSL Cert
####################
data "aws_secretsmanager_secret_version" "nrg_dev_api_oam_discountpowertx_com_cert_body" {
  secret_id = data.terraform_remote_state.nrg_shared_ssl_certs_workspace.outputs.digital_shared_ssl_cert_body_secrets_arns.dptx-dev[local.external_sites.api-oam.domain_name]
}

data "aws_secretsmanager_secret_version" "nrg_dev_api_oam_discountpowertx_com_cert_chain" {
  secret_id = data.terraform_remote_state.nrg_shared_ssl_certs_workspace.outputs.digital_shared_ssl_cert_chain_secrets_arns.dptx-dev[local.external_sites.api-oam.domain_name]
}

data "aws_secretsmanager_secret_version" "nrg_dev_api_oam_discountpowertx_com_cert_private_key" {
  secret_id = data.terraform_remote_state.nrg_shared_ssl_certs_workspace.outputs.digital_shared_ssl_cert_private_key_secrets_arns.dptx-dev[local.external_sites.api-oam.domain_name]
}

####################
# dev-oam.discountpowertx.com SSL Cert
####################
data "aws_secretsmanager_secret_version" "nrg_dev_oam_discountpowertx_com_cert_body" {
  secret_id = data.terraform_remote_state.nrg_shared_ssl_certs_workspace.outputs.digital_shared_ssl_cert_body_secrets_arns.dptx-dev[local.external_sites.oam.domain_name]
}

data "aws_secretsmanager_secret_version" "nrg_dev_oam_discountpowertx_com_cert_chain" {
  secret_id = data.terraform_remote_state.nrg_shared_ssl_certs_workspace.outputs.digital_shared_ssl_cert_chain_secrets_arns.dptx-dev[local.external_sites.oam.domain_name]
}

data "aws_secretsmanager_secret_version" "nrg_dev_oam_discountpowertx_com_cert_private_key" {
  secret_id = data.terraform_remote_state.nrg_shared_ssl_certs_workspace.outputs.digital_shared_ssl_cert_private_key_secrets_arns.dptx-dev[local.external_sites.oam.domain_name]
}

####################
# dev-signup.discountpowertx.com SSL Cert
####################
data "aws_secretsmanager_secret_version" "nrg_dev_signup_discountpowertx_com_cert_body" {
  secret_id = data.terraform_remote_state.nrg_shared_ssl_certs_workspace.outputs.digital_shared_ssl_cert_body_secrets_arns.dptx-dev[local.external_sites.signup.domain_name]
}

data "aws_secretsmanager_secret_version" "nrg_dev_signup_discountpowertx_com_cert_chain" {
  secret_id = data.terraform_remote_state.nrg_shared_ssl_certs_workspace.outputs.digital_shared_ssl_cert_chain_secrets_arns.dptx-dev[local.external_sites.signup.domain_name]
}

data "aws_secretsmanager_secret_version" "nrg_dev_signup_discountpowertx_com_cert_private_key" {
  secret_id = data.terraform_remote_state.nrg_shared_ssl_certs_workspace.outputs.digital_shared_ssl_cert_private_key_secrets_arns.dptx-dev[local.external_sites.signup.domain_name]
}

####################
# dev-shop.discountpowertx.com SSL Cert
####################
data "aws_secretsmanager_secret_version" "nrg_dev_shop_discountpowertx_com_cert_body" {
  secret_id = data.terraform_remote_state.nrg_shared_ssl_certs_workspace.outputs.digital_shared_ssl_cert_body_secrets_arns.dptx-dev[local.external_sites.shop.domain_name]
}

data "aws_secretsmanager_secret_version" "nrg_dev_shop_discountpowertx_com_cert_chain" {
  secret_id = data.terraform_remote_state.nrg_shared_ssl_certs_workspace.outputs.digital_shared_ssl_cert_chain_secrets_arns.dptx-dev[local.external_sites.shop.domain_name]
}

data "aws_secretsmanager_secret_version" "nrg_dev_shop_discountpowertx_com_cert_private_key" {
  secret_id = data.terraform_remote_state.nrg_shared_ssl_certs_workspace.outputs.digital_shared_ssl_cert_private_key_secrets_arns.dptx-dev[local.external_sites.shop.domain_name]
}
