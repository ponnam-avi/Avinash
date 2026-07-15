####################
# Create IAM policy document for paycc Application Runtime Access
####################
data "aws_iam_policy_document" "paycc_api_gateway_access" {
  version = "2012-10-17"

  statement {
    sid     = "APIGatewayRoles"
    effect  = "Allow"
    actions = local.api_gateway_actions
    resources = concat([
      /*"arn:aws:apigateway:${local.aws_region}::/restapis/${aws_api_gateway_rest_api.oe_private_api_gw.id}/*",
      "arn:aws:apigateway:${local.aws_region}::/restapis/${aws_api_gateway_rest_api.oe_private_api_gw.id}",*/
      "arn:aws:apigateway:${local.aws_region}::/apikeys/*",
      "arn:aws:apigateway:${local.aws_region}::/apikeys"
      ], [
      for api_gateway_id in values(module.external_digital_public_api_gateways)[*]["id"] :
      "arn:aws:apigateway:${local.aws_region}::/restapis/${api_gateway_id}"
      ], [
      for api_gateway_id in values(module.external_digital_public_api_gateways)[*]["id"] :
      "arn:aws:apigateway:${local.aws_region}::/restapis/${api_gateway_id}/*"
      ])
  }
}

####################
# Create IAM policy document for payccr Application Runtime Access
####################
data "aws_iam_policy_document" "payccr_api_gateway_access" {
  version = "2012-10-17"

  statement {
    sid     = "APIGatewayRoles"
    effect  = "Allow"
    actions = local.api_gateway_actions
    resources = concat([
      "arn:aws:apigateway:${local.aws_region}::/apikeys/*",
      "arn:aws:apigateway:${local.aws_region}::/apikeys"
      ], [
      for api_gateway_id in values(module.internal_digital_public_api_gateways)[*]["id"] :
      "arn:aws:apigateway:${local.aws_region}::/restapis/${api_gateway_id}"
      ], [
      for api_gateway_id in values(module.internal_digital_public_api_gateways)[*]["id"] :
      "arn:aws:apigateway:${local.aws_region}::/restapis/${api_gateway_id}/*"
    ])
  }
}

####################
# Create IAM Policy Document for Lambda Execution Access
####################
data "aws_iam_policy_document" "lambda_execution_access" {
  version = "2012-10-17"

  statement {
    sid     = "LambdaRoles"
    effect  = "Allow"
    actions = local.lambda_actions
    resources = [
      "arn:aws:lambda:${local.aws_region}:${local.aws_account_id.pci}:function:*"
    ]
  }
}

####################
# Create IAM Policy Document for Lambda Execution Access
####################
data "aws_iam_policy_document" "lb_access" {
  version = "2012-10-17"

  statement {
    sid     = "LambdaRoles"
    effect  = "Allow"
    actions = local.lb_actions
    resources = [
      "arn:aws:elasticloadbalancing:${local.aws_region}:${local.aws_account_id.pci}:loadbalancer/app/*"
    ]
  }
}

####################
# Create IAM Policy Document for paycc Bucket VPC Endpoint Access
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
      identifiers = [module.lambda_at_edge_execution_role.role_arn]
    }
  }
  statement {
    sid     = "AllowCloudFrontServicePrincipalPaycc"
    actions = local.s3_read_actions
    resources = [
      "${module.digital_ops_assets_s3.arn}/${local.s3_paycc_ops_config_folder_dev}/*"
    ]
    principals {
      type        = "Service"
      identifiers = ["cloudfront.amazonaws.com"]
    }
    condition {
      test     = "ForAnyValue:StringEquals"
      variable = "aws:sourcearn"
      values   = [module.paycc_cloudfront.cloudfront_distribution_arn]
    }
  }

  statement {
    sid     = "AllowCloudFrontServicePrincipalPayccr"
    actions = local.s3_read_actions
    resources = [
      "${module.digital_ops_assets_s3.arn}/${local.s3_pay_ccr_ops_config_folder_dev}/*"
    ]
    principals {
      type        = "Service"
      identifiers = ["cloudfront.amazonaws.com"]
    }
    condition {
      test     = "ForAnyValue:StringEquals"
      variable = "aws:sourcearn"
      values   = [module.pay_ccr_cloudfront.cloudfront_distribution_arn]
    }
  }

  statement {
    sid     = "AllowCloudFrontServicePrincipalPCICallArchival"
    actions = local.s3_read_actions
    resources = [
      "${module.digital_ops_assets_s3.arn}/${local.s3_call_archival_ops_config_folder_dev}/*"
    ]
    principals {
      type        = "Service"
      identifiers = ["cloudfront.amazonaws.com"]
    }
    condition {
      test     = "ForAnyValue:StringEquals"
      variable = "aws:sourcearn"
      values   = [data.terraform_remote_state.pci_call_archival_dev_workspace.outputs.app_cloudfront_distribution_arn]
    }
  }
}

