####################
# Create policy documents for Compareplans Application Runtime Access
# Used in role: svc-nrg-ee-compareplans-lambda-execution-role-stage
####################
data "aws_iam_policy_document" "nrg_ee_compareplans_api_gateway_access" {
  version = "2012-10-17"

  statement {
    sid     = "APIGatewayRoles"
    effect  = "Allow"
    actions = local.api_gateway_actions
    resources = [
      "arn:aws:apigateway:${local.aws_region}::/restapis/${aws_api_gateway_rest_api.ee_stage_compareplans_api_gw.id}/*",
      "arn:aws:apigateway:${local.aws_region}::/restapis/${aws_api_gateway_rest_api.ee_stage_compareplans_api_gw.id}"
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
      "arn:aws:dynamodb:${local.aws_region}:${local.aws_account_id.ee_stage}:table/EverythingEnergy*"
    ]
  }

  statement {
    sid     = "DynamoDBWrite"
    effect  = "Allow"
    actions = local.dynamodb_write_actions
    resources = [
      "arn:aws:dynamodb:${local.aws_region}:${local.aws_account_id.ee_stage}:table/EverythingEnergy*"
    ]
  }

  statement {
    sid     = "DynamoDBManage"
    effect  = "Allow"
    actions = local.dynamodb_manage_actions
    resources = [
      "arn:aws:dynamodb:${local.aws_region}:${local.aws_account_id.ee_stage}:table/EverythingEnergy*"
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
      "arn:aws:ssm:${local.aws_region}:${local.aws_account_id.ee_stage}:parameter/${local.company}-${local.brand}-${local.environment}/${local.project}/*"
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
    "arn:aws:secretsmanager:${local.aws_region}:${local.aws_account_id.ee_stage}:secret:${local.company}-${local.brand}-${local.project}-${local.environment}-*"]
  }
}

data "aws_iam_policy_document" "nrg_ee_compareplans_iam_access" {
  version = "2012-10-17"

  statement {
    sid     = "PassRoleAccess"
    effect  = "Allow"
    actions = local.iam_pass_role_actions
    resources = [
      module.compareplans_lambda_execution_role_stage.role_arn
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
      "arn:aws:lambda:${local.aws_region}:${local.aws_account_id.ee_stage}:function:*"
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

    resources = ["${aws_s3_bucket.ee_stage_compareplans_artifacts.arn}/*"]

    principals {
      type        = "*"
      identifiers = ["*"]
    }

    condition {
      test     = "StringEquals"
      variable = "aws:sourceVpce"
      values   = [aws_vpc_endpoint.ee_stage_s3.id]
    }
  }
}
