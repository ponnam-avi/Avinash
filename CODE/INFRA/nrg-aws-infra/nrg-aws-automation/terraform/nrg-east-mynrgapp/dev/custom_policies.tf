####################
# Create IAM policy document for nrg-east-mynrgapp Runtime Access
####################

data "aws_iam_policy_document" "nrg_east_mynrgapp_api_gateway_access" {
  version = "2012-10-17"

  statement {
    sid     = "APIGatewayRoles"
    effect  = "Allow"
    actions = local.api_gateway_actions
    resources = concat([
      "arn:aws:apigateway:${local.aws_region}::/apikeys/*",
      "arn:aws:apigateway:${local.aws_region}::/apikeys",
      "arn:aws:apigateway:${local.aws_region}::/restapis/q2wvvmla07/*",
      "arn:aws:apigateway:${local.aws_region}::/restapis/q2wvvmla07"

      ], [
      for api_gateway_id in values(module.digital_public_api_gateways)[*]["id"] :
      "arn:aws:apigateway:${local.aws_region}::/restapis/${api_gateway_id}"
      ], [
      for api_gateway_id in values(module.digital_public_api_gateways)[*]["id"] :
      "arn:aws:apigateway:${local.aws_region}::/restapis/${api_gateway_id}/*"
    ])
  }
}

####################
# Create IAM Policy Document for Parameter Store Access
####################
data "aws_iam_policy_document" "nrg_east_mynrgapp_parameter_store_access" {
  version = "2012-10-17"

  statement {
    sid     = "SSMRead"
    effect  = "Allow"
    actions = local.ssm_read_actions
    resources = [
      //"arn:aws:ssm:${local.aws_region}:${local.aws_account_id.nrg_east}:parameter/app/oe/*"
      "*"
    ]
  }
}

