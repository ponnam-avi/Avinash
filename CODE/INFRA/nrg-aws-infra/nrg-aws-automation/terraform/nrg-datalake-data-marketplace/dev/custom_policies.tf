####################
# Create policy documents for Data Marketplace Application Runtime Access
# Used in role: svc-nrg-datalake-mktplace-lambda-execution-role-dev
####################
data "aws_iam_policy_document" "nrg_datalake_data_marketplace_api_gateway_access" {
  version = "2012-10-17"

  statement {
    sid     = "APIGatewayRoles"
    effect  = "Allow"
    actions = local.api_gateway_actions
    resources = [
      "arn:aws:apigateway:${local.aws_region}::/restapis/${aws_api_gateway_rest_api.nrg_datalake_dev_data_marketplace_api_gw.id}/*",
      "arn:aws:apigateway:${local.aws_region}::/restapis/${aws_api_gateway_rest_api.nrg_datalake_dev_data_marketplace_api_gw.id}"
    ]
  }
}

data "aws_iam_policy_document" "nrg_datalake_data_marketplace_dynamodb_access" {
  version = "2012-10-17"

  statement {
    sid     = "DynamoDBRead"
    effect  = "Allow"
    actions = local.dynamodb_read_actions
    resources = [
      "arn:aws:dynamodb:${local.aws_region}:${local.aws_account_id.nrg_datalake_dev}:table/data-marketplace*"
    ]
  }

  statement {
    sid     = "DynamoDBWrite"
    effect  = "Allow"
    actions = local.dynamodb_write_actions
    resources = [
      "arn:aws:dynamodb:${local.aws_region}:${local.aws_account_id.nrg_datalake_dev}:table/data-marketplace*"
    ]
  }

  statement {
    sid     = "DynamoDBManage"
    effect  = "Allow"
    actions = local.dynamodb_manage_actions
    resources = [
      "arn:aws:dynamodb:${local.aws_region}:${local.aws_account_id.nrg_datalake_dev}:table/data-marketplace*"
    ]
  }
}

data "aws_iam_policy_document" "nrg_datalake_data_marketplace_parameter_store_access" {
  version = "2012-10-17"

  statement {
    sid     = "SSMRead"
    effect  = "Allow"
    actions = local.ssm_read_actions
    resources = [
      "arn:aws:ssm:${local.aws_region}:${local.aws_account_id.nrg_datalake_dev}:parameter/${local.company}-${local.brand}-${local.environment}/${local.project}/*"
    ]
  }
}

data "aws_iam_policy_document" "nrg_datalake_data_marketplace_secrets_manager_access" {
  version = "2012-10-17"

  statement {
    sid     = "SecretManagerRead"
    effect  = "Allow"
    actions = local.secrets_manager_read_actions
    resources = [
    "arn:aws:secretsmanager:${local.aws_region}:${local.aws_account_id.nrg_datalake_dev}:secret:${local.company}-${local.brand}-${local.project}-${local.environment}-*"]
  }
}

data "aws_iam_policy_document" "nrg_datalake_data_marketplace_elasticsearch_http_access" {
  version = "2012-10-17"

  statement {
    sid     = "ElasticSearchHTTPActions"
    effect  = "Allow"
    actions = local.elasticsearch_http_actions
    resources = [
      "arn:aws:es:${local.aws_region}:${local.aws_account_id.nrg_datalake_dev}:domain/${aws_elasticsearch_domain.data_marketplace_es.domain_name}/*"
    ]
  }
}

data "aws_iam_policy_document" "nrg_datalake_data_marketplace_ses_access" {
  version = "2012-10-17"

  statement {
    sid     = "sesSendMailRoles"
    effect  = "Allow"
    actions = local.ses_mail_actions
    resources = [
      "arn:aws:ses:${local.aws_region}:${local.aws_account_id.nrg_datalake_dev}:identity/${local.data_access_request_email}",
      "arn:aws:ses:${local.aws_region}:${local.aws_account_id.nrg_datalake_dev}:identity/${local.data_access_request_email_dataandai}"
    ]
  }
}

