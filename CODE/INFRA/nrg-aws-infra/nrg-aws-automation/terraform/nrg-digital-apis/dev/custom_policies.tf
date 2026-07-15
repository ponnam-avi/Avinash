####################
# Create IAM Policy Document for Private API Gateway Resource Policy
####################
data "aws_iam_policy_document" "digital_private_api_gw_policy_doc" {
  statement {
    sid = "APIGatewayResourcePolicy"

    actions = ["execute-api:Invoke"]

    resources =  concat([
      for api_gateway_execution_arn in values(aws_api_gateway_rest_api.digital_private_api_gateways)[*]["execution_arn"] :
      "${api_gateway_execution_arn}/*"
    ],
    [ "arn:aws:apigateway:${local.aws_region}::/apis/*" ])

    principals {
      type        = "*"
      identifiers = ["*"]
    }

    condition {
      test     = "StringEquals"
      variable = "aws:sourceVpce"
      values   = [local.api_gw_vpc_endpoint_id]
    }
  }
}

####################
# Create IAM policy document for OE Application Runtime Access
# Used in role: svc-nrg-reliant-oe-lambda-execution-role-prod
####################
data "aws_iam_policy_document" "oe_api_gateway_access" {
  version = "2012-10-17"

  statement {
    sid     = "APIGatewayRoles"
    effect  = "Allow"
    actions = local.api_gateway_actions
    resources = concat([
      /*"arn:aws:apigateway:${local.aws_region}::/restapis/${aws_api_gateway_rest_api.oe_private_api_gw.id}/*",
      "arn:aws:apigateway:${local.aws_region}::/restapis/${aws_api_gateway_rest_api.oe_private_api_gw.id}",*/
      "arn:aws:apigateway:${local.aws_region}::/apikeys/*",
      "arn:aws:apigateway:${local.aws_region}::/apikeys",
      "arn:aws:apigateway:${local.aws_region}::/apis/*",
      "arn:aws:apigateway:${local.aws_region}::/tags/*"
      ], [
      for api_gateway_id in values(module.digital_public_api_gateways)[*]["id"] :
      "arn:aws:apigateway:${local.aws_region}::/restapis/${api_gateway_id}"
      ], [
      for api_gateway_id in values(module.digital_public_api_gateways)[*]["id"] :
      "arn:aws:apigateway:${local.aws_region}::/restapis/${api_gateway_id}/*"
      ], [
      for api_gateway_id in values(aws_api_gateway_rest_api.digital_private_api_gateways)[*]["id"] :
      "arn:aws:apigateway:${local.aws_region}::/restapis/${api_gateway_id}"
      ], [
      for api_gateway_id in values(aws_api_gateway_rest_api.digital_private_api_gateways)[*]["id"] :
      "arn:aws:apigateway:${local.aws_region}::/restapis/${api_gateway_id}/*"
      ], [
      for api_gateway_id in module.pci_cloudfront_bank.rest_api_gateway_ids :
      "arn:aws:apigateway:${local.aws_region}::/restapis/${api_gateway_id}"
      ], [
      for api_gateway_id in module.pci_cloudfront_bank.rest_api_gateway_ids :
      "arn:aws:apigateway:${local.aws_region}::/restapis/${api_gateway_id}/*"
      ], [
      for api_gateway_id in module.pci_cloudfront_bank.http_api_gateway_ids :
      "arn:aws:apigateway:${local.aws_region}::/restapis/${api_gateway_id}"
      ], [
      for api_gateway_id in module.pci_cloudfront_bank.http_api_gateway_ids :
      "arn:aws:apigateway:${local.aws_region}::/restapis/${api_gateway_id}/*"
      ], [
      for api_gateway_id in module.pci_cloudfront_card.rest_api_gateway_ids :
      "arn:aws:apigateway:${local.aws_region}::/restapis/${api_gateway_id}"
      ], [
      for api_gateway_id in module.pci_cloudfront_card.rest_api_gateway_ids :
      "arn:aws:apigateway:${local.aws_region}::/restapis/${api_gateway_id}/*"
      ], [
      for api_gateway_id in module.pci_cloudfront_card.http_api_gateway_ids :
      "arn:aws:apigateway:${local.aws_region}::/restapis/${api_gateway_id}"
      ], [
      for api_gateway_id in module.pci_cloudfront_card.http_api_gateway_ids :
      "arn:aws:apigateway:${local.aws_region}::/restapis/${api_gateway_id}/*"
      ], [
      for api_gateway_id in module.pci_cloudfront_payment.rest_api_gateway_ids :
      "arn:aws:apigateway:${local.aws_region}::/restapis/${api_gateway_id}"
      ], [
      for api_gateway_id in module.pci_cloudfront_payment.rest_api_gateway_ids :
      "arn:aws:apigateway:${local.aws_region}::/restapis/${api_gateway_id}/*"
      ], [
      for api_gateway_id in module.pci_cloudfront_payment.http_api_gateway_ids :
      "arn:aws:apigateway:${local.aws_region}::/restapis/${api_gateway_id}"
      ], [
      for api_gateway_id in module.pci_cloudfront_payment.http_api_gateway_ids :
      "arn:aws:apigateway:${local.aws_region}::/restapis/${api_gateway_id}/*"
      ]
    )
  }
}

