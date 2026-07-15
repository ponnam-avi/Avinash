data "aws_iam_policy_document" "apigateway_manage_base_policy" {
  version = "2012-10-17"

  statement {
    sid     = "APIGatewayManageRoles"
    effect  = "Allow"
    actions = local.apigateway_manage_actions
    resources = [
      "arn:aws:apigateway:*::/apikeys",
      "arn:aws:apigateway:*::/apikeys/*",
      "arn:aws:apigateway:*::/usageplans",
      "arn:aws:apigateway:*::/usageplans/*",
      "arn:aws:apigateway:*::/usageplans/*/keys"
    ]
  }
}

data "aws_iam_policy_document" "cloudformation_manage_base_policy" {
  version = "2012-10-17"

  statement {
    sid     = "CloudFormationRead"
    effect  = "Allow"
    actions = local.cloudformation_read_actions
    resources = [
      "*"
    ]
  }

  statement {
    sid     = "CloudFormationWrite"
    effect  = "Allow"
    actions = local.cloudformation_write_actions
    resources = [
      "*"
    ]
  }
}

data "aws_iam_policy_document" "cloudtrail_read_base_policy" {
  version = "2012-10-17"

  statement {
    sid     = "CloudTrailManageRoles"
    effect  = "Allow"
    actions = local.cloudtrail_read_actions
    resources = [
      "*"
    ]
  }
}

data "aws_iam_policy_document" "cloudwatch_events_manage_base_policy" {
  version = "2012-10-17"

  statement {
    sid     = "CloudWatchManageRoles"
    effect  = "Allow"
    actions = local.cloudwatch_events_manage_actions
    resources = [
      "*"
    ]
  }
}

data "aws_iam_policy_document" "cloudwatch_alarms_manage_base_policy" {
  version = "2012-10-17"

  statement {
    sid     = "ManageCloudWatchAlarms"
    effect  = "Allow"
    actions = local.cloudwatch_alarms_manage_actions
    resources = [
      "*"
    ]
  }
}

data "aws_iam_policy_document" "cloudwatch_logs_filters_manage_base_policy" {
  version = "2012-10-17"

  statement {
    sid     = "ManageCloudWatchLogsFilters"
    effect  = "Allow"
    actions = local.cloudwatch_logs_filters_manage_actions
    resources = [
      "*"
    ]
  }
}

data "aws_iam_policy_document" "cloudwatch_logs_manage_base_policy" {
  version = "2012-10-17"

  statement {
    sid     = "ManageCloudWatchLogsFilters"
    effect  = "Allow"
    actions = local.cloudwatch_logs_limited_access
    resources = [
      "*"
    ]
  }
}

data "aws_iam_policy_document" "cloudwatch_queries_manage_base_policy" {
  version = "2012-10-17"

  statement {
    sid     = "ManageCloudWatchQueries"
    effect  = "Allow"
    actions = local.cloudwatch_logs_queries_manage_actions
    resources = [
      "*"
    ]
  }
}

data "aws_iam_policy_document" "ec2_read_base_policy" {
  version = "2012-10-17"

  statement {
    sid     = "Ec2Read"
    effect  = "Allow"
    actions = local.ec2_read_actions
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
    actions = local.ec2_manage_actions
    resources = [
      "*"
    ]
  }
}

data "aws_iam_policy_document" "iam_read_base_policy" {
  version = "2012-10-17"

  statement {
    sid     = "IamRead"
    effect  = "Allow"
    actions = local.iam_read_actions
    resources = [
      "*"
    ]
  }
}

data "aws_iam_policy_document" "iam_roles_read_base_policy" {
  version = "2012-10-17"

  statement {
    sid     = "IamReadRoles"
    effect  = "Allow"
    actions = local.iam_read_roles_actions
    resources = [
      "*"
    ]
  }
}

data "aws_iam_policy_document" "iam_roles_attach_base_policy" {
  version = "2012-10-17"

  statement {
    sid     = "IamAttachRoles"
    effect  = "Allow"
    actions = local.iam_attach_roles_actions
    resources = [
      "*"
    ]
  }
}

