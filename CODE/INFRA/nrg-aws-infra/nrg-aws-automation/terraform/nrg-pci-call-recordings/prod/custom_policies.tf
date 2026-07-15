data "aws_iam_policy_document" "nrg_pci_call_voxai_recording_s3_policy_doc" {
  statement {
    sid = "S3CallRecordingXferPolicyVoxai"

    effect = "Allow"

    actions = concat(
      local.s3_list_bucket_actions,
      local.s3_aws_datasync_actions
    )

    resources = [
      "${module.call_recordings_archival_s3s["voxai"].arn}",
      "${module.call_recordings_archival_s3s["voxai"].arn}/*"
    ]

    principals {
      type = "AWS"
      identifiers = [
        module.aws_datasync_s3_access_role.role_arn
      ]
    }

    # condition {
    #   test     = "StringNotEquals"
    #   variable = "aws:sourceVpce"
    #   values   = ["${aws_vpc_endpoint.nrg_pci_prod_s3_interface.id}"]
    # }
  }
}

data "aws_iam_policy_document" "nrg_pci_call_tpv_recording_s3_policy_doc" {
  statement {
    sid = "S3CallRecordingXferPolicyTpv"

    effect = "Allow"

    actions = concat(
      local.s3_list_bucket_actions,
      local.s3_aws_datasync_actions
    )

    resources = [
      "${module.call_recordings_archival_s3s["tpv"].arn}",
      "${module.call_recordings_archival_s3s["tpv"].arn}/*"
    ]

    principals {
      type = "AWS"
      identifiers = [
        module.aws_datasync_s3_access_role.role_arn
      ]
    }

    # condition {
    #   test     = "StringNotEquals"
    #   variable = "aws:sourceVpce"
    #   values   = ["${aws_vpc_endpoint.nrg_pci_prod_s3_interface.id}"]
    # }
  }
}

data "aws_iam_policy_document" "nrg_pci_call_verint_recording_s3_policy_doc" {
  statement {
    sid = "S3CallRecordingXferPolicyVerint"

    effect = "Allow"

    actions = concat(
      local.s3_list_bucket_actions,
      local.s3_aws_datasync_actions
    )

    resources = [
      "${module.call_recordings_archival_s3s["verint"].arn}",
      "${module.call_recordings_archival_s3s["verint"].arn}/*"
    ]

    principals {
      type = "AWS"
      identifiers = [
        module.aws_datasync_s3_access_role.role_arn
      ]
    }

    # condition {
    #   test     = "StringNotEquals"
    #   variable = "aws:sourceVpce"
    #   values   = ["${aws_vpc_endpoint.nrg_pci_prod_s3_interface.id}"]
    # }
  }
}

data "aws_iam_policy_document" "nrg_pci_call_btverint_recording_s3_policy_doc" {
  statement {
    sid = "S3CallRecordingXferPolicyVerint"

    effect = "Allow"

    actions = concat(
      local.s3_list_bucket_actions,
      local.s3_aws_datasync_actions
    )

    resources = [
      "${module.call_recordings_archival_s3s["btverint"].arn}",
      "${module.call_recordings_archival_s3s["btverint"].arn}/*"
    ]

    principals {
      type = "AWS"
      identifiers = [
        module.aws_datasync_s3_access_role.role_arn
      ]
    }

    # condition {
    #   test     = "StringNotEquals"
    #   variable = "aws:sourceVpce"
    #   values   = ["${aws_vpc_endpoint.nrg_pci_prod_s3_interface.id}"]
    # }
  }
}

data "aws_iam_policy_document" "nrg_pci_call_calabrio_recording_s3_policy_doc" {
  statement {
    sid = "S3CallRecordingXferPolicyCalabrio"

    effect = "Allow"

    actions = concat(
      local.s3_list_bucket_actions,
      local.s3_aws_datasync_actions
    )

    resources = [
      "${module.call_recordings_archival_s3s["calabrio"].arn}",
      "${module.call_recordings_archival_s3s["calabrio"].arn}/*"
    ]

    principals {
      type = "AWS"
      identifiers = [
        module.aws_datasync_s3_access_role.role_arn
      ]
    }

    # condition {
    #   test     = "StringNotEquals"
    #   variable = "aws:sourceVpce"
    #   values   = ["${aws_vpc_endpoint.nrg_pci_prod_s3_interface.id}"]
    # }
  }
}