####################
# Create IAM Policy Document for OE Dynamodb access
####################
data "aws_iam_policy_document" "oe_dynamodb_access" {
  version = "2012-10-17"

  statement {
    sid     = "DynamoDBRead"
    effect  = "Allow"
    actions = local.dynamodb_read_actions
    resources = [
      "arn:aws:dynamodb:${local.aws_region}:${local.aws_account_id.nrg}:table/Enrollment*",
      "arn:aws:dynamodb:${local.aws_region}:${local.aws_account_id.nrg}:table/ProveTwoFactorOtpAuth*",
      "arn:aws:dynamodb:${local.aws_region}:${local.aws_account_id.nrg}:table/ProveWhiteListConfiguration*",
      "arn:aws:dynamodb:${local.aws_region}:${local.aws_account_id.nrg}:table/OAM*",
      "arn:aws:dynamodb:${local.aws_region}:${local.aws_account_id.nrg}:table/HealthCheckStatus",
      "arn:aws:dynamodb:${local.aws_region}:${local.aws_account_id.nrg}:table/MFAOtpRecords",
      "arn:aws:dynamodb:${local.aws_region}:${local.aws_account_id.nrg}:table/MFAEnrollmentRecords",
      "arn:aws:dynamodb:${local.aws_region}:${local.aws_account_id.nrg}:table/CommonAuthCapture",
      "arn:aws:dynamodb:${local.aws_region}:${local.aws_account_id.nrg}:table/Sms*",
      "arn:aws:dynamodb:${local.aws_region}:${local.aws_account_id.nrg}:table/Jwt*"
    ]
  }

  statement {
    sid     = "DynamoDBWrite"
    effect  = "Allow"
    actions = local.dynamodb_write_actions
    resources = [
      "arn:aws:dynamodb:${local.aws_region}:${local.aws_account_id.nrg}:table/Enrollment*",
      "arn:aws:dynamodb:${local.aws_region}:${local.aws_account_id.nrg}:table/ProveTwoFactorOtpAuth*",
      "arn:aws:dynamodb:${local.aws_region}:${local.aws_account_id.nrg}:table/ProveWhiteListConfiguration*",
      "arn:aws:dynamodb:${local.aws_region}:${local.aws_account_id.nrg}:table/OAM*",
      "arn:aws:dynamodb:${local.aws_region}:${local.aws_account_id.nrg}:table/MFAOtpRecords",
      "arn:aws:dynamodb:${local.aws_region}:${local.aws_account_id.nrg}:table/MFAEnrollmentRecords",
      "arn:aws:dynamodb:${local.aws_region}:${local.aws_account_id.nrg}:table/CommonAuthCapture",
      "arn:aws:dynamodb:${local.aws_region}:${local.aws_account_id.nrg}:table/Sms*",
      "arn:aws:dynamodb:${local.aws_region}:${local.aws_account_id.nrg}:table/Jwt*"
    ]
  }

  statement {
    sid     = "DynamoDBManage"
    effect  = "Allow"
    actions = local.dynamodb_manage_actions
    resources = [
      "arn:aws:dynamodb:${local.aws_region}:${local.aws_account_id.nrg}:table/Enrollment*",
      "arn:aws:dynamodb:${local.aws_region}:${local.aws_account_id.nrg}:table/ProveTwoFactorOtpAuth*",
      "arn:aws:dynamodb:${local.aws_region}:${local.aws_account_id.nrg}:table/ProveWhiteListConfiguration*",
      "arn:aws:dynamodb:${local.aws_region}:${local.aws_account_id.nrg}:table/OAM*",
      "arn:aws:dynamodb:${local.aws_region}:${local.aws_account_id.nrg}:table/MFAOtpRecords",
      "arn:aws:dynamodb:${local.aws_region}:${local.aws_account_id.nrg}:table/MFAEnrollmentRecords",
      "arn:aws:dynamodb:${local.aws_region}:${local.aws_account_id.nrg}:table/CommonAuthCapture",
      "arn:aws:dynamodb:${local.aws_region}:${local.aws_account_id.nrg}:table/Sms*",
      "arn:aws:dynamodb:${local.aws_region}:${local.aws_account_id.nrg}:table/Jwt*"
    ]
  }
  statement {
    sid     = "DynamoDBDeveloperPolicy"
    effect  = "Allow"
    actions = local.dynamodb_developer_access
    resources = [
      "arn:aws:dynamodb:${local.aws_region}:${local.aws_account_id.nrg}:table/Sms*"
    ]
  }
  statement {
    sid     = "DynamoDBStreamsPolicy"
    effect  = "Allow"
    actions = local.dynamodb_streams_actions
    resources = [
      "arn:aws:dynamodb:${local.aws_region}:${local.aws_account_id.nrg}:table/Sms*",
      "arn:aws:dynamodb:${local.aws_region}:${local.aws_account_id.nrg}:table/Enrollment*"
    ]
  }
}


