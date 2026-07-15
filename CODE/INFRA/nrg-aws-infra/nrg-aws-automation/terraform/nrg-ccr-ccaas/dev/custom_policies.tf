####################
# Create policy documents for CCAAS API Runtime
# Used in role: svc-nrg-ccr-ccaas-lambda-execution-role-dev
####################
data "aws_iam_policy_document" "nrg_ccr_ccaas_api_gateway_access" {
  version = "2012-10-17"

  statement {
    sid     = "APIGatewayRoles"
    effect  = "Allow"
    actions = local.api_gateway_actions
    resources = concat([
      "arn:aws:apigateway:${local.aws_region}::/restapis/${aws_api_gateway_rest_api.ccr_ccaas_api_gw.id}/*",
      "arn:aws:apigateway:${local.aws_region}::/restapis/${aws_api_gateway_rest_api.ccr_ccaas_api_gw.id}",
      "arn:aws:apigateway:${local.aws_region}::/apikeys",
      "arn:aws:apigateway:${local.aws_region}::/apikeys/*",
      "arn:aws:apigateway:${local.aws_region}::/apis/*",
      "arn:aws:apigateway:${local.aws_region}::/tags/*"
      ], [
      for api_gateway_id in module.pci_cloudfront_remittance_bank.rest_api_gateway_ids :
      "arn:aws:apigateway:${local.aws_region}::/restapis/${api_gateway_id}"
      ], [
      for api_gateway_id in module.pci_cloudfront_remittance_bank.rest_api_gateway_ids :
      "arn:aws:apigateway:${local.aws_region}::/restapis/${api_gateway_id}/*"
      ], [
      for api_gateway_id in module.pci_cloudfront_remittance_bank.http_api_gateway_ids :
      "arn:aws:apigateway:${local.aws_region}::/v2/apis/${api_gateway_id}"
      ], [
      for api_gateway_id in module.pci_cloudfront_remittance_bank.http_api_gateway_ids :
      "arn:aws:apigateway:${local.aws_region}::/v2/apis/${api_gateway_id}/*"
      ], [
      for api_gateway_id in module.pci_cloudfront_remittance_bank.http_api_gateway_ids :
      "arn:aws:apigateway:${local.aws_region}::/apis/${api_gateway_id}"
      ], [
      for api_gateway_id in module.pci_cloudfront_remittance_bank.http_api_gateway_ids :
      "arn:aws:apigateway:${local.aws_region}::/apis/${api_gateway_id}/*"
      ], [
      for api_gateway_id in module.pci_cloudfront_remittance_card.rest_api_gateway_ids :
      "arn:aws:apigateway:${local.aws_region}::/restapis/${api_gateway_id}"
      ], [
      for api_gateway_id in module.pci_cloudfront_remittance_card.rest_api_gateway_ids :
      "arn:aws:apigateway:${local.aws_region}::/restapis/${api_gateway_id}/*"
      ], [
      for api_gateway_id in module.pci_cloudfront_remittance_card.http_api_gateway_ids :
      "arn:aws:apigateway:${local.aws_region}::/v2/apis/${api_gateway_id}"
      ], [
      for api_gateway_id in module.pci_cloudfront_remittance_card.http_api_gateway_ids :
      "arn:aws:apigateway:${local.aws_region}::/v2/apis/${api_gateway_id}/*"
      ], [
      for api_gateway_id in module.pci_cloudfront_remittance_card.http_api_gateway_ids :
      "arn:aws:apigateway:${local.aws_region}::/apis/${api_gateway_id}"
      ], [
      for api_gateway_id in module.pci_cloudfront_remittance_card.http_api_gateway_ids :
      "arn:aws:apigateway:${local.aws_region}::/apis/${api_gateway_id}/*"
      ], [
      for api_gateway_id in module.pci_cloudfront_remittance.rest_api_gateway_ids :
      "arn:aws:apigateway:${local.aws_region}::/restapis/${api_gateway_id}"
      ], [
      for api_gateway_id in module.pci_cloudfront_remittance.rest_api_gateway_ids :
      "arn:aws:apigateway:${local.aws_region}::/restapis/${api_gateway_id}/*"
      ], [
      for api_gateway_id in module.pci_cloudfront_remittance.http_api_gateway_ids :
      "arn:aws:apigateway:${local.aws_region}::/v2/apis/${api_gateway_id}"
      ], [
      for api_gateway_id in module.pci_cloudfront_remittance.http_api_gateway_ids :
      "arn:aws:apigateway:${local.aws_region}::/v2/apis/${api_gateway_id}/*"
      ], [
      for api_gateway_id in module.pci_cloudfront_remittance.http_api_gateway_ids :
      "arn:aws:apigateway:${local.aws_region}::/apis/${api_gateway_id}"
      ], [
      for api_gateway_id in module.pci_cloudfront_remittance.http_api_gateway_ids :
      "arn:aws:apigateway:${local.aws_region}::/apis/${api_gateway_id}/*"
      ])
  }
}
data "aws_iam_policy_document" "nrg_ccr_ccaas_parameter_store_access" {
  version = "2012-10-17"

  statement {
    sid     = "SSMRead"
    effect  = "Allow"
    actions = local.ssm_read_actions
    resources = [
      //"arn:aws:ssm:${local.aws_region}:${local.aws_account_id.nrg_ccr_dev}:parameter/${local.company}-${local.brand}-${local.environment}/${local.project}/*"
      "*"
    ]
  }
}