/*
data "aws_iam_policy_document" "nrg_pci_call_cxone_recording_s3_policy_doc" {
  statement {
    sid = "S3CallRecordingXferPolicyCXone"

    effect = "Allow"

    actions = concat(
      local.s3_list_bucket_actions,
      local.s3_aws_datasync_actions      
    )
    
    resources = [
      "${module.call_recordings_archival_s3s["cxone"].arn}",
      "${module.call_recordings_archival_s3s["cxone"].arn}/*"      
    ]

    principals {
       type        = "AWS"
       identifiers = [
        module.aws_datasync_s3_access_role.role_arn
        ]
    }
  }
}
*/

####################
# Create IAM Policy Document for ec2 Instances to Create tags
####################
data "aws_iam_policy_document" "nrg_pci_aws_datasync_agent_ec2_manage_tags_access" {
  statement {
    sid     = "ec2ListAccess"
    effect  = "Allow"
    actions = local.ec2_read_actions
    resources = [
      "*"
    ]
  }

  statement {
    sid     = "ec2ManageAccess"
    effect  = "Allow"
    actions = local.ec2_manage_actions
    resources = [
      "arn:aws:ec2:*:${local.aws_account_id.nrg_pci_prod}:instance/*"
    ]
  }
}


####################
# Create IAM Policy Document for ec2 Instances to Write Logs to CloudWatch
####################
data "aws_iam_policy_document" "nrg_pci_aws_datasync_agent_ec2_cloudwatch_access" {
  statement {
    sid     = "ec2CloudWatchAccess"
    effect  = "Allow"
    actions = local.cloudwatch_log_write_actions
    resources = [
      "*"
    ]
  }
}


data "aws_iam_policy_document" "nrg_pci_aws_datasync_secret_policy" {
  version = "2012-10-17"

  statement {
    sid    = "TerraformCloudUserAccess"
    effect = "Allow"
    actions = [
      "secretsmanager:DescribeSecret",
      "secretsmanager:GetResourcePolicy",
      "secretsmanager:GetSecretValue"
    ]
    resources = [
      "*"
    ]
    principals {
      type = "AWS"
      identifiers = [
        "arn:aws:sts::${local.aws_account_id.nrg_pci_prod}:assumed-role/${data.terraform_remote_state.terraform_cloud_user_workspace.outputs.terraform_TFC_role_name}/${data.terraform_remote_state.terraform_cloud_user_workspace.outputs.terraform_cloud_user_name}"
      ]
    }
  }
}


data "aws_iam_policy_document" "nrg_pci_aws_datasync_s3_access" {
  version = "2012-10-17"

  statement {
    sid = "S3AccessForAWSDatasync"

    actions = concat(
      local.s3_list_bucket_actions,
      local.s3_aws_datasync_actions
    )

    resources = [
      "arn:aws:s3:::${local.ccoe_naming_standards.site}-s3-${local.environment}-${local.brand}-call-recordings*",
      "arn:aws:s3:::${local.ccoe_naming_standards.site}-s3-${local.environment}-${local.brand}-call-recordings*/*",
      "arn:aws:s3:::${local.ccoe_naming_standards.site}-s3-${local.environment}-${local.brand}-logs",
      "arn:aws:s3:::${local.ccoe_naming_standards.site}-s3-${local.environment}-${local.brand}-logs/*"
    ]

  }

}