####################
# Create IAM Policy Document for Parameter Store Access
####################
data "aws_iam_policy_document" "nrg_digital_api_parameter_store_access" {
  version = "2012-10-17"

  statement {
    sid     = "SSMRead"
    effect  = "Allow"
    actions = local.ssm_read_actions
    resources = [
      //"arn:aws:ssm:${local.aws_region}:${local.aws_account_id.nrg}:parameter/app/oe/*"
      "*"
    ]
  }
}

####################
# Create IAM Policy Document for Secrets Manager Access
####################
data "aws_iam_policy_document" "nrg_digital_api_secrets_manager_access" {
  version = "2012-10-17"

  statement {
    sid     = "SecretManagerGet"
    effect  = "Allow"
    actions = local.secrets_manager_retrieve_project_secret_actions
    resources = [
      "arn:aws:secretsmanager:${local.aws_region}:${local.aws_account_id.nrg}:secret:secrets/kv/spec/*",
      "arn:aws:secretsmanager:${local.aws_region}:${local.aws_account_id.nrg}:secret:secrets/kv/digital-api/*",
      "arn:aws:secretsmanager:${local.aws_region}:${local.aws_account_id.nrg}:secret:secrets/kv/home-api/*",
      "arn:aws:secretsmanager:${local.aws_region}:${local.aws_account_id.nrg}:secret:secrets/kv/mobile-api/*",
      "arn:aws:secretsmanager:${local.aws_region}:${local.aws_account_id.nrg}:secret:secrets/kv/sms-api/*",
      "arn:aws:secretsmanager:${local.aws_region}:${local.aws_account_id.nrg}:secret:secrets/kv/cybersource/*"
    ]
  }

  statement {
    sid     = "SecretManagerList"
    effect  = "Allow"
    actions = local.secrets_manager_list_all_actions
    resources = [
      "*"
    ]
  }
}

####################
# Create IAM Policy Document for Opean Search HTTP Access
####################
data "aws_iam_policy_document" "nrg_digital_api_opensearch_http_access" {
  version = "2012-10-17"

  statement {
    sid     = "OpenSearchHTTPActions"
    effect  = "Allow"
    actions = local.opensearch_http_actions
    resources = [
      "arn:aws:es:${local.aws_region}:${local.aws_account_id.nrg}:domain/${aws_elasticsearch_domain.oe_opensearch.domain_name}/*"
    ]
  }
}

####################
# Create IAM Policy Document for Lambda Execution Access
####################
data "aws_iam_policy_document" "nrg_digital_api_lambda_execution_access" {
  version = "2012-10-17"

  statement {
    sid     = "LambdaRoles"
    effect  = "Allow"
    actions = local.lambda_actions
    resources = [
      "arn:aws:lambda:${local.aws_region}:${local.aws_account_id.nrg}:function:*"
    ]
  }
}

####################
# Create IAM Policy Document for Lambda Execution Access
####################
data "aws_iam_policy_document" "nrg_gcp_recaptcha_lambda_execution_access" {
  version = "2012-10-17"

  statement {
    sid     = "LambdaRoles"
    effect  = "Allow"
    actions = local.lambda_actions
    resources = [
      "arn:aws:lambda:${local.aws_region}:${local.aws_account_id.nrg}:function:*"
    ]
  }
  
  statement {
    sid     = "SecretManagerAccess"
    effect  = "Allow"
    actions = local.secrets_manager_read_write_actions
    resources = [
      "arn:aws:secretsmanager:${local.aws_region}:${local.aws_account_id.nrg}:secret:*gcp-dev-shared*",
      "arn:aws:secretsmanager:${local.aws_region}:${local.aws_account_id.nrg}:secret:*recaptcha*"
    ]
  }

}

####################
# Create IAM Policy Document for State Machine Execution Access
####################
data "aws_iam_policy_document" "nrg_digital_api_statemachine_execution_access" {
  version = "2012-10-17"

  statement {
    sid     = "StateMachineRoles"
    effect  = "Allow"
    actions = local.state_machine_execute_actions
    resources = [
      "arn:aws:states:${local.aws_region}:${local.aws_account_id.nrg}:stateMachine:*"
    ]
  }
}


