####################
# Create policy documents for DE Canada account Application Runtime Access
# Used in role: svc-nrg-de-canada-lambda-execution-role-dev
####################
data "aws_iam_policy_document" "de_canada_api_gateway_access" {
  version = "2012-10-17"

  statement {
    sid     = "AccountAPIGatewayRoles"
    effect  = "Allow"
    actions = local.api_gateway_actions
    resources = concat([
      "arn:aws:apigateway:${local.aws_region}::/restapis/${aws_api_gateway_rest_api.de_canada_dev_account_api_gw.id}/*",
      "arn:aws:apigateway:${local.aws_region}::/restapis/${aws_api_gateway_rest_api.de_canada_dev_account_api_gw.id}",
      "arn:aws:apigateway:${local.aws_region}::/restapis/${aws_api_gateway_rest_api.de_canada_dev_shop_api_gw.id}/*",
      "arn:aws:apigateway:${local.aws_region}::/restapis/${aws_api_gateway_rest_api.de_canada_dev_shop_api_gw.id}",
      "arn:aws:apigateway:${local.aws_region}::/apikeys",
      "arn:aws:apigateway:${local.aws_region}::/apikeys/*"
    ],
    [
      for api_gateway_id in values(module.de_canada_mobile_apis_public_apigw)[*]["id"] :
      "arn:aws:apigateway:${local.aws_region}::/restapis/${api_gateway_id}"
      ], [
      for api_gateway_id in values(module.de_canada_mobile_apis_public_apigw)[*]["id"] :
      "arn:aws:apigateway:${local.aws_region}::/restapis/${api_gateway_id}/*"
    ])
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
      "${aws_s3_bucket.de_canada_dev_digital_ops_assets.arn}/*",
    ]

    principals {
      type        = "AWS"
      identifiers = [module.lambda_at_edge_execution_role_dev.role_arn]
    }
  }
}

data "aws_iam_policy_document" "de_canada_cognito_userpool_access" {
  version = "2012-10-17"

  statement {
    sid     = "CognitoUserPoolRead"
    effect  = "Allow"
    actions = local.cognito_read_actions
    resources = [
      "arn:aws:cognito-idp:${local.aws_region}:${local.aws_account_id.de_canada_dev}:userpool/${aws_cognito_user_pool.de_canada_ders_user_pool.id}",
      "arn:aws:cognito-idp:${local.aws_region}:${local.aws_account_id.de_canada_dev}:userpool/${aws_cognito_user_pool.de_canada_dep_user_pool.id}"
    ]
  }

  statement {
    sid     = "CognitoUserPoolWrite"
    effect  = "Allow"
    actions = local.cognito_write_actions
    resources = [
      "arn:aws:cognito-idp:${local.aws_region}:${local.aws_account_id.de_canada_dev}:userpool/${aws_cognito_user_pool.de_canada_ders_user_pool.id}",
      "arn:aws:cognito-idp:${local.aws_region}:${local.aws_account_id.de_canada_dev}:userpool/${aws_cognito_user_pool.de_canada_dep_user_pool.id}"
    ]
  }
}

data "aws_iam_policy_document" "de_canada_dynamodb_access" {
  version = "2012-10-17"

  statement {
    sid     = "DynamoDBRead"
    effect  = "Allow"
    actions = local.dynamodb_read_actions
    resources = [
      "arn:aws:dynamodb:${local.aws_region}:${local.aws_account_id.de_canada_dev}:table/Enrollment*",
      "arn:aws:dynamodb:${local.aws_region}:${local.aws_account_id.de_canada_dev}:table/Cognito*"
    ]
  }

  statement {
    sid     = "DynamoDBWrite"
    effect  = "Allow"
    actions = local.dynamodb_write_actions
    resources = [
      "arn:aws:dynamodb:${local.aws_region}:${local.aws_account_id.de_canada_dev}:table/Enrollment*",
      "arn:aws:dynamodb:${local.aws_region}:${local.aws_account_id.de_canada_dev}:table/Cognito*"
    ]
  }

  statement {
    sid     = "DynamoDBManage"
    effect  = "Allow"
    actions = local.dynamodb_manage_actions
    resources = [
      "arn:aws:dynamodb:${local.aws_region}:${local.aws_account_id.de_canada_dev}:table/Enrollment*",
      "arn:aws:dynamodb:${local.aws_region}:${local.aws_account_id.de_canada_dev}:table/Cognito*"
    ]
  }
}