data "aws_iam_policy_document" "nrg_datalake_data_marketplace_sns_access" {
  version = "2012-10-17"

  statement {
    sid     = "snsTopicRoles"
    effect  = "Allow"
    actions = local.sns_topic_actions
    resources = [
      "arn:aws:sns:${local.aws_region}:${local.aws_account_id.nrg_datalake_dev}:*"
    ]
  }
}

data "aws_iam_policy_document" "nrg_datalake_data_marketplace_sqs_access" {
  version = "2012-10-17"

  statement {
    sid     = "sqsMessageRoles"
    effect  = "Allow"
    actions = local.sqs_message_actions
    resources = [
      "arn:aws:sqs:${local.aws_region}:${local.aws_account_id.nrg_datalake_dev}:*"
    ]
  }
}

data "aws_iam_policy_document" "nrg_datalake_data_marketplace_lambda_execution_access" {
  version = "2012-10-17"

  statement {
    sid     = "LambdaRoles"
    effect  = "Allow"
    actions = local.lambda_actions
    resources = [
      "arn:aws:lambda:${local.aws_region}:${local.aws_account_id.nrg_datalake_dev}:function:*"
    ]
  }
}

####################
# Create IAM Policy Document for s3 Site Static Assets Bucket VPC Endpoint Access
####################
data "aws_iam_policy_document" "s3_static_assets_policy_doc" {
  statement {
    sid = "Access-to-specific-VPCE-only"
    actions = ["s3:GetObject"]
    effect = "Allow"

    resources = [
      "${aws_s3_bucket.nrg_datalake_dev_data_marketplace_static_assets.arn}/*"
    ]

    principals {
      type        = "*"
      identifiers = ["*"]
    }

    condition {
      test     = "StringEquals"
      variable = "aws:sourceVpce"
      values   = [data.terraform_remote_state.nrg_datalake_dev_workspace.outputs.s3_new_vpc_endpoint]
    }
  }

  statement {
    sid = "CloudFrontAccessGet"
    actions = ["s3:GetObject"]
    effect = "Allow"

    resources = [
      "${aws_s3_bucket.nrg_datalake_dev_data_marketplace_static_assets.arn}/*"
    ]

    principals {
      type        = "AWS"
      identifiers = module.nrg_datalake_dev_data_marketplace_cloudfront.cloudfront_origin_access_identity_iam_arns
    }
  }

  statement {
    sid = "CloudFrontAccessList"
    actions = ["s3:ListBucket"]
    effect = "Allow"

    resources = [
      aws_s3_bucket.nrg_datalake_dev_data_marketplace_static_assets.arn
    ]

    principals {
      type        = "AWS"
      identifiers = module.nrg_datalake_dev_data_marketplace_cloudfront.cloudfront_origin_access_identity_iam_arns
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
      "${aws_s3_bucket.nrg_datalake_dev_data_marketplace_logs.arn}/*"
    ]

    principals {
      type        = "*"
      identifiers = ["*"]
    }

    condition {
      test     = "StringEquals"
      variable = "aws:sourceVpce"
      values   = [data.terraform_remote_state.nrg_datalake_dev_workspace.outputs.s3_new_vpc_endpoint]
    }
  }
}

####################
# Create IAM Policy Document for nlp sagemaker s3 Bucket VPC Endpoint Access
####################
data "aws_iam_policy_document" "s3_nlp_sagemaker_policy_doc" {
  statement {
    sid = "SagemakerAccessGet"
    actions = ["s3:GetObject"]
    effect = "Allow"
    resources = [
      "${aws_s3_bucket.nrg_datalake_dev_data_marketplace_nlp_sagemaker.arn}/*"
    ]
  }
  
  statement {
    sid = "SagemakerAccessList"
    actions = ["s3:ListBucket"]
    effect = "Allow"
    resources = [
      "${aws_s3_bucket.nrg_datalake_dev_data_marketplace_nlp_sagemaker.arn}"
    ]
  }
}

