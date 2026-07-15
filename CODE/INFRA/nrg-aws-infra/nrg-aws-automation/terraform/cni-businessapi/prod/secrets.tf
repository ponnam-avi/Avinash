data "aws_secretsmanager_secret" "nrg_cni_prod_businessdigital_api_nrg_com_cert" {
  arn = "arn:aws:secretsmanager:${local.aws_region}:${local.aws_account_id.nrg_shared_network}:secret:nrg-cni-prod-businessdigital-api-nrg-com-cert-iCedTs"
}

data "aws_secretsmanager_secret_version" "nrg_cni_prod_businessdigital_api_nrg_com_cert_current" {
  secret_id = data.aws_secretsmanager_secret.nrg_cni_prod_businessdigital_api_nrg_com_cert.id
}

data "aws_secretsmanager_secret" "nrg_cni_prod_businessdigital_api_nrg_com_cert_private" {
  arn = "arn:aws:secretsmanager:${local.aws_region}:${local.aws_account_id.nrg_shared_network}:secret:nrg-cni-prod-businessdigital-api-nrg-com-cert-privatekey-nuPwk0"
}

data "aws_secretsmanager_secret_version" "nrg_cni_prod_businessdigital_api_nrg_com_cert_private_current" {
  secret_id = data.aws_secretsmanager_secret.nrg_cni_prod_businessdigital_api_nrg_com_cert_private.id
}

data "aws_secretsmanager_secret" "nrg_cni_prod_businessdigital_api_nrg_com_cert_chain" {
  arn = "arn:aws:secretsmanager:${local.aws_region}:${local.aws_account_id.nrg_shared_network}:secret:nrg-cni-prod-businessdigital-api-nrg-com-cert-chain-yji9Gv"
}

data "aws_secretsmanager_secret_version" "nrg_cni_prod_businessdigital_api_nrg_com_cert_chain_current" {
  secret_id = data.aws_secretsmanager_secret.nrg_cni_prod_businessdigital_api_nrg_com_cert_chain.id
}