data "aws_iam_policy_document" "nrg_ccr_dev_ccaas_api_secrets_manager_access" {
  version = "2012-10-17"

  statement {
    sid     = "SecretManagerRead"
    effect  = "Allow"
    actions = local.secrets_manager_read_actions
    resources = [
    "arn:aws:secretsmanager:${local.aws_region}:${local.aws_account_id.nrg_ccr_dev}:secret:secrets/kv/ccaas/*",
    "arn:aws:secretsmanager:${local.aws_region}:${local.aws_account_id.nrg_ccr_dev}:secret:secrets/kv/digital-api/*",
    "arn:aws:secretsmanager:${local.aws_region}:${local.aws_account_id.nrg_ccr_dev}:secret:secrets/kv/cybersource/*",
    "arn:aws:secretsmanager:${local.aws_region}:${local.aws_account_id.nrg_ccr_dev}:secret:${local.company}-${local.brand}-${local.project}-${local.environment}-*"]
  }
}

data "aws_iam_policy_document" "nrg_ccr_dev_ccaas_api_iam_access" {
  version = "2012-10-17"

  statement {
    sid     = "PassRoleAccess"
    effect  = "Allow"
    actions = local.iam_pass_role_actions
    resources = [
      module.ccaas_lambda_execution_role_dev.role_arn
    ]
  }
}

data "aws_iam_policy_document" "nrg_ccr_ccaas_lambda_execution_access" {
  version = "2012-10-17"

  statement {
    sid     = "LambdaRoles"
    effect  = "Allow"
    actions = local.lambda_actions
    resources = [
      "arn:aws:lambda:${local.aws_region}:${local.aws_account_id.nrg_ccr_dev}:function:*"
    ]
  }
}


data "aws_iam_policy_document" "nrg_ccr_ccaas_cloudwatch_logs_access" {
  version = "2012-10-17"

  statement {
    sid     = "CloudWatchAccess"
    effect  = "Allow"
    actions = local.cloudwatch_log_write_actions
    resources = [
      aws_cloudwatch_log_group.nrg_ccr_ccaas_cloudwatch_log_group.arn
    ]
  }
}

####################
# Create IAM Policy Document for Parameter Store Access
####################
data "aws_iam_policy_document" "nrg_ccr_parameter_store_access" {
  version = "2012-10-17"

  statement {
    sid     = "SSMRead"
    effect  = "Allow"
    actions = local.ssm_read_actions
    resources = [
      "arn:aws:ssm:${local.aws_region}:${local.aws_account_id.nrg_ccr_dev}:parameter/app/*"
    ]
  }
}