####################
# Create IAM Policy Document for lambda execution role to access call recordings in s3 Bucket
####################
data "aws_iam_policy_document" "nrg_pci_call_retrieval_s3_access" {
  statement {
    sid = "callretrievalS3ReadWriteAccess"

    actions = concat(
      local.s3_read_object_actions,
    )
    resources = [
      "arn:aws:s3:::${local.ccoe_naming_standards.site}-s3-${local.environment}-${local.brand}-call-recordings-voxai/",
      "arn:aws:s3:::${local.ccoe_naming_standards.site}-s3-${local.environment}-${local.brand}-call-recordings-voxai/*",
      "arn:aws:s3:::${local.ccoe_naming_standards.site}-s3-${local.environment}-${local.brand}-call-recordings-tpv/",
      "arn:aws:s3:::${local.ccoe_naming_standards.site}-s3-${local.environment}-${local.brand}-call-recordings-tpv/*",
      "arn:aws:s3:::${local.ccoe_naming_standards.site}-s3-${local.environment}-${local.brand}-call-recordings-verint/",
      "arn:aws:s3:::${local.ccoe_naming_standards.site}-s3-${local.environment}-${local.brand}-call-recordings-verint/*",
      "arn:aws:s3:::${local.ccoe_naming_standards.site}-s3-${local.environment}-${local.brand}-call-recordings-btverint/",
      "arn:aws:s3:::${local.ccoe_naming_standards.site}-s3-${local.environment}-${local.brand}-call-recordings-btverint/*",
      "arn:aws:s3:::${local.ccoe_naming_standards.site}-s3-${local.environment}-${local.brand}-call-recordings-calabrio/",
      "arn:aws:s3:::${local.ccoe_naming_standards.site}-s3-${local.environment}-${local.brand}-call-recordings-calabrio/*",
      "arn:aws:s3:::${local.ccoe_naming_standards.site}-s3-${local.environment}-${local.brand}-call-recordings-cxone/",
      "arn:aws:s3:::${local.ccoe_naming_standards.site}-s3-${local.environment}-${local.brand}-call-recordings-cxone/*",
      "arn:aws:s3:::${local.ccoe_naming_standards.site}-s3-${local.environment}-${local.brand}-call-recordings-agr/",
      "arn:aws:s3:::${local.ccoe_naming_standards.site}-s3-${local.environment}-${local.brand}-call-recordings-agr/*"
    ]
  }

  statement {
    sid = "callretrievalS3ListAccess"

    actions = local.s3_list_bucket_actions

    resources = [
      "arn:aws:s3:::${local.ccoe_naming_standards.site}-s3-${local.environment}-${local.brand}-call-recordings-voxai",
      "arn:aws:s3:::${local.ccoe_naming_standards.site}-s3-${local.environment}-${local.brand}-call-recordings-tpv",
      "arn:aws:s3:::${local.ccoe_naming_standards.site}-s3-${local.environment}-${local.brand}-call-recordings-verint",
      "arn:aws:s3:::${local.ccoe_naming_standards.site}-s3-${local.environment}-${local.brand}-call-recordings-btverint",
      "arn:aws:s3:::${local.ccoe_naming_standards.site}-s3-${local.environment}-${local.brand}-call-recordings-calabrio",
      "arn:aws:s3:::${local.ccoe_naming_standards.site}-s3-${local.environment}-${local.brand}-call-recordings-cxone",
      "arn:aws:s3:::${local.ccoe_naming_standards.site}-s3-${local.environment}-${local.brand}-call-recordings-agr"
    ]

  }
}

data "aws_iam_policy_document" "nrg_pci_aws_datasync_cloudwatch_logs_access" {
  version = "2012-10-17"

  statement {
    sid     = "CloudWatchAccess"
    effect  = "Allow"
    actions = local.cloudwatch_log_write_actions
    resources = [
      "${aws_cloudwatch_log_group.nrg_pci_cloudwatch_log_group.arn}:*"
    ]
    principals {
      identifiers = ["datasync.amazonaws.com"]
      type        = "Service"
    }
    condition {
      test     = "ArnLike"
      values   = ["arn:aws:datasync:${local.aws_region}:${local.aws_account_id.nrg_pci_prod}:task/*"]
      variable = "aws:SourceArn"
    }
    condition {
      test     = "StringEquals"
      values   = ["${local.aws_account_id.nrg_pci_prod}"]
      variable = "aws:SourceAccount"
    }

  }
}

####################
# Create IAM Policy Document for Private API Gateway Resource Policy
####################
data "aws_iam_policy_document" "call_retrieval_private_api_gw_policy_doc" {
  statement {
    sid = "APIGatewayResourcePolicy"

    actions = ["execute-api:Invoke"]

    resources = [
      for api_gateway_execution_arn in values(aws_api_gateway_rest_api.call_retrieval_private_api_gateways)[*]["execution_arn"] :
      "${api_gateway_execution_arn}/*"
    ]

    principals {
      type        = "*"
      identifiers = ["*"]
    }

    condition {
      test     = "StringEquals"
      variable = "aws:sourceVpce"
      values   = [aws_vpc_endpoint.nrg_pci_prod_private_api_gw_vpc_endpoint.id]
    }
  }
}

