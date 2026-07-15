####################
# Create policy documents for Compareplans Application Runtime Access
# Used in role: svc-nrg-ee-compareplans-lambda-execution-role-prod
####################
data "aws_iam_policy_document" "nrg_ee_compareplans_api_gateway_access" {
  version = "2012-10-17"

  statement {
    sid     = "APIGatewayRoles"
    effect  = "Allow"
    actions = local.api_gateway_actions
    resources = [
      "arn:aws:apigateway:${local.aws_region}::/restapis/${aws_api_gateway_rest_api.ee_prod_compareplans_api_gw.id}/*",
      "arn:aws:apigateway:${local.aws_region}::/restapis/${aws_api_gateway_rest_api.ee_prod_compareplans_api_gw.id}"
    ]
  }
}

data "aws_iam_policy_document" "nrg_ee_compareplans_dynamodb_access" {
  version = "2012-10-17"

  statement {
    sid     = "DynamoDBRead"
    effect  = "Allow"
    actions = local.dynamodb_read_actions
    resources = [
      "arn:aws:dynamodb:${local.aws_region}:${local.aws_account_id.ee_prod}:table/${local.dynamodb_table_prefix}*"
    ]
  }

  statement {
    sid     = "DynamoDBWrite"
    effect  = "Allow"
    actions = local.dynamodb_write_actions
    resources = [
      "arn:aws:dynamodb:${local.aws_region}:${local.aws_account_id.ee_prod}:table/${local.dynamodb_table_prefix}*"
    ]
  }

  statement {
    sid     = "DynamoDBManage"
    effect  = "Allow"
    actions = local.dynamodb_manage_actions
    resources = [
      "arn:aws:dynamodb:${local.aws_region}:${local.aws_account_id.ee_prod}:table/${local.dynamodb_table_prefix}*"
    ]
  }
}

data "aws_iam_policy_document" "nrg_ee_compareplans_parameter_store_access" {
  version = "2012-10-17"

  statement {
    sid     = "SSMRead"
    effect  = "Allow"
    actions = local.ssm_read_actions
    resources = [
      "arn:aws:ssm:${local.aws_region}:${local.aws_account_id.ee_prod}:parameter/${local.company}-${local.brand}-${local.environment}/${local.project}/*"
    ]
  }
}

data "aws_iam_policy_document" "nrg_ee_compareplans_secrets_manager_access" {
  version = "2012-10-17"

  statement {
    sid     = "SecretManagerRead"
    effect  = "Allow"
    actions = local.secrets_manager_read_actions
    resources = [
    "arn:aws:secretsmanager:${local.aws_region}:${local.aws_account_id.ee_prod}:secret:${local.company}-${local.brand}-${local.project}-${local.environment}-*"]
  }

  statement {
    sid     = "AllowGetSharedSecretValue"
    effect  = "Allow"
    actions = ["secretsmanager:GetSecretValue"]
    resources = [
      data.terraform_remote_state.nrg_shared_ssl_certs_workspace.outputs.ee_prod_compareplans_api_everythingenergy_com_ssl_cert_body_secret_arn,
      data.terraform_remote_state.nrg_shared_ssl_certs_workspace.outputs.ee_prod_compareplans_api_everythingenergy_com_ssl_cert_chain_secret_arn,
      data.terraform_remote_state.nrg_shared_ssl_certs_workspace.outputs.ee_prod_compareplans_api_everythingenergy_com_ssl_cert_private_key_secret_arn
    ]
  }
}

data "aws_iam_policy_document" "nrg_ee_compareplans_iam_access" {
  version = "2012-10-17"

  statement {
    sid     = "PassRoleAccess"
    effect  = "Allow"
    actions = local.iam_pass_role_actions
    resources = [
      module.compareplans_lambda_execution_role_prod.role_arn
    ]
  }
}

data "aws_iam_policy_document" "nrg_ee_compareplans_kms_access" {
  version = "2012-10-17"

  statement {
    sid     = "AllowKMSDecrypt"
    effect  = "Allow"
    actions = ["kms:Decrypt"]
    resources = [
      data.terraform_remote_state.nrg_shared_ssl_certs_workspace.outputs.ee_prod_compareplans_kms_key
    ]
  }
}

data "aws_iam_policy_document" "nrg_ee_compareplans_lambda_execution_access" {
  version = "2012-10-17"

  statement {
    sid     = "LambdaRoles"
    effect  = "Allow"
    actions = local.lambda_actions
    resources = [
      "arn:aws:lambda:${local.aws_region}:${local.aws_account_id.ee_prod}:function:*"
    ]
  }
}

####################
# Create IAM Policy Document for s3 EverythingEnergy Artifacts Bucket VPC Endpoint Access
####################
data "aws_iam_policy_document" "nrg_ee_s3_compareplans_artifacts" {
  statement {
    sid = "Access-to-specific-VPCE-only"

    actions = concat(
      local.s3_read_actions,
      local.s3_write_actions
    )

    resources = ["${aws_s3_bucket.ee_prod_compareplans_artifacts.arn}/*"]

    principals {
      type        = "*"
      identifiers = ["*"]
    }

    condition {
      test     = "StringEquals"
      variable = "aws:sourceVpce"
      values   = [aws_vpc_endpoint.ee_prod_s3.id]
    }
  }
}
