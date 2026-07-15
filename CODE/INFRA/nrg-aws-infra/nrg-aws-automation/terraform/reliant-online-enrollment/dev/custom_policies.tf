####################
# Create policy documents for OE Application Runtime Access
# Used in role: svc-nrg-reliant-oe-lambda-execution-role-dev
####################
data "aws_iam_policy_document" "nrg_reliant_oe_api_gateway_access" {
  version = "2012-10-17"

  statement {
    sid     = "APIGatewayRoles"
    effect  = "Allow"
    actions = local.api_gateway_actions
    resources = [
      "arn:aws:apigateway:${local.aws_region}::/restapis/${aws_api_gateway_rest_api.reliant_dev_oe_api_gw.id}/*",
      "arn:aws:apigateway:${local.aws_region}::/restapis/${aws_api_gateway_rest_api.reliant_dev_oe_api_gw.id}",
      "arn:aws:apigateway:${local.aws_region}::/apikeys/*",
      "arn:aws:apigateway:${local.aws_region}::/apikeys"
    ]
  }
}

data "aws_iam_policy_document" "nrg_reliant_oe_dynamodb_access" {
  version = "2012-10-17"

  statement {
    sid     = "DynamoDBRead"
    effect  = "Allow"
    actions = local.dynamodb_read_actions
    resources = [
      "arn:aws:dynamodb:${local.aws_region}:${local.aws_account_id.reliant_dev}:table/Enrollment*",
      "arn:aws:dynamodb:${local.aws_region}:${local.aws_account_id.reliant_dev}:table/Oam*"
    ]
  }

  statement {
    sid     = "DynamoDBWrite"
    effect  = "Allow"
    actions = local.dynamodb_write_actions
    resources = [
      "arn:aws:dynamodb:${local.aws_region}:${local.aws_account_id.reliant_dev}:table/Enrollment*",
      "arn:aws:dynamodb:${local.aws_region}:${local.aws_account_id.reliant_dev}:table/Oam*"
    ]
  }

  statement {
    sid     = "DynamoDBManage"
    effect  = "Allow"
    actions = local.dynamodb_manage_actions
    resources = [
      "arn:aws:dynamodb:${local.aws_region}:${local.aws_account_id.reliant_dev}:table/Enrollment*",
      "arn:aws:dynamodb:${local.aws_region}:${local.aws_account_id.reliant_dev}:table/Oam*"
    ]
  }
}

data "aws_iam_policy_document" "nrg_reliant_oe_parameter_store_access" {
  version = "2012-10-17"

  statement {
    sid     = "SSMRead"
    effect  = "Allow"
    actions = local.ssm_read_actions
    resources = [
      "arn:aws:ssm:${local.aws_region}:${local.aws_account_id.reliant_dev}:parameter/${local.company}-${local.brand}-${local.environment}/${local.project}/*"
    ]
  }
}

data "aws_iam_policy_document" "nrg_reliant_oe_secrets_manager_access" {
  version = "2012-10-17"

  statement {
    sid     = "SecretManagerRead"
    effect  = "Allow"
    actions = local.secrets_manager_read_actions
    resources = [
    "arn:aws:secretsmanager:${local.aws_region}:${local.aws_account_id.reliant_dev}:secret:${local.company}-${local.brand}-${local.project}-${local.environment}-*",
    "arn:aws:secretsmanager:${local.aws_region}:${local.aws_account_id.reliant_dev}:secret:secrets/kv/app/*"]    
  }
}

data "aws_iam_policy_document" "nrg_reliant_oe_iam_access" {
  version = "2012-10-17"

  statement {
    sid     = "PassRoleAccess"
    effect  = "Allow"
    actions = local.iam_pass_role_actions
    resources = [
      module.oe_lambda_deploy_role_dev.role_arn,
      module.oe_lambda_execution_role_dev.role_arn
    ]
  }
}

data "aws_iam_policy_document" "nrg_reliant_oe_lambda_execution_access" {
  version = "2012-10-17"

  statement {
    sid     = "LambdaRoles"
    effect  = "Allow"
    actions = local.lambda_actions
    resources = [
      "arn:aws:lambda:${local.aws_region}:${local.aws_account_id.reliant_dev}:function:*"
    ]
  }
}