####################
# Create IAM Policy Document for Secrets Manager Access
####################
data "aws_iam_policy_document" "nrg_east_mynrgapp_secrets_manager_access" {
  version = "2012-10-17"

  statement {
    sid     = "SecretManagerGet"
    effect  = "Allow"
    actions = local.secrets_manager_retrieve_project_secret_actions
    resources = [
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

####################
# Create IAM Policy Document for Lambda Execution Access
####################
data "aws_iam_policy_document" "nrg_east_mynrgapp_lambda_execution_access" {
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
# Create IAM Policy Document for Assume Role for mynrgapp cross accout SQS Access 
####################
resource "aws_iam_role_policy" "ner_cross_account_assume_role_policy" {
  name = "ner_cross_account_assuume_role_policy"
  role = module.nrg_east_mynrgapp_lambda_execution_role.id
 
  policy = jsonencode({
    Version = "2012-10-17"
    Statement = [
      {
        Action = [
          "sts:AssumeRole",
        ]
        Effect   = "Allow"
        Resource = local.ner_cross_account_role
      },
    ]
  })
}

####################
# Create IAM Policy Document for SQS Access for Lambda dead letter queue
####################
data "aws_iam_policy_document" "nrg_east_mynrgapp_sqs_access" {
  version = "2012-10-17"

  statement {
    sid     = "sqsMessageRoles"
    effect  = "Allow"
    actions = local.sqs_message_actions
    resources = [
      "arn:aws:sqs:${local.aws_region}:${local.aws_account_id.nrg_east}:*"
    ]
  }
}

####################
# Create IAM Policy Document for SNS Access
####################
data "aws_iam_policy_document" "nrg_east_mynrgapp_sns_access" {
  version = "2012-10-17"

  statement {
    sid     = "snsTopicRoles"
    effect  = "Allow"
    actions = local.sns_topic_actions
    resources = [
      "arn:aws:sns:${local.aws_region}:${local.aws_account_id.nrg_east}:*"
    ]
  }
}

####################
# Create IAM Policy Document for SES Access
####################
data "aws_iam_policy_document" "nrg_east_mynrgapp_ses_access" {
  version = "2012-10-17"

  statement {
    sid     = "sesSendMailRoles"
    effect  = "Allow"
    actions = local.ses_mail_actions
    resources = [
      "arn:aws:ses:${local.aws_region}:${local.aws_account_id.nrg_east}:identity/*"
    ]
  }
}

####################
# Create IAM Policy Document for IAM Pass Role
####################
data "aws_iam_policy_document" "nrg_east_mynrgapp_iam_access" {
  version = "2012-10-17"

  statement {
    sid     = "PassRoleAccess"
    effect  = "Allow"
    actions = local.iam_pass_role_actions
    resources = [
      module.nrg_east_mynrgapp_lambda_deploy_role.role_arn,
      module.nrg_east_mynrgapp_lambda_execution_role.role_arn
    ]
  }
}

####################
# Create IAM Policy Document for additional needed IAM permissions for MYNRGAPP Lambda functions
####################
data "aws_iam_policy_document" "nrg_east_lambda_execution_role_additional_access" {
  version = "2012-10-17"

  statement {
    sid     = "DynamoDBReadOnly"
    effect  = "Allow"
    actions = local.dynamodb_read_actions
    resources = [      
      "arn:aws:dynamodb:${local.aws_region}:${local.aws_account_id.nrg_east}:table/mynrgapp*",
      "arn:aws:dynamodb:${local.aws_region}:${local.aws_account_id.nrg_east}:table/EastCommon*"
    ]
  }

  statement {
    sid     = "DynamoDBWriteAccess"
    effect  = "Allow"
    actions = local.dynamodb_write_actions
    resources = [      
      "arn:aws:dynamodb:${local.aws_region}:${local.aws_account_id.nrg_east}:table/mynrgapp*",
      "arn:aws:dynamodb:${local.aws_region}:${local.aws_account_id.nrg_east}:table/EastCommon*"
    ]
  }

  statement {
    sid     = "DynamoDBManagePolicy"
    effect  = "Allow"
    actions = local.dynamodb_manage_actions
    resources = [      
      "arn:aws:dynamodb:${local.aws_region}:${local.aws_account_id.nrg_east}:table/mynrgapp*",
      "arn:aws:dynamodb:${local.aws_region}:${local.aws_account_id.nrg_east}:table/EastCommon*"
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
    resources = [  
      for cognito_user_pool_id in values(module.ner_cognito_user_pools)[*]["id"] :
      "arn:aws:cognito-idp:${local.aws_region}:${local.aws_account_id.nrg_east}:userpool/${cognito_user_pool_id}"      
    ]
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
    resources = [
      for cognito_user_pool_id in values(module.ner_cognito_user_pools)[*]["id"] :
      "arn:aws:cognito-idp:${local.aws_region}:${local.aws_account_id.nrg_east}:userpool/${cognito_user_pool_id}"      
    ]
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

data "aws_iam_policy_document" "s3_app_assets_cross_account_access_policy" {
 statement {
    sid     = "AppS3AccessForCrossAccountRole"
    actions = concat(
      local.s3_read_actions,
      local.s3_put_actions,
      local.s3_list_bucket
          )
    effect  = "Allow"
    resources = [
      "${module.app_assets_s3.arn}/*",
      "${module.app_assets_s3.arn}"
    ]
    principals {
      type        = "AWS"
      identifiers = [local.ner_cross_account_ec2_role]
    }
    
  }
  
}

####################
# Create IAM policy document for nrg-east-mynrgapp userpool migration Access
####################

data "aws_iam_policy_document" "nrg_east_mynrgapp_userpool_migration_access" {
  version = "2012-10-17"

  statement {
    sid     = "UserpoolMigration"
    effect  = "Allow"
    actions = local.cognito_import_job_actions
    resources = [module.nrg_east_mynrgapp_userpool_migration_role.role_arn]
  }
}

####################
# Create policy documents for cloudwatch logs
####################
data "aws_iam_policy_document" "nrg_east_mynrgapp_cloudwatch_log_access" {
  version = "2012-10-17"

  statement {
    sid     = "CloudWatchLogManage"
    effect  = "Allow"
    actions = local.cloudwatch_log_write_actions
    resources = [
      "*"
    ]
  }
}