#########################################################
############# CUSTOM POLICIES : START ###################
#########################################################
data "aws_iam_policy_document" "s3_ops_assets_policy_doc" {
  statement {
    sid     = "s3OpsAssetsReadAccess"
    actions = local.s3_read_actions
    resources = [
      "${local.s3_ops_bucket_arn}/*"
    ]
    principals {
      type        = "AWS"
      identifiers = [module.lambda_at_edge_execution_role.role_arn]
    }
  }
  statement {
    sid     = "AllowCloudFrontServicePrincipal"
    actions = local.s3_getobject_actions
    resources = [
      "${local.s3_ops_bucket_arn}/${local.s3_nrg_pci_call_retrieval_ops_config_folder}/*"
    ]
    principals {
      type        = "Service"
      identifiers = ["cloudfront.amazonaws.com"]
    }
    condition {
      test     = "ForAnyValue:StringEquals"
      variable = "aws:sourcearn"
      values   = [module.app_cloudfronts.cloudfront_distribution_arn]
    }
  }
}

data "aws_iam_policy_document" "s3_static_assets_policy_docs" {
  statement {
    sid       = "${local.app_display_name}S3WWWPolicy"
    actions   = local.s3_getobject_actions
    effect    = "Allow"
    resources = ["${module.call_retrieval_static_assests_s3.arn}/*"]
    principals {
      type        = "*"
      identifiers = ["*"]
    }
    condition {
      test     = "StringEquals"
      variable = "aws:sourceVpce"
      values   = [aws_vpc_endpoint.nrg_pci_prod_s3_vpc_endpoint.id]
    }
  }
  statement {
    sid     = "CloudFrontAccessGet"
    actions = local.s3_getobject_actions
    effect  = "Allow"
    resources = [
      "${module.call_retrieval_static_assests_s3.arn}/*"
    ]
    principals {
      type        = "Service"
      identifiers = ["cloudfront.amazonaws.com"]
    }
    condition {
      test     = "ForAnyValue:StringEquals"
      variable = "aws:sourcearn"
      values   = [module.app_cloudfronts.cloudfront_distribution_arn]
    }
  }
  statement {
    sid     = "CloudFrontAccessGetandList"
    actions = local.s3_listbucket_actions
    effect  = "Allow"
    resources = [
      "${module.call_retrieval_static_assests_s3.arn}"
    ]
    principals {
      type        = "Service"
      identifiers = ["cloudfront.amazonaws.com"]
    }
    condition {
      test     = "ForAnyValue:StringEquals"
      variable = "aws:sourcearn"
      values   = [module.app_cloudfronts.cloudfront_distribution_arn]
    }
  }
}

data "aws_iam_policy_document" "nrg_pci_call_agr_recording_s3_policy_doc" {
  statement {
    sid = "S3CallRecordingXferPolicyAGR"

    effect = "Allow"

    actions = concat(
      local.s3_list_bucket_actions,
      local.s3_aws_datasync_actions
    )

    resources = [
      "${module.call_recordings_archival_s3s["agr"].arn}",
      "${module.call_recordings_archival_s3s["agr"].arn}/*"
    ]

    principals {
      type        = "AWS"
      identifiers = [module.aws_datasync_s3_access_role.role_arn]
    }

    # condition {
    #   test     = "StringNotEquals"
    #   variable = "aws:sourceVpce"
    #   values   = ["${aws_vpc_endpoint.nrg_pci_prod_s3_interface.id}"]
    # }
  }
}


