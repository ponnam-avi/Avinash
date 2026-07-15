####################
# Create IAM Policy Document for IAM Pass Role
####################
data "aws_iam_policy_document" "digital_marketing_iam_access" {
  version = "2012-10-17"

  statement {
    sid     = "PassRoleAccess"
    effect  = "Allow"
    actions = local.iam_pass_role_actions
    resources = [
      # module.digital_marketing_lambda_deploy_role.role_arn,
      module.digital_marketing_lambda_execution_role.role_arn
    ]
  }
}

####################
# Create IAM Policy Document for NRG Stage Ops Bucket to allow access from lambda_at_edge_execution_role  
####################
data "aws_iam_policy_document" "s3_ops_assets_policy_doc" {

  version = "2012-10-17"

  statement {
    sid = "s3OpsAssetsReadAccess"
    actions = local.s3_read_actions
    resources = [
      "${module.digital_ops_assets_s3.arn}/*",
    ]
    principals {
      type        = "AWS"
      identifiers = [module.lambda_at_edge_execution_role.role_arn]
    }
  }
}

data "aws_iam_policy_document" "s3_digital_marketing_static_assets_policy_doc" {

  version = "2012-10-17"

  statement {
    sid = "Access-to-specific-VPCE-only"

    actions = local.s3_read_actions

    resources = ["${module.digital_marketing_static_assets_s3.arn}/*"]

    principals {
      type        = "*"
      identifiers = ["*"]
    }

    condition {
      test     = "StringEquals"
      variable = "aws:sourceVpce"
      values   = [aws_vpc_endpoint.digital_marketing_s3.id]
    }
  }

  statement {
    sid     = "CloudFrontAccessGet"
    actions = local.s3_read_actions
    effect  = "Allow"
    resources = ["${module.digital_marketing_static_assets_s3.arn}/*"]
    principals {
      type        = "Service"
      identifiers = ["cloudfront.amazonaws.com"]
    }
    condition {
      test     = "ForAnyValue:StringEquals"
      variable = "aws:sourcearn"
      values   = [
         module.marketing_microsites_cloudfront.cloudfront_distribution_arn,
         module.wheelock_cloudfront.cloudfront_distribution_arn
      ]
    }
  }

  statement {
    sid     = "CloudFrontAccessGetandList"
    actions = local.s3_listbucket_actions
    effect  = "Allow"
    resources = ["${module.digital_marketing_static_assets_s3.arn}"]
    principals {
      type        = "Service"
      identifiers = ["cloudfront.amazonaws.com"]
    }
    condition {
      test     = "ForAnyValue:StringEquals"
      variable = "aws:sourcearn"
      values   = [
        module.marketing_microsites_cloudfront.cloudfront_distribution_arn,
        module.wheelock_cloudfront.cloudfront_distribution_arn
      ]
    }
  }
}

data "aws_iam_policy_document" "digital_marketing_static_assets_bucket_policy_doc" {
  version = "2012-10-17"

  statement {
    sid     = "S3writeAccess"
    effect  = "Allow"
    actions = concat(local.s3_write_actions, local.s3_getobject_actions)
    resources = ["${module.digital_marketing_static_assets_s3.arn}/*"]
  }
}


####################
# Create policy documents for cloudwatch logs
####################
data "aws_iam_policy_document" "digital_marketing_cloudwatch_log_access" {
  version = "2012-10-17"
  statement {
    sid     = "CloudWatchLogManage"
    effect  = "Allow"
    actions = local.cloudwatch_log_write_actions
    resources = [
      "*"
    ]
  }
}

####################
# Cloudwatch access for edge lambda
####################
data "aws_iam_policy_document" "lae_cloudwatch_logs_access_policy_doc" {
  version = "2012-10-17"

  statement {
    sid     = "CloudWatchAccess"
    effect  = "Allow"
    actions = local.cloudwatch_log_write_actions
    resources = [
      "arn:aws:logs:*:*:*"
    ]
  }
}

data "aws_iam_policy_document" "digital_marketing_lambda_execution_access" {
  version = "2012-10-17"

  statement {
    sid     = "LambdaRoles"
    effect  = "Allow"
    actions = local.lambda_actions
    resources = [
      "arn:aws:lambda:${local.aws_region}:${local.aws_account_id.digital_marketing}:function:*"
    ]
  }
}


####################
# Create IAM Policy Document for Secrets Manager Access
####################
data "aws_iam_policy_document" "digital_marketing_secrets_manager_access" {
  version = "2012-10-17"

  statement {
    sid     = "SecretManagerRead"
    effect  = "Allow"
    actions = local.secrets_manager_read_actions

    resources = [
      "arn:aws:secretsmanager:${local.aws_region}:${local.aws_account_id.digital_marketing}:secret:secrets/kv/digital-marketing/app/*",
      "arn:aws:secretsmanager:${local.aws_region}:${local.aws_account_id.digital_marketing}:secret:secrets/kv/digital-marketing/db/*",
      "arn:aws:secretsmanager:${local.aws_region}:${local.aws_account_id.digital_marketing}:secret:secrets/kv/digital-marketing/admin"
    ]
  }
}

data "aws_iam_policy_document" "digital_marketing_parameter_store_access" {
  version = "2012-10-17"

  statement {
    sid     = "SSMRead"
    effect  = "Allow"
    actions = local.ssm_read_actions
    resources = [
      "arn:aws:ssm:${local.aws_region}:${local.aws_account_id.digital_marketing}:parameter/app/*"
    ]
  }
}


data "aws_iam_policy_document" "digital_marketing_cloudwatch_logs_access" {
  version = "2012-10-17"

  statement {
    sid     = "CloudWatchAccess"
    effect  = "Allow"
    actions = local.cloudwatch_log_write_actions
    resources = [
      aws_cloudwatch_log_group.digital_marketing_cloudwatch_log_group.arn
    ]
  }
}

data "aws_iam_policy_document" "digital_marketing_lambda_cloudwatch_access" {
  statement {
    actions = [
      "logs:DescribeLogGroups",
      "logs:PutRetentionPolicy"
    ]

    resources = ["arn:aws:logs:${local.aws_region}:${local.aws_account_id.digital_marketing}:log-group:*"]
  }
}