####################
# Create IAM Policy Document for Secrets Manager Access
####################
data "aws_iam_policy_document" "nrg_ccr_secrets_manager_access" {
  version = "2012-10-17"

  statement {
    sid     = "SecretManagerGet"
    effect  = "Allow"
    actions = local.secrets_manager_retrieve_project_secret_actions
    resources = [
      "arn:aws:secretsmanager:${local.aws_region}:${local.aws_account_id.nrg_ccr_dev}:secret:secrets/kv/cybersource-proxy/*"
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
# Create IAM Policy Document for PCI Remittance S3 Bucket VPC Endpoint Access
####################
data "aws_iam_policy_document" "nrg_remittance_app_bucket_policy_doc" {
  statement {
    sid = "Access-to-specific-VPCE-only"

    actions = concat(
      local.s3_read_actions,
      local.s3_write_actions
    )

    resources = ["arn:aws:s3:::${module.pci_cloudfront_remittance.s3_bucket_ids["app_bucket"]}/*"]
    principals {
      type        = "*"
      identifiers = ["*"]
    }

    condition {
      test     = "StringEquals"
      variable = "aws:sourceVpce"
      values   = [aws_vpc_endpoint.nrg_ccr_dev_s3.id]
    }
  }

  statement {
    sid     = "AllowCloudFrontServicePrincipal"
    actions = local.s3_read_actions
    resources = [
      "arn:aws:s3:::${module.pci_cloudfront_remittance.s3_bucket_ids["app_bucket"]}/*"
    ]
    principals {
      type        = "Service"
      identifiers = ["cloudfront.amazonaws.com"]
    }
    condition {
      test     = "ForAnyValue:StringEquals"
      variable = "aws:sourcearn"
      values   = [module.pci_cloudfront_remittance.cloudfront_distribution_arn]
    }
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

####################
# Create IAM Policy Document for PCI Remittance Bank S3 Bucket VPC Endpoint Access
####################
data "aws_iam_policy_document" "nrg_remittance_bank_app_bucket_policy_doc" {
  statement {
    sid = "Access-to-specific-VPCE-only"

    actions = concat(
      local.s3_read_actions,
      local.s3_write_actions
    )

    resources = ["arn:aws:s3:::${module.pci_cloudfront_remittance_bank.s3_bucket_ids["app_bucket"]}/*"]
    principals {
      type        = "*"
      identifiers = ["*"]
    }

    condition {
      test     = "StringEquals"
      variable = "aws:sourceVpce"
      values   = [aws_vpc_endpoint.nrg_ccr_dev_s3.id]
    }
  }

  statement {
    sid     = "AllowCloudFrontServicePrincipal"
    actions = local.s3_read_actions
    resources = [
      "arn:aws:s3:::${module.pci_cloudfront_remittance_bank.s3_bucket_ids["app_bucket"]}/*"
    ]
    principals {
      type        = "Service"
      identifiers = ["cloudfront.amazonaws.com"]
    }
    condition {
      test     = "ForAnyValue:StringEquals"
      variable = "aws:sourcearn"
      values   = [module.pci_cloudfront_remittance_bank.cloudfront_distribution_arn]
    }
  }
}

####################
# Create IAM Policy Document for PCI Remittance Card S3 Bucket VPC Endpoint Access
####################
data "aws_iam_policy_document" "nrg_remittance_card_app_bucket_policy_doc" {
  statement {
    sid = "Access-to-specific-VPCE-only"

    actions = concat(
      local.s3_read_actions,
      local.s3_write_actions
    )

    resources = ["arn:aws:s3:::${module.pci_cloudfront_remittance_card.s3_bucket_ids["app_bucket"]}/*"]
    principals {
      type        = "*"
      identifiers = ["*"]
    }

    condition {
      test     = "StringEquals"
      variable = "aws:sourceVpce"
      values   = [aws_vpc_endpoint.nrg_ccr_dev_s3.id]
    }
  }

  statement {
    sid     = "AllowCloudFrontServicePrincipal"
    actions = local.s3_read_actions
    resources = [
      "arn:aws:s3:::${module.pci_cloudfront_remittance_card.s3_bucket_ids["app_bucket"]}/*"
    ]
    principals {
      type        = "Service"
      identifiers = ["cloudfront.amazonaws.com"]
    }
    condition {
      test     = "ForAnyValue:StringEquals"
      variable = "aws:sourcearn"
      values   = [module.pci_cloudfront_remittance_card.cloudfront_distribution_arn]
    }
  }
}

####################
# Create IAM Policy Document for pci remittance Bucket VPC Endpoint Access
####################
data "aws_iam_policy_document" "s3_ops_assets_policy_doc" {
  statement {
    sid     = "AllowCloudFrontServicePrincipalPCIRemittanceBank"
    actions = local.s3_read_actions
    resources = [
      "${module.digital_ops_assets_s3.arn}/${local.s3_remittance_bank_ops_config_folder_dev}/*"
    ]
    principals {
      type        = "Service"
      identifiers = ["cloudfront.amazonaws.com"]
    }
    condition {
      test     = "ForAnyValue:StringEquals"
      variable = "aws:sourcearn"
      values   = [module.pci_cloudfront_remittance_bank.cloudfront_distribution_arn]
    }
  }
  
  statement {
    sid     = "AllowCloudFrontServicePrincipalPCIRemittanceCard"
    actions = local.s3_read_actions
    resources = [
      "${module.digital_ops_assets_s3.arn}/${local.s3_remittance_card_ops_config_folder_dev}/*"
    ]
    principals {
      type        = "Service"
      identifiers = ["cloudfront.amazonaws.com"]
    }
    condition {
      test     = "ForAnyValue:StringEquals"
      variable = "aws:sourcearn"
      values   = [module.pci_cloudfront_remittance_card.cloudfront_distribution_arn]
    }
  }
  
  statement {
    sid     = "AllowCloudFrontServicePrincipalPCI4Remittance"
    actions = local.s3_read_actions
    resources = [
      "${module.digital_ops_assets_s3.arn}/${local.s3_remittance_ops_config_folder_dev}/*"
    ]
    principals {
      type        = "Service"
      identifiers = ["cloudfront.amazonaws.com"]
    }
    condition {
      test     = "ForAnyValue:StringEquals"
      variable = "aws:sourcearn"
      values   = [module.pci_cloudfront_remittance.cloudfront_distribution_arn]
    }
  }
}