data "aws_iam_policy_document" "de_canada_parameter_store_access" {
  version = "2012-10-17"

  statement {
    sid     = "SSMRead"
    effect  = "Allow"
    actions = local.ssm_read_actions
    resources = [
      "arn:aws:ssm:${local.aws_region}:${local.aws_account_id.de_canada_dev}:parameter/${local.company}-${local.brand}-${local.project}-${local.environment}/oe/*",
      "arn:aws:ssm:${local.aws_region}:${local.aws_account_id.de_canada_dev}:parameter/app/*"
    ]
  }
}

data "aws_iam_policy_document" "de_canada_secrets_manager_access" {
  version = "2012-10-17"

  statement {
    sid     = "SecretManagerRead"
    effect  = "Allow"
    actions = local.secrets_manager_read_actions
    resources = [
      "arn:aws:secretsmanager:${local.aws_region}:${local.aws_account_id.de_canada_dev}:secret:secrets/kv/spec/*",
      "arn:aws:secretsmanager:${local.aws_region}:${local.aws_account_id.de_canada_dev}:secret:secrets/kv/${local.company}-${local.brand}-${local.project}-app-*",
      "arn:aws:secretsmanager:${local.aws_region}:${local.aws_account_id.de_canada_dev}:secret:secrets/kv/${local.company}-${local.brand}-${local.project}-choice-creds*",
      "arn:aws:secretsmanager:${local.aws_region}:${local.aws_account_id.de_canada_dev}:secret:secrets/kv/${local.company}-${local.brand}-${local.project}-aos-creds*",
      "arn:aws:secretsmanager:${local.aws_region}:${local.aws_account_id.de_canada_dev}:secret:secrets/kv/oam/*",
      "arn:aws:secretsmanager:${local.aws_region}:${local.aws_account_id.de_canada_dev}:secret:secrets/kv/oe/*",
      "arn:aws:secretsmanager:${local.aws_region}:${local.aws_account_id.de_canada_dev}:secret:secrets/kv/mobile-api/*"
    ]
  }
}


data "aws_iam_policy_document" "de_canada_oe_opensearch_http_access" {
  version = "2012-10-17"

  statement {
    sid     = "OpenSearchHTTPActions"
    effect  = "Allow"
    actions = local.opensearch_http_actions
    resources = [
      "arn:aws:es:${local.aws_region}:${local.aws_account_id.de_canada_dev}:domain/${aws_opensearch_domain.oe_aos.domain_name}/*"
    ]
  }
}

data "aws_iam_policy_document" "de_canada_ses_access" {
  version = "2012-10-17"

  statement {
    sid     = "sesSendMailRoles"
    effect  = "Allow"
    actions = local.ses_mail_actions
    resources = [
      "arn:aws:ses:${local.aws_region}:${local.aws_account_id.de_canada_dev}:identity/*"
    ]
  }
  statement {
    sid     = "ses"
    effect  = "Allow"
    actions = local.ses_actions
    resources = [
      "arn:aws:ses:${local.aws_region}:${local.aws_account_id.de_canada_dev}:identity/*",
      "arn:aws:ses:${local.aws_region}:${local.aws_account_id.de_canada_dev}:template/*"
    ]
  }
}

data "aws_iam_policy_document" "de_canada_sns_access" {
  version = "2012-10-17"

  statement {
    sid     = "snsTopicRoles"
    effect  = "Allow"
    actions = local.sns_topic_actions
    resources = [
      "arn:aws:sns:${local.aws_region}:${local.aws_account_id.de_canada_dev}:*"
    ]
  }
}

data "aws_iam_policy_document" "de_canada_sqs_access" {
  version = "2012-10-17"

  statement {
    sid     = "sqsMessageRoles"
    effect  = "Allow"
    actions = local.sqs_message_actions
    resources = [
      "arn:aws:sqs:${local.aws_region}:${local.aws_account_id.de_canada_dev}:*"
    ]
  }
}

