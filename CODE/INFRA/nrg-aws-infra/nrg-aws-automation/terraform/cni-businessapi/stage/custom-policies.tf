####################
# Create policy documents for BusinessAPI Application Runtime Access
# Used in role: svc-nrg-cni-businessapi-lambda-execution-role-stage
####################
data "aws_iam_policy_document" "nrg_cni_businessapi_api_gateway_access" {
  version = "2012-10-17"

  statement {
    sid     = "APIGatewayRoles"
    effect  = "Allow"
    actions = local.api_gateway_actions
    resources = [
      "arn:aws:apigateway:${local.aws_region}::/restapis/${aws_api_gateway_rest_api.cni_stage_businessapi_api_gw.id}/*",
      "arn:aws:apigateway:${local.aws_region}::/restapis/${aws_api_gateway_rest_api.cni_stage_businessapi_api_gw.id}",
      "arn:aws:apigateway:${local.aws_region}::/restapis/${aws_api_gateway_rest_api.nrg_stage_enroll_api_gw.id}/*",
      "arn:aws:apigateway:${local.aws_region}::/restapis/${aws_api_gateway_rest_api.nrg_stage_enroll_api_gw.id}"
    ]
  }
}

data "aws_iam_policy_document" "nrg_cni_businessapi_api_dynamodb_access" {
  version = "2012-10-17"

  statement {
    sid     = "DynamoDBRead"
    effect  = "Allow"
    actions = local.dynamodb_read_actions
    resources = [
      "arn:aws:dynamodb:${local.aws_region}:${local.aws_account_id.cni_stage}:table/${local.dynamodb_table_prefix}*",
      "arn:aws:dynamodb:${local.aws_region}:${local.aws_account_id.cni_stage}:table/${local.enrollment_dynamodb_table_prefix}*"
    ]
  }

  statement {
    sid     = "DynamoDBWrite"
    effect  = "Allow"
    actions = local.dynamodb_write_actions
    resources = [
      "arn:aws:dynamodb:${local.aws_region}:${local.aws_account_id.cni_stage}:table/${local.dynamodb_table_prefix}*",
      "arn:aws:dynamodb:${local.aws_region}:${local.aws_account_id.cni_stage}:table/${local.enrollment_dynamodb_table_prefix}*"
    ]
  }

  statement {
    sid     = "DynamoDBManage"
    effect  = "Allow"
    actions = local.dynamodb_manage_actions
    resources = [
      "arn:aws:dynamodb:${local.aws_region}:${local.aws_account_id.cni_stage}:table/${local.dynamodb_table_prefix}*",
      "arn:aws:dynamodb:${local.aws_region}:${local.aws_account_id.cni_stage}:table/${local.enrollment_dynamodb_table_prefix}*"
    ]
  }
}

data "aws_iam_policy_document" "nrg_cni_businessapi_parameter_store_access" {
  version = "2012-10-17"

  statement {
    sid     = "SSMRead"
    effect  = "Allow"
    actions = local.ssm_read_actions
    resources = [
      "arn:aws:ssm:${local.aws_region}:${local.aws_account_id.cni_stage}:parameter/${local.company}-${local.brand}-${local.environment}/${local.project}/*"
    ]
  }
}

data "aws_iam_policy_document" "nrg_cni_businessapi_secrets_manager_access" {
  version = "2012-10-17"

  statement {
    sid     = "SecretManagerRead"
    effect  = "Allow"
    actions = local.secrets_manager_read_actions
    resources = [
    "arn:aws:secretsmanager:${local.aws_region}:${local.aws_account_id.cni_stage}:secret:${local.company}-${local.brand}-${local.project}-${local.environment}-*"]
  }
}

data "aws_iam_policy_document" "nrg_cni_businessapi_lambda_execution_access" {
  version = "2012-10-17"

  statement {
    sid     = "LambdaRoles"
    effect  = "Allow"
    actions = local.lambda_actions
    resources = [
      "arn:aws:lambda:${local.aws_region}:${local.aws_account_id.cni_stage}:function:*"
    ]
  }
}

data "aws_iam_policy_document" "nrg_cni_businessapi_simplysmart_sns_access" {
  version = "2012-10-17"

  statement {
    sid     = "snsTopicRoles"
    effect  = "Allow"
    actions = local.sns_topic_actions
    resources = [
      "arn:aws:sns:${local.aws_region}:${local.aws_account_id.cni_stage}:*"
    ]
  }
}
data "aws_iam_policy_document" "nrg_cni_businessapi_marketplace_sqs_access" {
  version = "2012-10-17"

  statement {
    sid     = "sqsMessageRoles"
    effect  = "Allow"
    actions = local.sqs_message_actions
    resources = [
      "arn:aws:sqs:${local.aws_region}:${local.aws_account_id.cni_stage}:*"
    ]
  }
}

####################
# Create IAM Policy Document for Runtime role to read Documents s3 Bucket
####################
data "aws_iam_policy_document" "nrg_cni_businessapi_s3_plan_documents_bucket_policy" {
   statement {
    sid = "ApiGwS3IntegrationReadWriteAccess"

    actions = concat(
      local.s3_read_actions,
      local.s3_write_actions
    )

    resources = ["${aws_s3_bucket.sam_bucket_documents.arn}/*"]
  }

  statement {
    sid = "ApiGwS3IntegrationListAccess"

    actions = local.s3_list_bucket

    resources = ["${aws_s3_bucket.sam_bucket_documents.arn}*"]
  }
}