data "aws_iam_policy_document" "s3_logs_policy_doc" {
  statement {
    sid = "AccessToSpecificVPCEOnly"
    effect  = "Allow"
    actions = concat(
      local.s3_read_actions,
      local.s3_write_actions
    )

    # principals {
    #   type        = "*"
    #   identifiers = ["*"]
    # }

    resources = ["${module.digital_logs_s3.arn}/*"]

    condition {
      test     = "StringEquals"
      variable = "aws:sourceVpce"
      values   = ["vpce-0fd1c05c4aeebd086"]
    }
  }
}

data "aws_iam_policy_document" "s3_internal_static_assets_policy_docs" {
  statement {
    sid = "AccessToSpecificVPCOnly"
    effect  = "Allow"
    actions = concat(
      local.s3_read_actions,
      local.s3_write_actions
    )

    resources = ["${module.paycc_internal_static_assets_s3.arn}","${module.paycc_internal_static_assets_s3.arn}/*"]

    principals {
      type        = "*"
      identifiers = ["*"]
    }

    condition {
      test     = "StringEquals"
      variable = "aws:sourceVpce"
      values   = ["vpce-0fd1c05c4aeebd086"]
    }
  }
  statement {
    sid     = "CloudFrontAccessGet"
    actions = local.s3_read_actions
    effect  = "Allow"
    resources = ["${module.paycc_internal_static_assets_s3.arn}","${module.paycc_internal_static_assets_s3.arn}/*"]
    principals {
      type        = "Service"
      identifiers = ["cloudfront.amazonaws.com"]
    }
    condition {
      test     = "ForAnyValue:StringEquals"
      variable = "aws:sourcearn"
      values   = [module.pay_ccr_cloudfront.cloudfront_distribution_arn]
    }
  }
  statement {
    sid     = "CloudFrontAccessGetandList"
    actions = local.s3_listbucket_actions
    effect  = "Allow"
    resources = ["${module.paycc_internal_static_assets_s3.arn}","${module.paycc_internal_static_assets_s3.arn}/*"]
    principals {
      type        = "Service"
      identifiers = ["cloudfront.amazonaws.com"]
    }
    condition {
      test     = "ForAnyValue:StringEquals"
      variable = "aws:sourcearn"
      values   = [module.pay_ccr_cloudfront.cloudfront_distribution_arn]
    }
  }
}