data "aws_iam_policy_document" "de_canada_iam_passrole_access" {
  version = "2012-10-17"

  statement {
    sid     = "PassRoleAccess"
    effect  = "Allow"
    actions = local.iam_pass_role_actions
    resources = [
      module.de_canada_dev_lambda_deploy_role.role_arn,
      module.de_canada_dev_lambda_execution_role.role_arn
    ]
  }
}

data "aws_iam_policy_document" "de_canada_lambda_execution_access" {
  version = "2012-10-17"

  statement {
    sid     = "LambdaRoles"
    effect  = "Allow"
    actions = local.lambda_actions
    resources = [
      "arn:aws:lambda:${local.aws_region}:${local.aws_account_id.de_canada_dev}:function:*"
    ]
  }
  statement {
    sid     = "S3BusinessReportAssetsAccess"
    effect  = "Allow"
    actions = concat(local.s3_read_actions,local.s3_write_actions,local.s3_list_bucket)
    resources = [module.de_canada_dev_business_report_assets.arn,"${module.de_canada_dev_business_report_assets.arn}/*"]
 }
}


####################
# Create IAM Policy Document for s3 Online Enrollment DEP (Deredulated) Plan Documents Bucket (Bucket Policy) VPC Endpoint Access
####################
data "aws_iam_policy_document" "de_canada_dev_shop_dep_s3_static_assets_policy_doc" {
  statement {
    sid       = "DECanadaShopDepS3WWWPolicy"
    actions   = ["s3:GetObject"]
    effect    = "Allow"
    resources = ["${aws_s3_bucket.de_canada_dev_shop_dep_static_assets.arn}/*"]
    principals {
      type        = "*"
      identifiers = ["*"]
    }
    condition {
      test     = "StringEquals"
      variable = "aws:sourceVpce"
      values   = [aws_vpc_endpoint.de_canada_dev_s3.id]
    }
  }

  statement {
    sid     = "CloudFrontAccessGet"
    actions = ["s3:GetObject"]
    effect  = "Allow"
    resources = [
      "${aws_s3_bucket.de_canada_dev_shop_dep_static_assets.arn}/*"
    ]
    principals {
      type        = "Service"
      identifiers = ["cloudfront.amazonaws.com"]
    }
    condition {
      test     = "ForAnyValue:StringEquals"
      variable = "aws:sourcearn"
      values   = [module.de_canada_dev_shop_cloudfront.cloudfront_distribution_arn]
    }
  }

  statement {
    sid     = "CloudFrontAccessList"
    actions = ["s3:ListBucket"]
    effect  = "Allow"
    resources = [
      aws_s3_bucket.de_canada_dev_shop_dep_static_assets.arn
    ]
    principals {
      type        = "Service"
      identifiers = ["cloudfront.amazonaws.com"]
    }
    condition {
      test     = "ForAnyValue:StringEquals"
      variable = "aws:sourcearn"
      values   = [module.de_canada_dev_shop_cloudfront.cloudfront_distribution_arn]
    }
  }
}

####################
# Create IAM Policy Document for s3 Online Enrollment DERS (Redulated) Plan Documents Bucket (Bucket Policy) VPC Endpoint Access
####################
data "aws_iam_policy_document" "de_canada_dev_shop_ders_s3_static_assets_policy_doc" {
  statement {
    sid       = "DECanadaShopDersS3WWWPolicy"
    actions   = ["s3:GetObject"]
    effect    = "Allow"
    resources = ["${aws_s3_bucket.de_canada_dev_shop_ders_static_assets.arn}/*"]
    principals {
      type        = "*"
      identifiers = ["*"]
    }
    condition {
      test     = "StringEquals"
      variable = "aws:sourceVpce"
      values   = [aws_vpc_endpoint.de_canada_dev_s3.id]
    }
  }

  statement {
    sid     = "CloudFrontAccessGet"
    actions = ["s3:GetObject"]
    effect  = "Allow"
    resources = [
      "${aws_s3_bucket.de_canada_dev_shop_ders_static_assets.arn}/*"
    ]
    principals {
      type        = "Service"
      identifiers = ["cloudfront.amazonaws.com"]
    }
    condition {
      test     = "ForAnyValue:StringEquals"
      variable = "aws:sourcearn"
      values   = [module.de_canada_dev_shop_cloudfront.cloudfront_distribution_arn]
    }
  }

  statement {
    sid     = "CloudFrontAccessList"
    actions = ["s3:ListBucket"]
    effect  = "Allow"
    resources = [
      aws_s3_bucket.de_canada_dev_shop_ders_static_assets.arn
    ]
    principals {
      type        = "Service"
      identifiers = ["cloudfront.amazonaws.com"]
    }
    condition {
      test     = "ForAnyValue:StringEquals"
      variable = "aws:sourcearn"
      values   = [module.de_canada_dev_shop_cloudfront.cloudfront_distribution_arn]
    }
  }
}