####################
# Create IAM Policy Document for SQS Access
####################
data "aws_iam_policy_document" "nrg_digital_api_sqs_access" {
  version = "2012-10-17"

  statement {
    sid     = "sqsMessageRoles"
    effect  = "Allow"
    actions = local.sqs_message_actions
    resources = [
      "arn:aws:sqs:${local.aws_region}:${local.aws_account_id.nrg}:*"
    ]
  }

  # Statement for API Gateway
  
  statement {
    sid     = "sqsApiGatewayAccess"
    effect  = "Allow"
    actions = [
      "sqs:SendMessage"
    ]
    resources = [
      "arn:aws:sqs:${local.aws_region}:${local.aws_account_id.nrg}:*"
    ]
  }
}

####################
# Create IAM Policy Document for SNS Access
####################
data "aws_iam_policy_document" "nrg_digital_api_sns_access" {
  version = "2012-10-17"

  statement {
    sid     = "snsTopicRoles"
    effect  = "Allow"
    actions = local.sns_topic_actions
    resources = [
      "arn:aws:sns:${local.aws_region}:${local.aws_account_id.nrg}:*"
    ]
  }
}

####################
# Create IAM Policy Document for SES Access
####################
data "aws_iam_policy_document" "nrg_digital_api_ses_access" {
  version = "2012-10-17"

  statement {
    sid     = "sesSendMailRoles"
    effect  = "Allow"
    actions = local.ses_mail_actions
    resources = [
      /*"arn:aws:ses:${local.aws_region}:${local.aws_account_id.nrg}:identity/${local.letter_of_authorization_from_email}",
      "arn:aws:ses:${local.aws_region}:${local.aws_account_id.nrg}:identity/${local.offer_qc_from_email}"*/
      "arn:aws:ses:${local.aws_region}:${local.aws_account_id.nrg}:identity/*"
    ]
  }
}

####################
# Create IAM Policy Document for Runtime role to read Online Enrollment Plan Documents s3 Bucket
####################
data "aws_iam_policy_document" "nrg_digital_api_s3_oe_plan_documents_access" {
  statement {
    sid = "ApiGwS3IntegrationReadWriteAccess"

    actions = concat(
      local.s3_read_actions,
      local.s3_write_actions
    )

    resources = ["${module.digital_api_plan_documents_s3.arn}/*"]

  }

  statement {
    sid = "ApiGwS3IntegrationListAccess"

    actions = local.s3_list_bucket

    resources = ["${module.digital_api_plan_documents_s3.arn}*"]

  }
}

####################
# Create IAM Policy Document for Runtime role to read Online Enrollment Plan Documents s3 Bucket
####################
data "aws_iam_policy_document" "nrg_digital_api_auth_captures_access" {
  statement {
    sid = "ApiGwS3IntegrationReadWriteAccess"

    actions = concat(
      local.s3_read_actions,
      local.s3_write_actions
    )

    resources = ["${module.digital_api_auth_captures_s3.arn}/*"]

  }

  statement {
    sid = "ApiGwS3IntegrationListAccess"

    actions = local.s3_list_bucket

    resources = ["${module.digital_api_auth_captures_s3.arn}*"]

  }
}

####################
# Create IAM Policy Document for Runtime role to read Vivint VPP Documents s3 Bucket
####################
data "aws_iam_policy_document" "nrg_digital_api_vivint_vpp_access" {
  statement {
    sid = "ApiGwS3IntegrationReadWriteAccess"

    actions = concat(
      local.s3_read_actions,
      local.s3_write_actions
    )

    resources = ["${module.digital_api_vivint_vpp_s3.arn}/*"]

  }

  statement {
    sid = "ApiGwS3IntegrationListAccess"

    actions = local.s3_list_bucket

    resources = ["${module.digital_api_vivint_vpp_s3.arn}*"]

  }
}

####################
# Create IAM Policy Document for Runtime role to read sms api Documents s3 Bucket
####################
data "aws_iam_policy_document" "nrg_digital_api_sms_api_access" {
  statement {
    sid = "ApiGwS3IntegrationReadWriteAccess"

    actions = concat(
      local.s3_read_actions,
      local.s3_write_actions
    )

    resources = ["${module.sms_api_s3.arn}/*"]

  }

  statement {
    sid = "ApiGwS3IntegrationListAccess"

    actions = local.s3_list_bucket

    resources = ["${module.sms_api_s3.arn}*"]

  }
}

####################
# Create IAM Policy Document for Runtime role to sms api Documents s3 Bucket
####################
data "aws_iam_policy_document" "nrg_digital_api_mobile_api_s3_access" {
  statement {
    sid = "ApiGwS3IntegrationReadWriteAccess"

    actions = concat(
      local.s3_read_actions,
      local.s3_write_actions
    )

    resources = ["${module.mobile_api_s3.arn}/*"]

  }

  statement {
    sid = "ApiGwS3IntegrationListAccess"

    actions = local.s3_list_bucket

    resources = ["${module.mobile_api_s3.arn}*"]

  }
}

