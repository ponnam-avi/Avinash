####################
# reliant-oam-api jwt Secret whose values will be managed by Terraform
####################
resource "aws_secretsmanager_secret" "reliant_oam_api_jwt_creds" {
  name                    = "secrets/kv/app/oam-api/jwt-creds"
  description             = "reliant-oam-api JWT User Creds"
  recovery_window_in_days = 10

  tags = merge(
    local.common_tags,
    {
      Name           = "${local.common_name_prefix}-oam-api-jwt-creds"
      OWResourceName = "${local.ccoe_naming_standards.cloud_provider}-${local.common_name_prefix}-oam-api-jwt-creds"
    }
  )
}

resource "aws_secretsmanager_secret_version" "reliant_oam_api_jwt_creds_version" {
  secret_id     = aws_secretsmanager_secret.reliant_oam_api_jwt_creds.id
  secret_string = random_password.reliant_oam_api_jwt_password.result
}

resource "random_password" "reliant_oam_api_jwt_password" {
  length  = 16
  special = true

  # Ensure /, @, ", and ' ' are not used, as they are invalid DB passwords
  override_special = "!#$%&*()-_=+[]{}<>:?"
}

####################
# prelive-api-oam.reliant.com SSL Cert
####################
data "aws_secretsmanager_secret_version" "nrg_prelive_api_oam_reliant_com_cert_body" {
  secret_id = data.terraform_remote_state.nrg_shared_ssl_certs_workspace.outputs.digital_shared_ssl_cert_body_secrets_arns.reliant-prelive[local.external_sites.api-oam.domain_name]
}

data "aws_secretsmanager_secret_version" "nrg_prelive_api_oam_reliant_com_cert_chain" {
  secret_id = data.terraform_remote_state.nrg_shared_ssl_certs_workspace.outputs.digital_shared_ssl_cert_chain_secrets_arns.reliant-prelive[local.external_sites.api-oam.domain_name]
}

data "aws_secretsmanager_secret_version" "nrg_prelive_api_oam_reliant_com_cert_private_key" {
  secret_id = data.terraform_remote_state.nrg_shared_ssl_certs_workspace.outputs.digital_shared_ssl_cert_private_key_secrets_arns.reliant-prelive[local.external_sites.api-oam.domain_name]
}

####################
# prelive-oam.reliant.com SSL Cert
####################
data "aws_secretsmanager_secret_version" "nrg_prelive_oam_reliant_com_cert_body" {
  secret_id = data.terraform_remote_state.nrg_shared_ssl_certs_workspace.outputs.digital_shared_ssl_cert_body_secrets_arns.reliant-prelive[local.external_sites.oam.domain_name]
}

data "aws_secretsmanager_secret_version" "nrg_prelive_oam_reliant_com_cert_chain" {
  secret_id = data.terraform_remote_state.nrg_shared_ssl_certs_workspace.outputs.digital_shared_ssl_cert_chain_secrets_arns.reliant-prelive[local.external_sites.oam.domain_name]
}

data "aws_secretsmanager_secret_version" "nrg_prelive_oam_reliant_com_cert_private_key" {
  secret_id = data.terraform_remote_state.nrg_shared_ssl_certs_workspace.outputs.digital_shared_ssl_cert_private_key_secrets_arns.reliant-prelive[local.external_sites.oam.domain_name]
}