####################
# Create IAM Policy Document for s3 Online Account Management Documents Bucket (Bucket Policy) VPC Endpoint Access
####################
data "aws_iam_policy_document" "de_canada_dev_account_s3_static_assets_policy_doc" {
  statement {
    sid = "DECanadaAccountS3WWWPolicy"

    actions = ["s3:GetObject"]

    effect = "Allow"

    resources = ["${aws_s3_bucket.de_canada_dev_account_static_assets.arn}/*"]

    principals {
      type        = "*"
      identifiers = ["*"]
    }

    condition {
      test     = "StringEquals"
      variable = "aws:sourceVpce"
      values   = [aws_vpc_endpoint.de_canada_dev_s3.id]
    }
  }

  statement {
    sid = "CloudFrontAccessGet"

    actions = ["s3:GetObject"]

    effect = "Allow"

    resources = [
      "${aws_s3_bucket.de_canada_dev_account_static_assets.arn}/*"
    ]

    principals {
      type        = "AWS"
      identifiers = module.de_canada_account_dev_cloudfront.cloudfront_origin_access_identity_iam_arns
    }
  }
  statement {
    sid = "CloudFrontAccessList"

    actions = ["s3:ListBucket"]

    effect = "Allow"

    resources = [
      aws_s3_bucket.de_canada_dev_account_static_assets.arn
    ]

    principals {
      type        = "AWS"
      identifiers = module.de_canada_account_dev_cloudfront.cloudfront_origin_access_identity_iam_arns
    }
  }

}


data "aws_iam_policy_document" "de_canada_cloudwatch_logs_access" {
  version = "2012-10-17"

  statement {
    sid     = "CloudWatchAccess"
    effect  = "Allow"
    actions = local.cloudwatch_log_write_actions
    resources = [
      aws_cloudwatch_log_group.de_canada_cloudwatch_log_group.arn
    ]
  }
}

####################
# Create IAM Policy Document for s3 Online Enrollment Artifacts Bucket VPC Endpoint Access
####################
data "aws_iam_policy_document" "nrg_de_canada_dev_s3_oe_artifacts" {
  statement {
    sid = "Access-to-specific-VPCE-only"

    actions = concat(
      local.s3_read_actions,
      local.s3_write_actions
    )

    resources = ["${aws_s3_bucket.de_canada_dev_oe_artifacts.arn}/*"]

    principals {
      type        = "*"
      identifiers = ["*"]
    }

    condition {
      test     = "StringEquals"
      variable = "aws:sourceVpce"
      values   = [aws_vpc_endpoint.de_canada_dev_s3.id]
    }
  }
}

####################
# Create IAM Policy Document for s3 Online Enrollment Regulated Artifacts Bucket VPC Endpoint Access
####################
data "aws_iam_policy_document" "nrg_de_canada_dev_s3_oe_reg_artifacts" {
  statement {
    sid = "Access-to-specific-VPCE-only"

    actions = concat(
      local.s3_read_actions,
      local.s3_write_actions
    )

    resources = ["${aws_s3_bucket.de_canada_dev_oe_reg_artifacts.arn}/*"]

    principals {
      type        = "*"
      identifiers = ["*"]
    }

    condition {
      test     = "StringEquals"
      variable = "aws:sourceVpce"
      values   = [aws_vpc_endpoint.de_canada_dev_s3.id]
    }
  }
}