####################
# Create IAM Policy Document for IAM Pass Role
####################
data "aws_iam_policy_document" "nrg_digital_api_iam_access" {
  version = "2012-10-17"

  statement {
    sid     = "PassRoleAccess"
    effect  = "Allow"
    actions = local.iam_pass_role_actions
    resources = [
      module.digital_api_oe_lambda_deploy_role.role_arn,
      module.digital_api_oe_lambda_execution_role.role_arn
    ]
  }
}

####################
# Create IAM Policy Document for OpenSearch to Write Logs to CloudWatch
####################
data "aws_iam_policy_document" "oe_os_cloudwatch_access" {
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

####################
# Create IAM Policy Document for OpenSearch Domain Access Policy
####################
data "aws_iam_policy_document" "oe_os_policy_doc" {
  statement {
    sid = "Access-to-specific-VPCE-only"

    actions = ["es:*"]

    resources = ["arn:aws:es:${local.aws_region}:${local.aws_account_id.nrg}:domain/${aws_elasticsearch_domain.oe_opensearch.domain_name}/*"]

    principals {
      type        = "*"
      identifiers = ["*"]
    }
  }
}

####################
# Create IAM Policy Document for Auth Capture Bucket VPC Endpoint Access
####################
data "aws_iam_policy_document" "nrg_digital_api_auth_captures_bucket_policy_doc" {
  statement {
    sid = "Access-to-specific-VPCE-only"

    actions = concat(
      local.s3_read_actions,
      local.s3_write_actions
    )

    resources = ["${module.digital_api_auth_captures_s3.arn}/*"]

    principals {
      type        = "*"
      identifiers = ["*"]
    }

    condition {
      test     = "StringEquals"
      variable = "aws:sourceVpce"
      values   = [data.terraform_remote_state.nrg_infrastructure_workspace.outputs.s3_vpc_endpoint]
    }
  }
}

####################
# Create IAM Policy Document for Vivint VPP Bucket VPC Endpoint Access
####################
data "aws_iam_policy_document" "nrg_digital_api_vivint_vpp_bucket_policy_doc" {
  statement {
    sid = "Access-to-specific-VPCE-only"

    actions = concat(
      local.s3_read_actions,
      local.s3_write_actions
    )

    resources = ["${module.digital_api_vivint_vpp_s3.arn}/*"]

    principals {
      type        = "*"
      identifiers = ["*"]
    }

    condition {
      test     = "StringEquals"
      variable = "aws:sourceVpce"
      values   = [data.terraform_remote_state.nrg_infrastructure_workspace.outputs.s3_vpc_endpoint]
    }
  }
}

####################
# Create IAM Policy Document for SMS API Bucket VPC Endpoint Access
####################
data "aws_iam_policy_document" "nrg_sms_api_bucket_policy_doc" {
  statement {
    sid = "Access-to-specific-VPCE-only"

    actions = concat(
      local.s3_read_actions,
      local.s3_write_actions
    )

    resources = ["${module.sms_api_s3.arn}/*"]

    principals {
      type        = "*"
      identifiers = ["*"]
    }

    condition {
      test     = "StringEquals"
      variable = "aws:sourceVpce"
      values   = [data.terraform_remote_state.nrg_infrastructure_workspace.outputs.s3_vpc_endpoint]
    }
  }
}
####################
# Create IAM Policy Document for Plan Documents VPC Endpoint Access
####################
data "aws_iam_policy_document" "nrg_digital_api_gcp_lambda_function_packages_bucket_policy_doc" {
  statement {
    sid = "Access-to-specific-VPCE-only"

    actions = concat(
      local.s3_read_actions,
      local.s3_write_actions
    )

    resources = ["${module.gcp_lambda_function_packages_s3.arn}/*"]

    principals {
      type        = "*"
      identifiers = ["*"]
    }

    condition {
      test     = "StringEquals"
      variable = "aws:sourceVpce"
      values   = [data.terraform_remote_state.nrg_infrastructure_workspace.outputs.s3_vpc_endpoint]
    }
  }
}

####################
# Create IAM Policy Document for Plan Documents VPC Endpoint Access
####################
data "aws_iam_policy_document" "nrg_digital_api_plan_documents_bucket_policy_doc" {
  statement {
    sid = "Access-to-specific-VPCE-only"

    actions = concat(
      local.s3_read_actions,
      local.s3_write_actions
    )

    resources = ["${module.digital_api_plan_documents_s3.arn}/*"]

    principals {
      type        = "*"
      identifiers = ["*"]
    }

    condition {
      test     = "StringEquals"
      variable = "aws:sourceVpce"
      values   = [data.terraform_remote_state.nrg_infrastructure_workspace.outputs.s3_vpc_endpoint]
    }
  }
}

####################
# Create IAM Policy Document for mobile api Bucket VPC Endpoint Access
####################
data "aws_iam_policy_document" "nrg_digital_api_mobile_api_bucket_policy_doc" {
  statement {
    sid = "Access-to-specific-VPCE-only"

    actions = concat(
      local.s3_read_actions,
      local.s3_write_actions
    )

    resources = ["${module.mobile_api_s3.arn}/*"]

    principals {
      type        = "*"
      identifiers = ["*"]
    }

    condition {
      test     = "StringEquals"
      variable = "aws:sourceVpce"
      values   = [data.terraform_remote_state.nrg_infrastructure_workspace.outputs.s3_vpc_endpoint]
    }
  }
}

####################
# Create IAM Policy Document for paybank Bucket VPC Endpoint Access
####################
data "aws_iam_policy_document" "s3_ops_assets_policy_doc" {
  statement {
    sid     = "s3OpsAssetsReadAccess"
    actions = local.s3_read_actions
    resources = [
      "${module.digital_ops_assets_s3.arn}/*",
    ]
    principals {
      type        = "AWS"
      identifiers = [module.lambda_at_edge_execution_role_dev.role_arn]
    }
  }
  statement {
    sid     = "AllowCloudFrontServicePrincipal"
    actions = local.s3_read_actions
    resources = [
      "${module.digital_ops_assets_s3.arn}/${local.s3_paybank_ops_config_folder_dev}/*"
    ]
    principals {
      type        = "Service"
      identifiers = ["cloudfront.amazonaws.com"]
    }
    condition {
      test     = "ForAnyValue:StringEquals"
      variable = "aws:sourcearn"
      values   = [module.paybank_cloudfront.cloudfront_distribution_arn]
    }
  }
  statement {
    sid     = "AllowCloudFrontServicePrincipalPCI4Bank"
    actions = local.s3_read_actions
    resources = [
      "${module.digital_ops_assets_s3.arn}/${local.s3_bank_ops_config_folder_dev}/*"
    ]
    principals {
      type        = "Service"
      identifiers = ["cloudfront.amazonaws.com"]
    }
    condition {
      test     = "ForAnyValue:StringEquals"
      variable = "aws:sourcearn"
      values   = [module.pci_cloudfront_bank.cloudfront_distribution_arn]
    }
  }
  statement {
    sid     = "AllowCloudFrontServicePrincipalPCI4Card"
    actions = local.s3_read_actions
    resources = [
      "${module.digital_ops_assets_s3.arn}/${local.s3_pci_card_ops_config_folder_dev}/*"
    ]
    principals {
      type        = "Service"
      identifiers = ["cloudfront.amazonaws.com"]
    }
    condition {
      test     = "ForAnyValue:StringEquals"
      variable = "aws:sourcearn"
      values   = [module.pci_cloudfront_card.cloudfront_distribution_arn]
    }
  }
  statement {
    sid     = "AllowCloudFrontServicePrincipalPCI4Payment"
    actions = local.s3_read_actions
    resources = [
      "${module.digital_ops_assets_s3.arn}/${local.s3_pci_payment_ops_config_folder_dev}/*"
    ]
    principals {
      type        = "Service"
      identifiers = ["cloudfront.amazonaws.com"]
    }
    condition {
      test     = "ForAnyValue:StringEquals"
      variable = "aws:sourcearn"
      values   = [module.pci_cloudfront_payment.cloudfront_distribution_arn]
    }
  }
}


data "aws_iam_policy_document" "s3_logs_policy_doc" {
  statement {
    sid = "Access-to-specific-VPCE-only"

    actions = concat(
      local.s3_read_actions,
      local.s3_write_actions
    )

    resources = ["${module.digital_logs_s3.arn}/*"]

    principals {
      type        = "*"
      identifiers = ["*"]
    }

    condition {
      test     = "StringEquals"
      variable = "aws:sourceVpce"
      values   = [data.terraform_remote_state.nrg_infrastructure_workspace.outputs.s3_vpc_endpoint]
    }
  }
}



data "aws_iam_policy_document" "s3_paybank_static_assets_policy_docs" {
  statement {
    sid = "Access-to-specific-VPCE-only"

    actions = concat(
      local.s3_read_actions,
      local.s3_write_actions
    )

    resources = ["${module.paybank_static_assets_s3.arn}/*"]

    principals {
      type        = "*"
      identifiers = ["*"]
    }

    condition {
      test     = "StringEquals"
      variable = "aws:sourceVpce"
      values   = [data.terraform_remote_state.nrg_infrastructure_workspace.outputs.s3_vpc_endpoint]
    }
  }
  statement {
    sid     = "CloudFrontAccessGet"
    actions = local.s3_read_actions
    effect  = "Allow"
    resources = [
      "${module.paybank_static_assets_s3.arn}/*"
    ]
    principals {
      type        = "Service"
      identifiers = ["cloudfront.amazonaws.com"]
    }
    condition {
      test     = "ForAnyValue:StringEquals"
      variable = "aws:sourcearn"
      values   = [module.paybank_cloudfront.cloudfront_distribution_arn]
    }
  }
  statement {
    sid     = "CloudFrontAccessGetandList"
    actions = local.s3_list_bucket
    effect  = "Allow"
    resources = [
      "${module.paybank_static_assets_s3.arn}"
    ]
    principals {
      type        = "Service"
      identifiers = ["cloudfront.amazonaws.com"]
    }
    condition {
      test     = "ForAnyValue:StringEquals"
      variable = "aws:sourcearn"
      values   = [module.paybank_cloudfront.cloudfront_distribution_arn]
    }
  }
}

####################
# Create IAM Policy Document for AWS KMS policy to allow KMS IAM policies
####################
data "aws_iam_policy_document" "nrg_digital_api_kms_main_policy" {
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
        "arn:aws:iam::${local.aws_account_id.nrg}:root"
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
        module.digital_api_oe_lambda_execution_role.role_arn
      ]
    }
  }
}