data "aws_iam_policy_document" "nrg_reliant_oe_sqs_access" {
  version = "2012-10-17"

  statement {
    sid     = "sqsMessageRoles"
    effect  = "Allow"
    actions = local.sqs_message_actions
    resources = [
      "arn:aws:sqs:${local.aws_region}:${local.aws_account_id.reliant_dev}:*"
    ]
  }
}

data "aws_iam_policy_document" "nrg_reliant_oe_sns_access" {
  version = "2012-10-17"

  statement {
    sid     = "snsTopicRoles"
    effect  = "Allow"
    actions = local.sns_topic_actions
    resources = [
      "arn:aws:sns:${local.aws_region}:${local.aws_account_id.reliant_dev}:*"
    ]
  }
}

data "aws_iam_policy_document" "nrg_reliant_oe_ses_access" {
  version = "2012-10-17"

  statement {
    sid     = "sesSendMailRoles"
    effect  = "Allow"
    actions = local.ses_mail_actions
    resources = [
      "arn:aws:ses:${local.aws_region}:${local.aws_account_id.reliant_dev}:identity/${local.customer_service_email}"
    ]
  }
}

data "aws_iam_policy_document" "nrg_reliant_oe_loggroup_access" {
  version = "2012-10-17"

  statement {
    sid     = "logGroupRoles"
    effect  = "Allow"
    actions = local.cloudwatch_log_write_actions
    resources = [
      "*"
    ]
  }
}

####################
# Create IAM Policy Document for Reliant Dev OE s3 Site Static Assets Bucket VPC Endpoint Access
####################
data "aws_iam_policy_document" "s3_static_assets_policy_doc" {
  statement {
    sid = "Access-to-specific-VPCE-only"

    actions = ["s3:GetObject"]

    resources = [
      "${aws_s3_bucket.reliant_dev_static_assets.arn}/*",
    ]

    principals {
      type        = "*"
      identifiers = ["*"]
    }
    condition {
      test     = "StringEquals"
      variable = "aws:sourceVpce"
      values   = [data.terraform_remote_state.reliant_dev_workspace.outputs.s3_gateway_vpcendpoint]
   }
  }

  statement {
    sid = "CloudFrontAccessGet"

    actions = ["s3:GetObject"]

    effect = "Allow"

    resources = [
      "${aws_s3_bucket.reliant_dev_static_assets.arn}/*",
    ]

    principals {
      type        = "AWS"
      identifiers = module.nrg_reliant_oe_cloudfront.cloudfront_origin_access_identity_iam_arns
    }
  }
}

####################
# Create IAM Policy Document for NRG Dev Ops Bucket to allow access from lambda_at_edge_execution_role  
####################

data "aws_iam_policy_document" "s3_ops_assets_policy_doc" {
  statement {
    sid = "s3OpsAssetsReadAccess"

    actions = local.s3_read_actions

    resources = [
      "${aws_s3_bucket.reliant_dev_digital_ops_assets.arn}/*",
    ]

    principals {
      type        = "AWS"
      identifiers = [module.lambda_at_edge_execution_role_dev.role_arn]
    }
  }
}


####################
# Create IAM Policy Document for s3 Shop Reliant Static Assets Bucket VPC Endpoint Access
####################
data "aws_iam_policy_document" "shop_reliant_s3_static_assets_policy_doc" {
  statement {
    sid = "Access-to-specific-VPCE-only"

    actions = ["s3:GetObject"]

    resources = [
      "${aws_s3_bucket.shop_reliant_dev_static_assets.arn}/*"
    ]

    principals {
      type        = "*"
      identifiers = ["*"]
    }

    condition {
      test     = "StringEquals"
      variable = "aws:sourceVpce"
      values   = [data.terraform_remote_state.reliant_dev_workspace.outputs.s3_gateway_vpcendpoint]    
      }
  }

  statement {
    sid = "CloudFrontAccessGet"

    actions = ["s3:GetObject", "s3:ListBucket"]

    effect = "Allow"

    resources = [
      "${aws_s3_bucket.shop_reliant_dev_static_assets.arn}/*",
      "${aws_s3_bucket.shop_reliant_dev_static_assets.arn}",
    ]

    principals {
      type        = "AWS"
      identifiers = module.nrg_shop_reliant_cloudfront.cloudfront_origin_access_identity_iam_arns
    }
  }
}