data "aws_iam_policy_document" "lambda_manage_base_policy" {
  version = "2012-10-17"

  statement {
    sid     = "LambdaManage"
    effect  = "Allow"
    actions = local.lambda_manage_actions
    resources = [
      "arn:aws:lambda:*:*:function:*",
      "arn:aws:lambda:*:*:layer:*"
    ]
  }

  statement {
    sid     = "LambdaManageAllResources"
    effect  = "Allow"
    actions = ["lambda:ListLayerVersions"]
    resources = [
      "*"
    ]
  }
}

data "aws_iam_policy_document" "lambda_eventsource_base_policy" {
  version = "2012-10-17"

  statement {
    sid     = "ManageLambdaEventSource"
    effect  = "Allow"
    actions = local.lambda_eventsource_actions
    resources = [
      "*"
    ]
  }
}

data "aws_iam_policy_document" "state_machine_manage_base_policy" {
  version = "2012-10-17"

  statement {
    sid     = "StateMachineManage"
    effect  = "Allow"
    actions = local.state_machine_manage_actions
    resources = [
      "arn:aws:states:*:*:*"
    ]
  }
}

data "aws_iam_policy_document" "s3_deploy_base_policy" {
  version = "2012-10-17"
  statement {
    sid    = "S3GlobalRead"
    effect = "Allow"
    actions = [
      "s3:GetBucketLocation",
      "s3:GetAccessPoint",
      "s3:GetAccountPublicAccessBlock",
      "s3:ListAccessPoints",
      "s3:ListJobs",
      "s3:ListAllMyBuckets"
    ]
    resources = ["*"]
  }

  statement {
    sid     = "S3ReadObject"
    effect  = "Allow"
    actions = local.s3_read_object_actions
    resources = [
      "arn:aws:s3:::randoma1b2c3d4e5f6g7h8i9j10/*"
    ]
  }

  statement {
    sid     = "S3WriteObject"
    effect  = "Allow"
    actions = local.s3_write_object_actions
    resources = [
      "arn:aws:s3:::randoma1b2c3d4e5f6g7h8i9j10/*"
    ]
  }

  statement {
    sid    = "S3ListBucket"
    effect = "Allow"
    actions = [
      "s3:ListBucket"
    ]
    resources = [
      "arn:aws:s3:::randoma1b2c3d4e5f6g7h8i9j10/*"
    ]
  }
}


data "aws_iam_policy_document" "s3_deploy_base_policy_business_oam" {
  version = "2012-10-17"
  statement {
    sid    = "S3GlobalRead"
    effect = "Allow"
    actions = [
      "s3:GetBucketLocation",
      "s3:GetAccessPoint",
      "s3:GetAccountPublicAccessBlock",
      "s3:ListAccessPoints",
      "s3:ListJobs",
      "s3:ListAllMyBuckets"
    ]
    resources = ["*"]
  }

  statement {
    sid     = "S3ReadObject"
    effect  = "Allow"
    actions = local.s3_read_object_actions
    resources = [
      "arn:aws:s3:::awu1-s3-business-oam-dev-nrg-sam-artifacts/*"
    ]
  }

  statement {
    sid     = "S3WriteObject"
    effect  = "Allow"
    actions = local.s3_write_object_actions
    resources = [
      "arn:aws:s3:::awu1-s3-business-oam-dev-nrg-sam-artifacts/*"
    ]
  }

  statement {
    sid    = "S3ListBucket"
    effect = "Allow"
    actions = [
      "s3:ListBucket"
    ]
    resources = [
      "arn:aws:s3:::awu1-s3-business-oam-dev-nrg-sam-artifacts/*"
    ]
  }
}

data "aws_iam_policy_document" "sns_manage_base_policy" {
  version = "2012-10-17"

  statement {
    sid     = "snsManageRoles"
    effect  = "Allow"
    actions = local.sns_manage_actions
    resources = [
      "*"
    ]
  }
}

data "aws_iam_policy_document" "sqs_manage_base_policy" {
  version = "2012-10-17"

  statement {
    sid     = "sqsManageRoles"
    effect  = "Allow"
    actions = local.sqs_manage_actions
    resources = [
      "*"
    ]
  }
}