data "aws_iam_policy_document" "nrg_digital_api_cloudwatch_logs_access" {
  version = "2012-10-17"

  statement {
    sid       = "CloudWatchAccess"
    effect    = "Allow"
    actions   = local.cloudwatch_log_write_actions
    resources = ["*"]
  }
}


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

data "aws_iam_policy_document" "lae_s3_access_policy_doc" {
  version = "2012-10-17"

  statement {
    sid     = "S3Access"
    effect  = "Allow"
    actions = local.s3_read_actions
    resources = [
      "arn:aws:s3:::awu1-s3-dev-nrg-digital-ops-assets/*"
    ]
  }
}



data "aws_iam_policy_document" "mobile_api_alerts_sns_policy_doc" {
  version = "2012-10-17"
  statement {
    sid    = "SNSAccessToMobileAPIAlerts"
    effect = "Allow"
    actions = [
      "SNS:GetTopicAttributes",
      "SNS:SetTopicAttributes",
      "SNS:AddPermission",
      "SNS:RemovePermission",
      "SNS:DeleteTopic",
      "SNS:Subscribe",
      "SNS:ListSubscriptionsByTopic",
      "SNS:Publish",
      "SNS:Receive"
    ]

    condition {
      test     = "StringEquals"
      variable = "AWS:SourceOwner"

      values = [
        local.aws_account_id.nrg
      ]
    }

    resources = ["${aws_sns_topic.mobile_api_alerts.arn}"]
    principals {
      type        = "AWS"
      identifiers = ["*"]
    }
  }
}

