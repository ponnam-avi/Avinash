####################
# Create IAM Policy Document for Private API Gateway Resource Policy
####################
data "aws_iam_policy_document" "digital_east_private_api_gw_policy_doc" {
  statement {
    sid = "APIGatewayResourcePolicy"

    actions = ["execute-api:Invoke"]

    resources = [
      for api_gateway_execution_arn in values(aws_api_gateway_rest_api.digital_east_private_api_gateways)[*]["execution_arn"] :
      "${api_gateway_execution_arn}/*"
    ]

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
# Create IAM Policy Document for additional needed IAM permissions for NRG East Common Lambda functions
####################
data "aws_iam_policy_document" "nrg_east_digital_api_dynamodb_manager_access" {
  version = "2012-10-17"

  statement {
    sid     = "DynamoDBReadOnly"
    effect  = "Allow"
    actions = local.dynamodb_read_actions
    resources = [      
      "arn:aws:dynamodb:${local.aws_region}:${local.aws_account_id.nrg_east}:table/EastCommon*"
    ]
  }

  statement {
    sid     = "DynamoDBWriteAccess"
    effect  = "Allow"
    actions = local.dynamodb_write_actions
    resources = [      
      "arn:aws:dynamodb:${local.aws_region}:${local.aws_account_id.nrg_east}:table/EastCommon*"
    ]
  }

  statement {
    sid     = "DynamoDBManagePolicy"
    effect  = "Allow"
    actions = local.dynamodb_manage_actions
    resources = [      
      "arn:aws:dynamodb:${local.aws_region}:${local.aws_account_id.nrg_east}:table/EastCommon*"
    ]    
  }

    statement {
    sid     = "DynamoDBManageItems"
    effect  = "Allow"
    actions = local.dynamodb_manage_items_actions
    resources = [      
      "arn:aws:dynamodb:${local.aws_region}:${local.aws_account_id.nrg_east}:table/EastCommon*"
    ]
  }
}

####################
# Create IAM Policy Document for IAM Pass Role
####################
data "aws_iam_policy_document" "nrg_east_digital_api_iam_access" {
  version = "2012-10-17"
 
  statement {
    sid     = "PassRoleAccess"
    effect  = "Allow"
    actions = local.iam_pass_role_actions
    resources = [
      module.east_digital_api_oe_lambda_execution_role.role_arn,
      module.east_digital_api_oe_lambda_deploy_role.role_arn
    ]
  }
}

####################
# Create IAM Policy Document for Lambda Execution Access
####################
data "aws_iam_policy_document" "nrg_east_digital_api_lambda_execution_access" {
  version = "2012-10-17"
 
  statement {
    sid     = "LambdaRoles"
    effect  = "Allow"
    actions = local.lambda_actions
    resources = [
      "arn:aws:lambda:${local.aws_region}:${local.aws_account_id.nrg_east}:function:*"
    ]
  }
}

####################
# Create IAM Policy Document for Parameter Store Access
####################
data "aws_iam_policy_document" "nrg_east_digital_api_parameter_store_access" {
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
data "aws_iam_policy_document" "nrg_east_digital_api_secrets_manager_access" {
  version = "2012-10-17"
 
  statement {
    sid     = "SecretManagerGet"
    effect  = "Allow"
    actions = local.secrets_manager_retrieve_project_secret_actions
    resources = [
      "arn:aws:secretsmanager:${local.aws_region}:${local.aws_account_id.nrg_east}:secret:secrets/kv/spec/*",
      "arn:aws:secretsmanager:${local.aws_region}:${local.aws_account_id.nrg_east}:secret:secrets/kv/east/digital-api/*"
      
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

data "aws_iam_policy_document" "nrg_east_digital_api_cloudwatch_logs_access" {
  version = "2012-10-17"
 
  statement {
    sid       = "CloudWatchAccess"
    effect    = "Allow"
    actions   = local.cloudwatch_log_write_actions
    resources = ["*"]
  }
}

####################
# Create IAM Policy Document for Auth Capture Bucket VPC Endpoint Access defined in nrg-east-mynrgapp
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
      values   = [data.terraform_remote_state.nrg_east_mynrgapp_workspace.outputs.s3_gw_vpc_endpoint_id]
    }
  }
}

####################
# Create IAM Policy Document for Runtime role to read Online Enrollment Plan Documents s3 Bucket
####################
data "aws_iam_policy_document" "nrg_east_digital_api_auth_captures_access" {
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
# Create IAM policy document for OE Application Runtime Access
# Used in role: svc-nrg-east-reliant-oe-lambda-execution-role-prod
####################
data "aws_iam_policy_document" "oe_api_gateway_access" {
  version = "2012-10-17"

  statement {
    sid     = "APIGatewayRoles"
    effect  = "Allow"
    actions = local.api_gateway_actions
    resources = concat([
      "arn:aws:apigateway:${local.aws_region}::/apikeys/*",
      "arn:aws:apigateway:${local.aws_region}::/apikeys"
      ], [
      for api_gateway_id in values(module.digital_public_api_gateways)[*]["id"] :
      "arn:aws:apigateway:${local.aws_region}::/restapis/${api_gateway_id}"
      ], [
      for api_gateway_id in values(module.digital_public_api_gateways)[*]["id"] :
      "arn:aws:apigateway:${local.aws_region}::/restapis/${api_gateway_id}/*"
      ], [
      for api_gateway_id in values(aws_api_gateway_rest_api.digital_east_private_api_gateways)[*]["id"] :
      "arn:aws:apigateway:${local.aws_region}::/restapis/${api_gateway_id}"
      ], [
      for api_gateway_id in values(aws_api_gateway_rest_api.digital_east_private_api_gateways)[*]["id"] :
      "arn:aws:apigateway:${local.aws_region}::/restapis/${api_gateway_id}/*"
    ])
  }

}

data "aws_iam_policy_document" "nrg_east_digital_api_gateway_access" {
  version = "2012-10-17"

  statement {
    sid     = "APIGatewayRoles"
    effect  = "Allow"
    actions = local.api_gateway_actions
    resources = concat([
      "arn:aws:apigateway:${local.aws_region}::/apikeys/*",
      "arn:aws:apigateway:${local.aws_region}::/apikeys"
      ], [
      for api_gateway_id in values(module.digital_public_api_gateways)[*]["id"] :
      "arn:aws:apigateway:${local.aws_region}::/restapis/${api_gateway_id}"
      ], [
      for api_gateway_id in values(module.digital_public_api_gateways)[*]["id"] :
      "arn:aws:apigateway:${local.aws_region}::/restapis/${api_gateway_id}/*"
      ], [
      for api_gateway_id in values(aws_api_gateway_rest_api.digital_east_private_api_gateways)[*]["id"] :
      "arn:aws:apigateway:${local.aws_region}::/restapis/${api_gateway_id}"
      ], [
      for api_gateway_id in values(aws_api_gateway_rest_api.digital_east_private_api_gateways)[*]["id"] :
      "arn:aws:apigateway:${local.aws_region}::/restapis/${api_gateway_id}/*"
    ])
  }

}

####################
# Create IAM Policy Document for additional needed IAM permissions for east-digital-api-lambda-execution-role
####################
data "aws_iam_policy_document" "nrg_east_digital_api_additional_access" {
  version = "2012-10-17"

  statement {
    sid     = "DynamoDBReadOnly"
    effect  = "Allow"
    actions = local.dynamodb_read_actions
    resources = [      
      "arn:aws:dynamodb:${local.aws_region}:${local.aws_account_id.nrg_east}:table/mynrgapp*"
    ]
  }

  statement {
    sid     = "DynamoDBWriteAccess"
    effect  = "Allow"
    actions = local.dynamodb_write_actions
    resources = [      
      "arn:aws:dynamodb:${local.aws_region}:${local.aws_account_id.nrg_east}:table/mynrgapp*"
    ]
  }

  statement {
    sid     = "DynamoDBManagePolicy"
    effect  = "Allow"
    actions = local.dynamodb_manage_actions
    resources = [      
      "arn:aws:dynamodb:${local.aws_region}:${local.aws_account_id.nrg_east}:table/mynrgapp*"
    ]
  }

  statement {
    sid     = "SSMReadOnlyAccess"
    effect  = "Allow"
    actions = local.ssm_read_actions
    resources = [      
      "arn:aws:ssm:${local.aws_region}:${local.aws_account_id.nrg_east}:parameter/app/*"
    ]
  }

  statement {
    sid     = "CognitoUserPoolRead"
    effect  = "Allow"
    actions = local.cognito_read_actions
    resources = ["*"]
  }

  statement {
    sid     = "CognitoUserPoolList"
    effect  = "Allow"
    actions = local.cognito_list_actions
    resources = ["*"]
  }

  statement {
    sid     = "CognitoUserPoolWrite"
    effect  = "Allow"
    actions = local.cognito_write_actions
    resources = ["*"]
  }

  statement {
    sid     = "sesSendMailRolesPolicy"
    effect  = "Allow"
    actions = local.ses_mail_actions
    resources = [      
      
      "arn:aws:ses:${local.aws_region}:${local.aws_account_id.nrg_east}:identity/*"
    ]
  }
  statement {
    sid     = "sesAccess"
    effect  = "Allow"
    actions = local.ses_actions
    resources = [
      "arn:aws:ses:${local.aws_region}:${local.aws_account_id.nrg_east}:identity/*",
      "arn:aws:ses:${local.aws_region}:${local.aws_account_id.nrg_east}:template/*"
    ]
  }
   statement {
    sid = "s3ReadWriteAccess"

    actions = concat(
      local.s3_read_actions,
      local.s3_write_actions
    )

    resources = [
      "arn:aws:s3:::${local.ccoe_naming_standards.site}-s3-${local.environment}-${local.company}-${local.brand}-app-assets/",
      "arn:aws:s3:::${local.ccoe_naming_standards.site}-s3-${local.environment}-${local.company}-${local.brand}-app-assets/*"
    ]
  }

    statement {
    sid = "s3ListAccess"

    actions = local.s3_list_bucket

    resources = [
      "arn:aws:s3:::${local.ccoe_naming_standards.site}-s3-${local.environment}-${local.company}-${local.brand}-app-assets"
    ]
  }

 }










