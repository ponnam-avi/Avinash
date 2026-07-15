####################
# Invoke Module to create AWS Datasync Agent ec2 IAM Role
####################
module "aws_datasync_agent_ec2_iam_role" {
  source = "../modules/cross-account-role"
  providers = {
    aws = aws
  }

  role_name        = "svc-nrg-pci-aws-datasync-agent-ec2-iam-role-${local.environment}"
  role_description = "ec2 IAM Role for AWS Datasync Agent"

  trusted_arns = [
    "ec2.amazonaws.com"
  ]
  policy_type          = local.policy_type
  managed_policy_names = []
  inline_policies = {
    NRG_PCI_AWS_Datasync_Agent_ec2_Cloudwatch_Access   = data.aws_iam_policy_document.nrg_pci_aws_datasync_agent_ec2_cloudwatch_access.json
    NRG_PCI_AWS_Datasync_Agent_ec2_Access              = data.aws_iam_policy_document.nrg_pci_aws_datasync_agent_ec2_manage_tags_access.json
  }
}

####################
# Invoke Module to create AWS Datasync Agent ec2 IAM Role
####################
module "aws_datasync_s3_access_role" {
  source = "../modules/cross-account-role"
  providers = {
    aws = aws
  }

  role_name        = "svc-nrg-pci-aws-datasync-s3-access-iam-role-${local.environment}"
  role_description = "IAM Role for s3 access to AWS Datasync"

  trusted_arns = [
    "datasync.amazonaws.com"
  ]
  policy_type          = local.policy_type
  managed_policy_names = []
  inline_policies = {
    NRG_PCI_AWS_Datasync_s3_Access   = data.aws_iam_policy_document.nrg_pci_aws_datasync_s3_access.json    
  }
}

module "lambda_at_edge_execution_role" {
  source = "../modules/cross-account-role"

  role_name        = "svc-${local.company}-${local.brand}-lambda-at-edge-execution-role-${local.environment}"
  role_description = "${local.app_display_name} Lambda@Edge Execution Role"

  trusted_arns = [
    "lambda.amazonaws.com",
    "edgelambda.amazonaws.com"
  ]

  policy_type = local.policy_type
}


####################
# Invoke Module to create Lambda Application Role
####################
module "nrg_pci_lambda_execution_role" {
  source           = "../modules/cross-account-role"
  role_name        = "svc-nrg-pci-lambda-execution-role-${local.environment}"
  role_description = "NRG PCI Lambda Execution Role"

  trusted_arns = [
    "lambda.amazonaws.com",
    "edgelambda.amazonaws.com",
    "apigateway.amazonaws.com",
    "rds.amazonaws.com",
    "scheduler.amazonaws.com"
  ]

  policy_type          = local.policy_type
  managed_policy_names = local.environment_account_managed_policies
  inline_policies = {
    NRG_PCI_DEV_AccountAPIGateway_Access        = data.aws_iam_policy_document.nrg_pci_api_gateway_access.json
    NRG_PCI_DEV_CognitoUserPool_Access          = data.aws_iam_policy_document.nrg_pci_cognito_userpool_access.json    
    NRG_PCI_DEV_ParameterStore_Access           = data.aws_iam_policy_document.nrg_pci_parameter_store_access.json
    NRG_PCI_DEV_SecretsManager_Access           = data.aws_iam_policy_document.nrg_pci_secrets_manager_access.json 
    NRG_PCI_DEV_Lambda_Access                   = data.aws_iam_policy_document.nrg_pci_lambda_execution_access.json
    NRG_PCI_DEV_SES_Access                      = data.aws_iam_policy_document.nrg_pci_ses_access.json
    NRG_PCI_DEV_SNS_Access                      = data.aws_iam_policy_document.nrg_pci_sns_access.json
    NRG_PCI_DEV_SQS_Access                      = data.aws_iam_policy_document.nrg_pci_sqs_access.json
    NRG_PCI_DEV_SQS_Access                      = data.aws_iam_policy_document.nrg_pci_sqs_access.json
    NRG_PCI_DEV_S3_Access                       = data.aws_iam_policy_document.nrg_pci_call_retrieval_s3_access.json
  }
}

####################
# Invoke Module to create Lambda Deploy Role
####################
module "nrg_pci_lambda_deploy_role" {
  source           = "../modules/cross-account-role"
  role_name        = "svc-nrg-pci-lambda-deploy-role-${local.environment}"
  role_description = "NRG PCI Lambda Deploy Role"

  trusted_arns = [
    "lambda.amazonaws.com",
    "edgelambda.amazonaws.com",
    "apigateway.amazonaws.com"
  ]

  policy_type          = local.policy_type
  managed_policy_names = local.environment_account_managed_policies
  inline_policies = {
    NRG_PCI_DEV_AccountAPIGateway_Access = data.aws_iam_policy_document.nrg_pci_api_gateway_access.json
    NRG_PCI_DEV_IAMPassRole_Access       = data.aws_iam_policy_document.nrg_pci_iam_passrole_access.json
    NRG_PCI_DEV_Lambda_Access            = data.aws_iam_policy_document.nrg_pci_lambda_execution_access.json
    NRG_PCI_DEV_ParameterStore_Access    = data.aws_iam_policy_document.nrg_pci_parameter_store_access.json
  }
}

####################
# Invoke Module to create CloudWatch log role for API Gateway
####################
module "app_api_gw_cloudwatch_role" {
  source           = "../modules/cross-account-role"
  role_name        = "${local.company}-${local.brand}-${local.project}-api-gw-cloudwatch-log-role-${local.environment}"
  role_description = "${local.app_display_name} Account CloudWatch Log Role"
 
  trusted_arns = [
    "apigateway.amazonaws.com"
  ]
  policy_type          = local.policy_type
  managed_policy_names = ["service-role/AmazonAPIGatewayPushToCloudWatchLogs"]
  inline_policies      = {}
}