data "aws_iam_policy_document" "sms_api_alerts_sns_policy_doc" {
  version = "2012-10-17"
  statement {
    sid    = "SNSAccessToSMSeAPIAlerts"
    effect = "Allow"
    actions = local.sns_topic_actions

    condition {
      test     = "StringEquals"
      variable = "AWS:SourceOwner"

      values = [
        local.aws_account_id.nrg
      ]
    }

    resources = ["${aws_sns_topic.sms_api_alerts.arn}"]
    principals {
      type        = "AWS"
      identifiers = ["*"]
    }
  }
}

data "aws_iam_policy_document" "oam_ops_team_alerts_sns_policy_doc" {
  version = "2012-10-17"
  statement {
    sid    = "SNSAccessToOAMOpsTeamAlerts"
    effect = "Allow"
    actions = [
      "SNS:GetTopicAttributes",
      "SNS:SetTopicAttributes",
      "SNS:AddPermission",
      "SNS:RemovePermission",
      "SNS:DeleteTopic",
      "SNS:Subscribe",
      "SNS:ListSubscriptionsByTopic",
      "SNS:Publish",
      "SNS:Receive"
    ]

    condition {
      test     = "StringEquals"
      variable = "AWS:SourceOwner"

      values = [
        local.aws_account_id.nrg
      ]
    }

    resources = ["${aws_sns_topic.oam_ops_team_alerts.arn}"]
    principals {
      type        = "AWS"
      identifiers = ["*"]
    }
  }
}