data "aws_iam_policy_document" "s3_external_static_assets_policy_docs" {
  statement {
    sid = "AccessToSpecificVPCOnly"
    effect  = "Allow"
    actions = concat(
      local.s3_read_actions,
      local.s3_write_actions
    )

    resources = ["${module.paycc_external_static_assets_s3.arn}","${module.paycc_external_static_assets_s3.arn}/*"]

    principals {
      type        = "*"
      identifiers = ["*"]
    }

    condition {
      test     = "StringEquals"
      variable = "aws:sourceVpce"
      values   = ["vpce-0fd1c05c4aeebd086"]
    }
  }
  statement {
    sid     = "CloudFrontAccessGet"
    actions = local.s3_read_actions
    effect  = "Allow"
    resources = ["${module.paycc_external_static_assets_s3.arn}","${module.paycc_external_static_assets_s3.arn}/*"]
    principals {
      type        = "Service"
      identifiers = ["cloudfront.amazonaws.com"]
    }
    condition {
      test     = "ForAnyValue:StringEquals"
      variable = "aws:sourcearn"
      values   = [module.paycc_cloudfront.cloudfront_distribution_arn]
    }
  }
  statement {
    sid     = "CloudFrontAccessGetandList"
    actions = local.s3_listbucket_actions
    effect  = "Allow"
    resources = ["${module.paycc_external_static_assets_s3.arn}","${module.paycc_external_static_assets_s3.arn}/*"]
    principals {
      type        = "Service"
      identifiers = ["cloudfront.amazonaws.com"]
    }
    condition {
      test     = "ForAnyValue:StringEquals"
      variable = "aws:sourcearn"
      values   = [module.paycc_cloudfront.cloudfront_distribution_arn]
    }
  }
}

data "aws_iam_policy_document" "cloudwatch_logs_access" {
  version = "2012-10-17"

  statement {
    sid       = "CloudWatchAccess"
    effect    = "Allow"
    actions   = local.cloudwatch_log_write_actions
    resources = ["*"]
  }
}

