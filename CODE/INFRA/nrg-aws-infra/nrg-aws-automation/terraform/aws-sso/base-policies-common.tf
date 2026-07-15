data "aws_iam_policy_document" "s3_base_policy" {
  version = "2012-10-17"
  statement {
    sid    = "S3BasePolicyGlobalRead"
    effect = "Allow"
    actions = [
      "s3:GetBucketLocation",
      "s3:GetAccessPoint",
      "s3:GetAccountPublicAccessBlock",
      "s3:GetBucketAcl",
      "s3:GetBucketPolicyStatus",
      "s3:GetBucketPublicAccessBlock",
      "s3:ListAccessPoints",
      "s3:ListJobs",
      "s3:ListAllMyBuckets",
      "s3:GetBucketPolicy"
    ]
    resources = ["*"]
  }

}

data "aws_iam_policy_document" "ec2_read_base_policy" {
  version = "2012-10-17"

  statement {
    sid     = "Ec2Read"
    effect  = "Allow"
    actions = local.ec2_read_access
    resources = [
      "*"
    ]
  }
}

data "aws_iam_policy_document" "ec2_manage_base_policy" {
  version = "2012-10-17"

  statement {
    sid     = "Ec2Manage"
    effect  = "Allow"
    actions = local.ec2_manage_access
    resources = [
      "*"
    ]
  }
}

data "aws_iam_policy_document" "ec2_restart_base_policy" {
  version = "2012-10-17"

  statement {
    sid     = "Ec2Restart"
    effect  = "Allow"
    actions = local.ec2_restart_access
    resources = [
      "*"
    ]
  }
}

data "aws_iam_policy_document" "apigateway_read_base_policy" {
  version = "2012-10-17"

  statement {
    sid     = "APIGatewayRead"
    effect  = "Allow"
    actions = local.apigateway_read_access
    resources = [
      "*"
    ]
  }
}

data "aws_iam_policy_document" "apigateway_execute_base_policy" {
  version = "2012-10-17"

  statement {
    sid     = "APIGatewayExecute"
    effect  = "Allow"
    actions = ["execute-api:Invoke"]
    resources = [
      "*"
    ]
  }
}

data "aws_iam_policy_document" "dynamodb_developer_base_policy" {
  version = "2012-10-17"

  statement {
    sid     = "DynamoDBDeveloperPolicy"
    effect  = "Allow"
    actions = local.dynamodb_developer_access
    resources = [
      "*"
    ]
  }
}

data "aws_iam_policy_document" "lambda_developer_base_policy" {
  version = "2012-10-17"

  statement {
    sid     = "LambdaDeveloperPolicy"
    effect  = "Allow"
    actions = local.lambda_developer_access
    resources = [
      "*"
    ]
  }
}

data "aws_iam_policy_document" "parameter_developer_base_policy" {
  version = "2012-10-17"

  statement {
    sid     = "ParameterStoreDeveloperPolicy"
    effect  = "Allow"
    actions = local.ssm_developer_access
    resources = [
      "*"
    ]
  }
}

data "aws_iam_policy_document" "parameter_manage_base_policy" {
  version = "2012-10-17"

  statement {
    sid     = "ParameterStoreDeveloperPolicy"
    effect  = "Allow"
    actions = local.ssm_write_access
    resources = [
      "*"
    ]
  }
}

data "aws_iam_policy_document" "rds_manage_base_policy" {
  version = "2012-10-17"

  statement {
    sid     = "RDSManagePolicy"
    effect  = "Allow"
    actions = local.rds_manage_access
    resources = [
      "*"
    ]
  }
}

data "aws_iam_policy_document" "rds_read_base_policy" {
  version = "2012-10-17"

  statement {
    sid     = "RDSReadPolicy"
    effect  = "Allow"
    actions = local.rds_read_access
    resources = [
      "*"
    ]
  }
}

data "aws_iam_policy_document" "sns_developer_policy" {
  version = "2012-10-17"

  statement {
    sid     = "SNSDeveloperPolicy"
    effect  = "Allow"
    actions = local.sns_developer_access
    resources = [
      "*"
    ]
  }
}

data "aws_iam_policy_document" "ssm_developer_base_policy" {
  version = "2012-10-17"

  statement {
    sid     = "SSMDeveloperPolicy"
    effect  = "Allow"
    actions = local.ssm_developer_access
    resources = [
      "*"
    ]
  }
}

data "aws_iam_policy_document" "secrets_manager_developer_base_policy" {
  version = "2012-10-17"

  statement {
    sid     = "SecretsManagerDeveloperPolicy"
    effect  = "Allow"
    actions = local.secretsmanager_read_access
    resources = [
      "*"
    ]
  }
}

data "aws_iam_policy_document" "sqs_developer_base_policy" {
  version = "2012-10-17"

  statement {
    sid     = "SQSDeveloperPolicy"
    effect  = "Allow"
    actions = local.sqs_developer_access
    resources = [
      "*"
    ]
  }
}