####################
# Cache policy to be used with CloudFront for S3 Origin
####################
resource "aws_cloudfront_cache_policy" "cf-s3-origin-cache-policy" {
  name        = "${local.common_name_prefix}-nrg-pci-cf-s3-origin-cache-policy"
  comment     = "${local.app_display_name} Cloudfront cache policy for S3 Ops Assets and Static Assets origins"
  default_ttl = 1800
  max_ttl     = 1800
  min_ttl     = 1800
  parameters_in_cache_key_and_forwarded_to_origin {
    enable_accept_encoding_brotli = true
    enable_accept_encoding_gzip	= true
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
# Create IAM policy document for OE Application Runtime Access
# Used in role: svc-nrg-pci-lambda-execution-role-prod
####################
data "aws_iam_policy_document" "nrg_pci_api_gateway_access" {
  version = "2012-10-17"

  statement {
    sid     = "APIGatewayRoles"
    effect  = "Allow"
    actions = local.api_gateway_actions
    resources = concat([
      "arn:aws:apigateway:${local.aws_region}::/apikeys/*",
      "arn:aws:apigateway:${local.aws_region}::/apikeys"
      ], [
      for api_gateway_id in values(aws_api_gateway_rest_api.call_retrieval_private_api_gateways)[*]["id"] :
      "arn:aws:apigateway:${local.aws_region}::/restapis/${api_gateway_id}"
      ], [
      for api_gateway_id in values(aws_api_gateway_rest_api.call_retrieval_private_api_gateways)[*]["id"] :
      "arn:aws:apigateway:${local.aws_region}::/restapis/${api_gateway_id}/*"
    ])
  }
}

data "aws_iam_policy_document" "nrg_pci_cognito_userpool_access" {
  version = "2012-10-17"

  statement {
    sid     = "CognitoUserPoolRead"
    effect  = "Allow"
    actions = local.cognito_read_actions
    resources = [
      module.app_cognito_pools.cognito_user_pool_arn
    ]
  }

  statement {
    sid     = "CognitoUserPoolWrite"
    effect  = "Allow"
    actions = local.cognito_write_actions
    resources = [
      module.app_cognito_pools.cognito_user_pool_arn
    ]
  }
}

####################
# Create IAM Policy Document for Parameter Store Access
####################
data "aws_iam_policy_document" "nrg_pci_parameter_store_access" {
  version = "2012-10-17"

  statement {
    sid     = "SSMRead"
    effect  = "Allow"
    actions = local.ssm_read_actions
    resources = [
      "*"
    ]
  }
}

####################
# Create IAM Policy Document for Secrets Manager Access
####################
data "aws_iam_policy_document" "nrg_pci_secrets_manager_access" {
  version = "2012-10-17"

  statement {
    sid     = "SecretManagerGet"
    effect  = "Allow"
    actions = local.secrets_manager_retrieve_project_secret_actions
    resources = [
      "arn:aws:secretsmanager:${local.aws_region}:${local.aws_account_id.nrg_pci_prod}:secret:secrets/kv/app/*"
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
# Create IAM Policy Document for Lambda Execution Access
####################
data "aws_iam_policy_document" "nrg_pci_lambda_execution_access" {
  version = "2012-10-17"

  statement {
    sid     = "LambdaRoles"
    effect  = "Allow"
    actions = local.lambda_actions
    resources = [
      "arn:aws:lambda:${local.aws_region}:${local.aws_account_id.nrg_pci_prod}:function:*"
    ]
  }
}

####################
# Create IAM Policy Document for SES Access
####################
data "aws_iam_policy_document" "nrg_pci_ses_access" {
  version = "2012-10-17"

  statement {
    sid     = "sesSendMailRoles"
    effect  = "Allow"
    actions = local.ses_mail_actions
    resources = [
      "arn:aws:ses:${local.aws_region}:${local.aws_account_id.nrg_pci_prod}:identity/*"
    ]
  }
}

####################
# Create IAM Policy Document for SQS Access
####################
data "aws_iam_policy_document" "nrg_pci_sqs_access" {
  version = "2012-10-17"

  statement {
    sid     = "sqsMessageRoles"
    effect  = "Allow"
    actions = local.sqs_message_actions
    resources = [
      "arn:aws:sqs:${local.aws_region}:${local.aws_account_id.nrg_pci_prod}:*"
    ]
  }
}

####################
# Create IAM Policy Document for SNS Access
####################
data "aws_iam_policy_document" "nrg_pci_sns_access" {
  version = "2012-10-17"

  statement {
    sid     = "snsTopicRoles"
    effect  = "Allow"
    actions = local.sns_topic_actions
    resources = [
      "arn:aws:sns:${local.aws_region}:${local.aws_account_id.nrg_pci_prod}:*"
    ]
  }
}

data "aws_iam_policy_document" "nrg_pci_iam_passrole_access" {
  version = "2012-10-17"

  statement {
    sid     = "PassRoleAccess"
    effect  = "Allow"
    actions = local.iam_pass_role_actions
    resources = [
      module.nrg_pci_lambda_execution_role.role_arn,
      module.nrg_pci_lambda_deploy_role.role_arn
    ]
  }
}
