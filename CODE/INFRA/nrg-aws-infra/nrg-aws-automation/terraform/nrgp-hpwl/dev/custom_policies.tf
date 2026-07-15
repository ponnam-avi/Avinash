####################
# Create IAM Policy Document for s3 www Bucket that is applied to the S3 bucket policy
####################
data "aws_iam_policy_document" "nrgp_hpwl_s3_www_policy_doc" {
  statement {
    sid = "NRGPHPWLS3WWWBucketPolicy"

    actions = concat(local.s3_read_object_actions, local.s3_write_object_actions)

    resources = ["${aws_s3_bucket.homeprotection_dev_nrgp_hwpl_s3_static_assets.arn}/*"]

    principals {
      type        = "*"
      identifiers = ["*"]
    }

    condition {
      test     = "StringEquals"
      variable = "aws:sourceVpce"
      values   = ["${aws_vpc_endpoint.homeprotection_dev_s3.id}"]
    }
  }

  statement {
    sid = "CloudFrontAccessGet"

    actions = ["s3:GetObject"]

    effect = "Allow"

    resources = [
      "${aws_s3_bucket.homeprotection_dev_nrgp_hwpl_s3_static_assets.arn}/*"
    ]

    principals {
      type        = "AWS"
      identifiers = module.homeprotection_dev_nrgp_hpwl_cloudfront.cloudfront_origin_access_identity_iam_arns
    }
  }

  statement {
    sid = "CloudFrontAccessList"

    actions = ["s3:ListBucket"]

    effect = "Allow"

    resources = [
      aws_s3_bucket.homeprotection_dev_nrgp_hwpl_s3_static_assets.arn
    ]

    principals {
      type        = "AWS"
      identifiers = module.homeprotection_dev_nrgp_hpwl_cloudfront.cloudfront_origin_access_identity_iam_arns
    }
  }
}

data "aws_iam_policy_document" "nrgp_hpwl_api_gateway_access" {
  version = "2012-10-17"

  statement {
    sid     = "APIGatewayRoles"
    effect  = "Allow"
    actions = local.api_gateway_actions
    resources = [
      "arn:aws:apigateway:${local.aws_region}::/restapis/${aws_api_gateway_rest_api.homeprotection_dev_nrgp_hpwl_api.id}/*",
      "arn:aws:apigateway:${local.aws_region}::/restapis/${aws_api_gateway_rest_api.homeprotection_dev_nrgp_hpwl_api.id}"
    ]
  }
}

data "aws_iam_policy_document" "nrgp_hpwl_parameter_store_access" {
  version = "2012-10-17"

  statement {
    sid     = "SSMRead"
    effect  = "Allow"
    actions = local.ssm_read_actions
    resources = [
      "arn:aws:ssm:${local.aws_region}:${local.aws_account_id.homeprotection_dev}:parameter/${local.company}-${local.brand}-${local.environment}/${local.project}/*"
    ]
  }
}

data "aws_iam_policy_document" "nrgp_hpwl_secrets_manager_access" {
  version = "2012-10-17"

  statement {
    sid     = "SecretManagerRead"
    effect  = "Allow"
    actions = local.secrets_manager_read_actions
    resources = [
    "arn:aws:secretsmanager:${local.aws_region}:${local.aws_account_id.homeprotection_dev}:secret:*"]
  }
}

data "aws_iam_policy_document" "nrgp_hpwl_iam_access" {
  version = "2012-10-17"

  statement {
    sid     = "PassRoleAccess"
    effect  = "Allow"
    actions = local.iam_pass_role_actions
    resources = [
      module.homeprotection_dev_nrgp_hpwl_lambda_execution_role.role_arn
    ]
  }
}

data "aws_iam_policy_document" "nrgp_hpwl_lambda_execution_access" {
  version = "2012-10-17"

  statement {
    sid     = "LambdaRoles"
    effect  = "Allow"
    actions = local.lambda_actions
    resources = [
      "arn:aws:lambda:${local.aws_region}:${local.aws_account_id.homeprotection_dev}:function:*"
    ]
  }
}

data "aws_iam_policy_document" "nrgp_hpwl_cloudwatch_logs_access" {
  version = "2012-10-17"

  statement {
    sid     = "CloudWatchAccess"
    effect  = "Allow"
    actions = local.cloudwatch_log_write_actions
    resources = [
      aws_cloudwatch_log_group.nrgp_hpwl_payment_consent_log_group.arn
    ]
  }
}

data "aws_iam_policy_document" "nrgp_hpwl_cognito_admin_access" {
  version = "2012-10-17"

  statement {
    sid     = "CognitoAdminAccess"
    effect  = "Allow"
    actions = local.cognito_admin_actions
    resources = [
      "arn:aws:cognito-idp:${local.aws_region}:${local.aws_account_id.homeprotection_dev}:userpool/*"
    ]
  }
}

data "aws_iam_policy_document" "nrgp_hpwl_ses_access" {
  version = "2012-10-17"

  statement {
    sid     = "SESAccess"
    effect  = "Allow"
    actions = local.ses_actions
    resources = [
      "arn:aws:ses:${local.aws_region}:${local.aws_account_id.homeprotection_dev}:identity/*"
    ]
  }
}

data "aws_iam_policy_document" "nrgp_hpwl_vpc_gateway_endpoint_access" {
  version = "2012-10-17"

  statement {
    sid        = "VPCGatewayEndpointAccess"
    effect     = "Allow"
    actions    = ["*"]
    resources  = ["*"]

    principals {
      type        = "*"
      identifiers = ["*"]
    }

    condition {
      test     = "StringEquals"
      variable = "aws:PrincipalAccount"
      values   = [local.aws_account_id.homeprotection_dev]
    }
  }
}

data "aws_iam_policy_document" "nrgp_hpwl_vpc_interface_endpoint_access" {
  version = "2012-10-17"

  statement {
    sid        = "VPCInterfaceEndpointAccess"
    effect     = "Allow"
    actions    = ["*"]
    resources  = ["*"]

    principals {
      type        = "AWS"
      identifiers = [local.aws_account_id.homeprotection_dev]
    }
  }
}

data "aws_iam_policy_document" "nrgp_hpwl_vpc_api_gateway_endpoint_access" {
  version = "2012-10-17"

  statement {
    sid        = "VPCApiGatewayEndpointAccess"
    effect     = "Allow"
    actions    = ["*"]
    resources  = ["*"]

    principals {
      type        = "*"
      identifiers = ["*"]
    }
  }
}