####################
# Create IAM Policy Document for s3 Online Enrollment Artifacts Bucket VPC Endpoint Access
####################
data "aws_iam_policy_document" "nrg_reliant_s3_oe_artifacts" {

  statement {
    sid = "Access-to-specific-VPCE-only"

    actions = concat(
      local.s3_read_actions,
      local.s3_write_actions
    )

    resources = ["${aws_s3_bucket.reliant_dev_oe_artifacts.arn}/*"]

    principals {
      type        = "*"
      identifiers = ["*"]
    }

    condition {
      test     = "StringEquals"
      variable = "aws:sourceVpce"
      values   = [data.terraform_remote_state.reliant_dev_workspace.outputs.s3_gateway_vpcendpoint]    
      }
  }
}
####################
# Create IAM Policy Document for Runtime role to read Online Enrollment Plan Documents s3 Bucket
####################
data "aws_iam_policy_document" "nrg_reliant_s3_oe_plan_documents" {
  statement {
    sid = "ApiGwS3IntegrationReadWriteAccess"

    actions = concat(
      local.s3_read_actions,
      local.s3_write_actions
    )

    resources = ["${aws_s3_bucket.reliant_dev_oe_plan_documents.arn}/*"]

  }

  statement {
    sid = "ApiGwS3IntegrationListAccess"

    actions = local.s3_list_bucket

    resources = ["${aws_s3_bucket.reliant_dev_oe_plan_documents.arn}*"]

  }
}

####################
# Create IAM Policy Document for s3 Online Enrollment Plan Documents Bucket (Bucket Policy) VPC Endpoint Access
####################
data "aws_iam_policy_document" "nrg_reliant_s3_oe_plan_documents_bucket_policy" {
 
  statement {
    sid = "Access-to-specific-VPCE-only"

    actions = concat(
      local.s3_read_actions,
      local.s3_write_actions
    )

    resources = ["${aws_s3_bucket.reliant_dev_oe_plan_documents.arn}/*"]

    principals {
      type        = "*"
      identifiers = ["*"]
    }
    condition {
      test     = "StringEquals"
      variable = "aws:sourceVpce"
      values   = [data.terraform_remote_state.reliant_dev_workspace.outputs.s3_gateway_vpcendpoint]    
      }
  }
}

####################
# Create IAM Policy Document for s3 Logs Bucket VPC Endpoint Access
####################
data "aws_iam_policy_document" "s3_logs_policy_doc" {
  statement {
    sid = "Access-to-specific-VPCE-only"

    actions = ["s3:GetObject"]

    effect = "Allow"

    resources = [
      "${aws_s3_bucket.reliant_dev_oe_logs.arn}/*"
    ]

    principals {
      type        = "*"
      identifiers = ["*"]
    }

    condition {
      test     = "StringEquals"
      variable = "aws:sourceVpce"
      values   = [data.terraform_remote_state.reliant_dev_workspace.outputs.s3_gateway_vpcendpoint]    
      }
  }
}
####################
# Create IAM Policy Document for AWS KMS policy to allow KMS IAM policies
####################
data "aws_iam_policy_document" "nrg_reliant_dev_kms_main_policy" {
  statement {
    sid = "KMSRoot"

    effect = "Allow"

    actions = local.kms_full_access
    resources = [
      "*"
    ]

    principals {
      type = "AWS"
      identifiers = [
        "arn:aws:iam::${local.aws_account_id.reliant_dev}:root"
      ]
    }
  }

  statement {
    sid = "OELambdaExecutionRole"

    effect = "Allow"

    actions = local.kms_actions
    resources = [
      "*"
    ]

    principals {
      type = "AWS"
      identifiers = [
        module.oe_lambda_execution_role_dev.role_arn
      ]
    }
  }
}