####################
# Create IAM Policy Document for OpenSearch Domain Access Policy
####################
data "aws_iam_policy_document" "de_canada_dev_opensearch_policy_doc" {
  statement {
    sid = "Access-to-specific-VPCE-only"

    actions = ["es:*"]

    resources = ["arn:aws:es:${local.aws_region}:${local.aws_account_id.de_canada_dev}:domain/${aws_opensearch_domain.oe_aos.domain_name}/*"]

    principals {
      type        = "*"
      identifiers = ["*"]
    }
  }
}
####################
# Create IAM Policy Document for OpenSearch to Write Logs to CloudWatch
####################
data "aws_iam_policy_document" "de_canada_dev_aos_cloudwatch_access" {
  statement {
    actions = [
      "logs:CreateLogStream",
      "logs:PutLogEvents",
      "logs:PutLogEventsBatch",
    ]

    resources = ["arn:aws:logs:*"]

    principals {
      identifiers = ["es.amazonaws.com"]
      type        = "Service"
    }
  }
}

data "aws_iam_policy_document" "de_canada_dev_lambda_cloudwatch_access" {
  statement {
    actions = [
      "logs:DescribeLogGroups",
      "logs:PutRetentionPolicy"
    ]

    resources = ["arn:aws:logs:${local.aws_region}:${local.aws_account_id.de_canada_dev}:log-group:*"]
  }
}

####################
# Create IAM Policy Document for DE Canada OAM Users Reports Bucket to allow access from lambda_execution_role  
####################
data "aws_iam_policy_document" "de_canada_dev_s3_access" {
  statement {
    sid = "decanadaS3ReadWriteAccess"

    actions = concat(
      local.s3_read_actions,
      local.s3_write_actions
    )

    resources = [
      "arn:aws:s3:::${local.ccoe_naming_standards.site}-s3-${local.environment}-${local.project}-oam-users-reports/",
      "arn:aws:s3:::${local.ccoe_naming_standards.site}-s3-${local.environment}-${local.project}-oam-users-reports/*"
    ]
  }

    statement {
    sid = "decanadaS3ListAccess"

    actions = local.s3_list_bucket

    resources = [
      "arn:aws:s3:::${local.ccoe_naming_standards.site}-s3-${local.environment}-${local.project}-oam-users-reports"
    ]
  }
}

####################
# Create IAM Policy Document for DE Canada Business Report Assets Bucket to allow access from lambda_execution_role  
####################
data "aws_iam_policy_document" "de_canada_dev_business_report_assets_s3_access" {
  statement {
    sid = "decanadaBusinessReportAssetsS3ReadWriteAccess"

    actions = concat(
      local.s3_read_actions,
      local.s3_write_actions
    )

    resources = [
      "arn:aws:s3:::${local.ccoe_naming_standards.site}-s3-${local.environment}-${local.project}-business-report-assets/",
      "arn:aws:s3:::${local.ccoe_naming_standards.site}-s3-${local.environment}-${local.project}-business-report-assets/*"
    ]
  }

  statement {
    sid = "decanadaBusinessReportAssetsS3ListAccess"
    actions = local.s3_list_bucket
    resources = [
      "arn:aws:s3:::${local.ccoe_naming_standards.site}-s3-${local.environment}-${local.project}-business-report-assets"
    ]
  }
}

data "aws_iam_policy_document" "de_dynamo_db_read_access" {
  version = "2012-10-17"

  statement {
    sid     = "DynamoDBRead"
    effect  = "Allow"
    actions = local.dynamo_db_basic_actions
    resources = [
      "arn:aws:dynamodb:${local.aws_region}:${local.aws_account_id.de_canada_dev}:table/CognitoDepUser"
    ]
  }
  statement {
    sid     = "DynamoDBList"
    effect  = "Allow"
    actions = local.dynamo_db_list_actions
    resources = [
      "arn:aws:dynamodb:${local.aws_region}:${local.aws_account_id.de_canada_dev}:table/*"
    ]
  }
}