####################
# Create policy documents for SimplySmart Application Runtime Access
# Used in role: svc-nrg-nei-simplysmart-lambda-execution-role-stage
####################
data "aws_iam_policy_document" "nrg_nei_simplysmart_api_gateway_access" {
  version = "2012-10-17"

  statement {
    sid     = "APIGatewayRoles"
    effect  = "Allow"
    actions = local.api_gateway_actions
    resources = [
      "arn:aws:apigateway:${local.aws_region}::/restapis/${aws_api_gateway_rest_api.nrg_nei_private_api_gw.id}/*",
      "arn:aws:apigateway:${local.aws_region}::/restapis/${aws_api_gateway_rest_api.nrg_nei_private_api_gw.id}"
    ]
  }
}

data "aws_iam_policy_document" "nrg_nei_simplysmart_parameter_store_access" {
  version = "2012-10-17"

  statement {
    sid     = "SSMRead"
    effect  = "Allow"
    actions = local.ssm_read_actions
    resources = [
      "arn:aws:ssm:${local.aws_region}:${local.aws_account_id.nei_stage}:parameter/${local.company}-${local.brand}-${local.environment}/${local.project}/*"
    ]
  }
}

data "aws_iam_policy_document" "nrg_nei_simplysmart_secrets_manager_access" {
  version = "2012-10-17"

  statement {
    sid     = "SecretManagerRead"
    effect  = "Allow"
    actions = local.secrets_manager_read_actions
    resources = [
    "arn:aws:secretsmanager:${local.aws_region}:${local.aws_account_id.nei_stage}:secret:${local.company}-${local.brand}-${local.project}-${local.environment}-*"]
  }
}

data "aws_iam_policy_document" "nrg_nei_simplysmart_lambda_execution_access" {
  version = "2012-10-17"

  statement {
    sid     = "LambdaRoles"
    effect  = "Allow"
    actions = local.lambda_actions
    resources = [
      "arn:aws:lambda:${local.aws_region}:${local.aws_account_id.nei_stage}:function:*"
    ]
  }
}

data "aws_iam_policy_document" "nrg_nei_simplysmart_sns_access" {
  version = "2012-10-17"

  statement {
    sid     = "snsTopicRoles"
    effect  = "Allow"
    actions = local.sns_topic_actions
    resources = [
      "arn:aws:sns:${local.aws_region}:${local.aws_account_id.nei_stage}:*"
    ]
  }
}

data "aws_iam_policy_document" "nrg_nei_simplysmart_ses_access" {
  version = "2012-10-17"

  statement {
    sid     = "sesSendMailRoles"
    effect  = "Allow"
    actions = local.ses_mail_actions
    resources = [
      "arn:aws:ses:${local.aws_region}:${local.aws_account_id.nei_stage}:identity/${local.customer_care_email}"
    ]
  }
}

####################
# Create IAM Policy Document for s3 www Bucket that is applied to the S3 bucket policy
####################
data "aws_iam_policy_document" "nrg_nei_simplysmart_s3_www_policy_doc" {
  statement {
    sid = "SimplySmartS3WWWBucketPolicy"

    actions = concat(local.s3_read_object_actions, local.s3_write_object_actions)

    resources = ["${aws_s3_bucket.nrg_nei_stage_www.arn}/*"]

    principals {
      type        = "*"
      identifiers = ["*"]
    }

    condition {
      test     = "StringEquals"
      variable = "aws:sourceVpce"
      values   = ["${aws_vpc_endpoint.nei_stage_s3.id}"]
    }
  }
}

####################
# Create IAM Policy Document for s3 admin Bucket that is applied to the S3 bucket policy
####################
data "aws_iam_policy_document" "nrg_nei_simplysmart_s3_admin_policy_doc" {
  statement {
    sid = "SimplySmartS3AdminBucketPolicy"

    actions = concat(local.s3_read_object_actions, local.s3_write_object_actions)

    resources = ["${aws_s3_bucket.nrg_nei_stage_admin.arn}/*"]

    principals {
      type        = "*"
      identifiers = ["*"]
    }

    condition {
      test     = "StringEquals"
      variable = "aws:sourceVpce"
      values   = ["${aws_vpc_endpoint.nei_stage_s3.id}"]
    }
  }
}

####################
# Create IAM Policy Document for s3 Urjanet Bucket that is applied to the S3 bucket policy
####################
data "aws_iam_policy_document" "nrg_nei_simplysmart_s3_urjanet_policy_doc" {
  statement {
    sid = "SimplySmartS3UrjanetBucketPolicy"

    actions = concat(local.s3_read_object_actions, local.s3_write_object_actions)

    resources = ["${aws_s3_bucket.nrg_nei_stage_urjanet.arn}/*"]

    principals {
      type        = "*"
      identifiers = ["*"]
    }

    condition {
      test     = "StringEquals"
      variable = "aws:sourceVpce"
      values   = ["${aws_vpc_endpoint.nei_stage_s3.id}"]
    }
  }

  statement {
    sid = "UrjanetCrossAccountRoleAccess"

    effect = "Allow"

    actions = [
      "s3:GetObject",
      "s3:PutObjectAcl"
    ]

    resources = ["${aws_s3_bucket.nrg_nei_stage_urjanet.arn}/*"]

    principals {
      type        = "AWS"
      identifiers = ["${local.urjanet_iam_role}"]
    }
  }

  statement {
    sid = "UrjanetCrossAccountRoleAccessPut"

    effect = "Allow"

    actions = [
      "s3:PutObject"
    ]

    resources = ["${aws_s3_bucket.nrg_nei_stage_urjanet.arn}/*"]

    principals {
      type        = "AWS"
      identifiers = ["${local.urjanet_iam_role}"]
    }

    condition {
      test     = "StringEquals"
      variable = "s3:x-amz-acl"
      values   = ["bucket-owner-full-control"]
    }
  }
}

####################
# Create IAM Policy Document for Private API Gateway Resource Policy
####################
data "aws_iam_policy_document" "nrg_nei_simplysmart_private_api_gw_policy_doc" {
  statement {
    sid = "APIGatewayResourcePolicy"

    actions = ["execute-api:Invoke"]

    resources = ["${aws_api_gateway_rest_api.nrg_nei_private_api_gw.execution_arn}/*"]

    principals {
      type        = "*"
      identifiers = ["*"]
    }

    condition {
      test     = "StringEquals"
      variable = "aws:sourceVpce"
      values   = ["${aws_vpc_endpoint.nei_stage_private_api_gw.id}"]
    }
  }
}

####################
# Create IAM Policy Document for ec2 Instances to Write Logs to CloudWatch
####################
data "aws_iam_policy_document" "nrg_nei_simplysmart_ec2_cloudwatch_access" {
  statement {
    sid = "ec2CloudWatchAccess"

    effect = "Allow"

    actions = local.cloudwatch_log_write_actions
    resources = [
      "*"
    ]
  }
}