####################
# Create IAM Policy Document for nlp sagemaker s3 Bucket VPC Endpoint Access
####################
data "aws_iam_policy_document" "s3_nlp_sagemaker_bucket_policy_doc" {
    statement {
    sid = "SagemakerAccessGetFromVPC"

    actions = ["s3:GetObject"]

    effect = "Allow"

    resources = [
      "${aws_s3_bucket.nrg_datalake_dev_data_marketplace_nlp_sagemaker.arn}/*"
    ]

   principals {
      type        = "*"
      identifiers = ["*"]
   }

   condition {
      test     = "StringEquals"
      variable = "aws:sourceVpce"
      values   = [data.terraform_remote_state.nrg_datalake_dev_workspace.outputs.s3_vpc_endpoint]
    }
  }
  statement {
    sid = "SagemakerAccessListFromVPC"
    actions = ["s3:ListBucket"]
    effect = "Allow"

    resources = [
      aws_s3_bucket.nrg_datalake_dev_data_marketplace_nlp_sagemaker.arn
    ]

    principals {
      type        = "*"
      identifiers = ["*"]
    }
    condition {
      test     = "StringEquals"
      variable = "aws:sourceVpce"
      values   = [data.terraform_remote_state.nrg_datalake_dev_workspace.outputs.s3_new_vpc_endpoint]
    }
  }
}

####################
# Create IAM Policy Document for ElasticSearch Domain Access Policy
####################
data "aws_iam_policy_document" "nrg_datalake_dev_elastic_search_policy_doc" {
  statement {
    sid = "Access-to-specific-VPCE-only"
    actions = ["es:*"]
    effect = "Allow"

    resources = ["arn:aws:es:${local.aws_region}:${local.aws_account_id.nrg_datalake_dev}:domain/${aws_elasticsearch_domain.data_marketplace_es.domain_name}/*"]

    principals {
      type        = "*"
      identifiers = ["*"]
    }
  }
}
####################
# Create IAM Policy Document for ElasticSearch to Write Logs to CloudWatch
####################
data "aws_iam_policy_document" "nrg_datalake_dev_es_cloudwatch_access" {
  statement {
    actions = [
      "logs:CreateLogStream",
      "logs:PutLogEvents",
      "logs:PutLogEventsBatch",
    ]

    effect = "Allow"
    resources = ["arn:aws:logs:*"]

    principals {
      identifiers = ["es.amazonaws.com"]
      type        = "Service"
    }
  }
}

data "aws_iam_policy_document" "nrg_datalake_data_marketplace_sagemaker_access" {
  version = "2012-10-17"

  statement {
    sid     = "SagemakerInvokeEndpoint"
    effect  = "Allow"
    actions = local.sagemaker_endpoint_actions
    resources = [
      "arn:aws:sagemaker:*:${local.aws_account_id.nrg_datalake_dev}:endpoint/*"
    ]
  }
}

####################
# Create IAM Policy Document for SageMaker to Write Logs to CloudWatch
####################
data "aws_iam_policy_document" "nrg_datalake_dev_sagemaker_cloudwatch_log_access" {
  statement {
    actions = local.cloudwatch_log_write_actions
    effect = "Allow"
    resources = ["arn:aws:logs:*"]
  }
  
}

data "aws_iam_policy_document" "nrg_datalake_dev_sagemaker_cloudwatch_access" {
statement {
    actions = local.cloudwatch_write_actions
    effect = "Allow"
    resources = ["*"]
  }
}

####################
# Create IAM Policy Document for SageMaker for ECR access
####################
data "aws_iam_policy_document" "nrg_datalake_dev_sagemaker_ecr_access" {
  statement {
    actions = local.elastic_container_registry_read_actions

    effect = "Allow"

    resources = [
      "*"
    ]
  }
}