####################
# Create IAM Policy Document for Secrets Manager Access
####################
data "aws_iam_policy_document" "nrg_paycc_secrets_manager_access" {
  version = "2012-10-17"

  statement {
    sid     = "SecretManagerGet"
    effect  = "Allow"
    actions = local.secrets_manager_retrieve_project_secret_actions
    resources = [
      "arn:aws:secretsmanager:${local.aws_region}:${local.aws_account_id.pci}:secret:secrets/kv/app/paycc/*",
      "arn:aws:secretsmanager:${local.aws_region}:${local.aws_account_id.pci}:secret:secrets/kv/app/payccr/*",
      "arn:aws:secretsmanager:${local.aws_region}:${local.aws_account_id.pci}:secret:secrets/kv/app/cybersource/*"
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
# Create IAM Policy Document for Secrets Manager Access
####################
data "aws_iam_policy_document" "nrg_payccr_secrets_manager_access" {
  version = "2012-10-17"

  statement {
    sid     = "SecretManagerGet"
    effect  = "Allow"
    actions = local.secrets_manager_retrieve_project_secret_actions
    resources = [
      "arn:aws:secretsmanager:${local.aws_region}:${local.aws_account_id.pci}:secret:secrets/kv/app/payccr/*",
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

# ####################
# # Create IAM Policy Document for Parameter Store Access
# ####################
# data "aws_iam_policy_document" "nrg_pci_paycc_parameter_store_access" {
#   version = "2012-10-17"

#   statement {
#     sid     = "SSMRead"
#     effect  = "Allow"
#     actions = local.ssm_read_actions
#     resources = [
#       "*"
#     ]
#   }
# }

####################
# Create IAM Policy Document for SES Access
####################
data "aws_iam_policy_document" "nrg_pci_paycc_ses_access" {
  version = "2012-10-17"

  statement {
    sid     = "sesSendMailRoles"
    effect  = "Allow"
    actions = local.ses_mail_actions
    resources = [
      "arn:aws:ses:${local.aws_region}:${local.aws_account_id.pci}:identity/*"
    ]
  }
}

####################
# Create IAM Policy Document for SQS Access
####################
data "aws_iam_policy_document" "nrg_pci_paycc_sqs_access" {
  version = "2012-10-17"

  statement {
    sid     = "sqsMessageRoles"
    effect  = "Allow"
    actions = local.sqs_message_actions
    resources = [
      "arn:aws:sqs:${local.aws_region}:${local.aws_account_id.pci}:*"
    ]
  }
}

####################
# Create IAM Policy Document for SNS Access
####################
data "aws_iam_policy_document" "nrg_pci_paycc_sns_access" {
  version = "2012-10-17"

  statement {
    sid     = "snsTopicRoles"
    effect  = "Allow"
    actions = local.sns_topic_actions
    resources = [
      "arn:aws:sns:${local.aws_region}:${local.aws_account_id.pci}:*"
    ]
  }
}


## Custom Policies Needed for Dyntarace Setup : start

####################
# Create IAM Policy Document for Monitored AWS Accounts ( AWS Monitoring Access )
####################
data "aws_iam_policy_document" "dynatrace_aws_monitoring_access" {
  statement {
    sid     = "DynatraceMonitorAWSServices"
    effect  = "Allow"
    actions = local.dynatrace_aws_monitoring_actions
    resources = [
      "*"
    ]
  }
}

####################
# Create IAM Policy Document for ec2 IAM Role to access Dynatrace ActiveGate AutoScaleGroup
####################
data "aws_iam_policy_document" "dynatrace_autoscalegroup_manage_access" {
  statement {
    sid     = "ASGListAccess"
    effect  = "Allow"
    actions = local.autoscalegroup_read_actions
    resources = [
      "*"
    ]
  }

  statement {
    sid     = "ASGManageAccess"
    effect  = "Allow"
    actions = local.autoscalegroup_manage_actions
    resources = [
      "arn:aws:autoscaling:*:${local.aws_account_id.pci}:autoScalingGroup:*:autoScalingGroupName/${aws_autoscaling_group.dynatrace_activegate1_asg.name}",
      "arn:aws:autoscaling:*:${local.aws_account_id.pci}:autoScalingGroup:*:autoScalingGroupName/${aws_autoscaling_group.dynatrace_activegate2_asg.name}"
    ]
  }
}

####################
# Create IAM Policy Document for ec2 Instances to Write Logs to CloudWatch
####################
data "aws_iam_policy_document" "dynatrace_ec2_cloudwatch_access" {
  statement {
    sid     = "ec2CloudWatchAccess"
    effect  = "Allow"
    actions = local.cloudwatch_log_write_actions
    resources = [
      "*"
    ]
  }
}

####################
# Create IAM Policy Document for ec2 Instances to Create Route53 Record
####################
data "aws_iam_policy_document" "dynatrace_ec2_route53_access" {
  statement {
    sid     = "Route53list"
    effect  = "Allow"
    actions = local.route53_read_actions
    resources = [
      "*"
    ]
  }

  statement {
    sid     = "ManageRoute53"
    effect  = "Allow"
    actions = local.route53_manage_actions
    resources = [
      "arn:aws:route53:::hostedzone/${data.terraform_remote_state.nrg_shared_network_infrastructure_workspace.outputs.nrg_pci_dev_private_zone_id}"
    ]
  }
}

####################
# Create IAM Policy Document for ec2 Instances to Create tags
####################
data "aws_iam_policy_document" "dynatrace_ec2_manage_tags_access" {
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
      "arn:aws:ec2:*:${local.aws_account_id.pci}:instance/*"
    ]
  }
}

####################
# Create IAM Policy Document for Secrets Manager Resource Policy for Dynatrace ActiveGate api tokens
#
# Note: Terraform needs access to read the Dynatrace ActiveGate api tokens Secrets in order to set cloud-init
#
####################
data "aws_iam_policy_document" "dynatrace_activegate_api_token_secret_policy" {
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
        "arn:aws:sts::${local.aws_account_id.pci}:assumed-role/${data.terraform_remote_state.terraform_cloud_user_workspace.outputs.terraform_TFC_dev_role_name}/${data.terraform_remote_state.terraform_cloud_user_workspace.outputs.terraform_cloud_user_name_dev}"
      ]
    }
  }
}

data "aws_iam_policy_document" "dynatrace_assume_policy" {
  version = "2012-10-17"
  statement {
    sid     = "AssumeMonitoringRoleAccess"
    effect  = "Allow"
    actions = ["sts:AssumeRole"]
    resources = [
      module.terraform_cloud_dt_svc_monitoring_role.role_arn
    ]
  }
}


## Custom Policies Needed for Dyntarace Setup : end