data "aws_iam_policy_document" "ops_team_alerts_sns_policy_doc" {
  version = "2012-10-17"
  statement {
    sid    = "SNSAccessToOpsTeamAlerts"
    effect = "Allow"
    actions = [
      "SNS:GetTopicAttributes",
      "SNS:SetTopicAttributes",
      "SNS:AddPermission",
      "SNS:RemovePermission",
      "SNS:DeleteTopic",
      "SNS:Subscribe",
      "SNS:ListSubscriptionsByTopic",
      "SNS:Publish",
      "SNS:Receive"
    ]

    condition {
      test     = "StringEquals"
      variable = "AWS:SourceOwner"

      values = [
        local.aws_account_id.nrg
      ]
    }

    resources = ["${aws_sns_topic.ops_team_alerts.arn}"]
    principals {
      type        = "AWS"
      identifiers = ["*"]
    }
  }
}

data "aws_iam_policy_document" "home_api_alerts_sns_policy_doc" {
  version = "2012-10-17"
  statement {
    sid    = "SNSAccessToHomeAPIAlerts"
    effect = "Allow"
    actions = local.sns_topic_actions

    condition {
      test     = "StringEquals"
      variable = "AWS:SourceOwner"

      values = [
        local.aws_account_id.nrg
      ]
    }

    resources = ["${aws_sns_topic.home_api_alerts.arn}"]
    principals {
      type        = "AWS"
      identifiers = ["*"]
    }
  }
}

data "aws_iam_policy_document" "nrg_rds_read_access" {
  version = "2012-10-17"

  statement {
    sid     = "RDSDBRead"
    effect  = "Allow"
    actions = local.rds_read_actions
    resources = [
      aws_db_proxy.oe_rds_proxy.arn
    ]
  }
}

####################
# Cache policy to be used with CloudFront for S3 Origin
####################
resource "aws_cloudfront_cache_policy" "pci_cf_default_cache_policy" {
  name        = "${local.common_name_prefix}-pci-cf-default-cache-policy"
  comment     = "PCI CloudFront default cache policy"
  default_ttl = 1800
  max_ttl     = 1800
  min_ttl     = 1800
  parameters_in_cache_key_and_forwarded_to_origin {
    enable_accept_encoding_brotli = true
    enable_accept_encoding_gzip   = true
    cookies_config {
      cookie_behavior = "none"
    }
    headers_config {
      header_behavior = "none"
    }
    query_strings_config {
      query_string_behavior = "none"
    }
  }
}

####################
# Create IAM Policy Document for PCI Bank S3 Bucket VPC Endpoint Access
####################
data "aws_iam_policy_document" "nrg_bank_app_bucket_policy_doc" {
  statement {
    sid = "Access-to-specific-VPCE-only"

    actions = concat(
      local.s3_read_actions,
      local.s3_write_actions
    )

    resources = ["arn:aws:s3:::${module.pci_cloudfront_bank.s3_bucket_ids["app_bucket"]}/*"]

    principals {
      type        = "*"
      identifiers = ["*"]
    }

    condition {
      test     = "StringEquals"
      variable = "aws:sourceVpce"
      values   = [data.terraform_remote_state.nrg_infrastructure_workspace.outputs.s3_vpc_endpoint]
    }
  }

  statement {
    sid     = "AllowCloudFrontServicePrincipal"
    actions = local.s3_read_actions
    resources = [
      "arn:aws:s3:::${module.pci_cloudfront_bank.s3_bucket_ids["app_bucket"]}/*"
    ]
    principals {
      type        = "Service"
      identifiers = ["cloudfront.amazonaws.com"]
    }
    condition {
      test     = "ForAnyValue:StringEquals"
      variable = "aws:sourcearn"
      values   = [module.pci_cloudfront_bank.cloudfront_distribution_arn]
    }
  }
}

####################
# Create IAM Policy Document for PCI Card S3 Bucket VPC Endpoint Access
####################
data "aws_iam_policy_document" "nrg_card_app_bucket_policy_doc" {
  statement {
    sid = "Access-to-specific-VPCE-only"

    actions = concat(
      local.s3_read_actions,
      local.s3_write_actions
    )

    resources = ["arn:aws:s3:::${module.pci_cloudfront_card.s3_bucket_ids["app_bucket"]}/*"]

    principals {
      type        = "*"
      identifiers = ["*"]
    }

    condition {
      test     = "StringEquals"
      variable = "aws:sourceVpce"
      values   = [data.terraform_remote_state.nrg_infrastructure_workspace.outputs.s3_vpc_endpoint]
    }
  }

  statement {
    sid     = "AllowCloudFrontServicePrincipal"
    actions = local.s3_read_actions
    resources = [
      "arn:aws:s3:::${module.pci_cloudfront_card.s3_bucket_ids["app_bucket"]}/*"
    ]
    principals {
      type        = "Service"
      identifiers = ["cloudfront.amazonaws.com"]
    }
    condition {
      test     = "ForAnyValue:StringEquals"
      variable = "aws:sourcearn"
      values   = [module.pci_cloudfront_card.cloudfront_distribution_arn]
    }
  }
}