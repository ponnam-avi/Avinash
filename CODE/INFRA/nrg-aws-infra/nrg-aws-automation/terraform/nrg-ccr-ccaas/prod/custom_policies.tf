####################
# Create policy documents for CCAAS API Runtime
# Used in role: svc-nrg-ccr-ccaas-lambda-execution-role-prod
####################
data "aws_iam_policy_document" "nrg_ccr_ccaas_api_gateway_access" {
  version = "2012-10-17"

  statement {
    sid     = "APIGatewayRoles"
    effect  = "Allow"
    actions = local.api_gateway_actions
    resources = [
      "arn:aws:apigateway:${local.aws_region}::/restapis/${aws_api_gateway_rest_api.ccr_ccaas_api_gw.id}/*",
      "arn:aws:apigateway:${local.aws_region}::/restapis/${aws_api_gateway_rest_api.ccr_ccaas_api_gw.id}",
      "arn:aws:apigateway:${local.aws_region}::/apikeys",
      "arn:aws:apigateway:${local.aws_region}::/apikeys/*"
    ]
  }
}

data "aws_iam_policy_document" "nrg_ccr_ccaas_parameter_store_access" {
  version = "2012-10-17"

  statement {
    sid     = "SSMRead"
    effect  = "Allow"
    actions = local.ssm_read_actions
    resources = [
      "arn:aws:ssm:${local.aws_region}:${local.aws_account_id.nrg_ccr_prod}:parameter/${local.company}-${local.brand}-${local.environment}/${local.project}/*"
    ]
  }
}

data "aws_iam_policy_document" "nrg_ccr_prod_ccaas_api_secrets_manager_access" {
  version = "2012-10-17"

  statement {
    sid     = "SecretManagerRead"
    effect  = "Allow"
    actions = local.secrets_manager_read_actions
    resources = [
    "arn:aws:secretsmanager:${local.aws_region}:${local.aws_account_id.nrg_ccr_prod}:secret:secrets/kv/ccaas/*",
    "arn:aws:secretsmanager:${local.aws_region}:${local.aws_account_id.nrg_ccr_prod}:secret:${local.company}-${local.brand}-${local.project}-${local.environment}-*"]
  }
}

data "aws_iam_policy_document" "nrg_ccr_prod_ccaas_api_iam_access" {
  version = "2012-10-17"

  statement {
    sid     = "PassRoleAccess"
    effect  = "Allow"
    actions = local.iam_pass_role_actions
    resources = [
      module.ccaas_lambda_execution_role_prod.role_arn
    ]
  }
}

data "aws_iam_policy_document" "nrg_ccr_ccaas_lambda_execution_access" {
  version = "2012-10-17"

  statement {
    sid     = "LambdaRoles"
    effect  = "Allow"
    actions = local.lambda_actions
    resources = [
      "arn:aws:lambda:${local.aws_region}:${local.aws_account_id.nrg_ccr_prod}:function:*"
    ]
  }
}


data "aws_iam_policy_document" "nrg_ccr_ccaas_cloudwatch_logs_access" {
  version = "2012-10-17"

  statement {
    sid     = "CloudWatchAccess"
    effect  = "Allow"
    actions = local.cloudwatch_log_write_actions
    resources = [
      aws_cloudwatch_log_group.nrg_ccr_ccaas_cloudwatch_log_group.arn
    ]
  }
}

