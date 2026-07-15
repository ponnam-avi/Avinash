####################
# Create IAM Policy Document for NRG paycc Stage Ops Bucket to allow access from lambda_at_edge_execution_role  
####################

module "lambda_at_edge_execution_role" {
  source = "app.terraform.io/nrg-digital/digital-cross-account-role/aws"

  role_name        = "svc-${local.company}-${local.brand}-lambda-at-edge-execution-role-${local.environment}"
  role_description = "NRG paycc Lambda@Edge Execution Role"

  trusted_arns = [
    "lambda.amazonaws.com",
    "edgelambda.amazonaws.com"
  ]

  policy_type = local.policy_type
}

####################
# Invoke Module to create Paycc Lambda Application Role
####################
module "nrg_pci_paycc_lambda_execution_role" {
  source           = "app.terraform.io/nrg-digital/digital-cross-account-role/aws"
  role_name        = "svc-nrg-pci-paycc-lambda-execution-role-${local.environment}"
  role_description = "NRG PCI PayCC Lambda Execution Role"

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
    NRG_PCI_STAGE_AccountAPIGateway_Access = data.aws_iam_policy_document.paycc_api_gateway_access.json
    NRG_PCI_STAGE_Lambda_Access            = data.aws_iam_policy_document.lambda_execution_access.json
    NRG_PCI_STAGE_SecretManager_Access     = data.aws_iam_policy_document.nrg_paycc_secrets_manager_access.json
    NRG_PCI_STAGE_CloudWatch_Access        = data.aws_iam_policy_document.cloudwatch_logs_access.json
    NRG_PCI_STAGE_S3Logs_Access            = data.aws_iam_policy_document.s3_logs_policy_doc.json
    NRG_PCI_STAGE_SES_Access               = data.aws_iam_policy_document.nrg_pci_paycc_ses_access.json
    NRG_PCI_STAGE_SNS_Access               = data.aws_iam_policy_document.nrg_pci_paycc_sns_access.json
    NRG_PCI_STAGE_SQS_Access               = data.aws_iam_policy_document.nrg_pci_paycc_sqs_access.json
  }
}

####################
# Invoke Module to create Payccr Lambda Application Role
####################
module "nrg_pci_payccr_lambda_execution_role" {
  source           = "app.terraform.io/nrg-digital/digital-cross-account-role/aws"
  role_name        = "svc-nrg-pci-payccr-lambda-execution-role-${local.environment}"
  role_description = "NRG PCI PayCCR Lambda Execution Role"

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
    NRG_PCI_STAGE_AccountAPIGateway_Access = data.aws_iam_policy_document.payccr_api_gateway_access.json
    NRG_PCI_STAGE_Lambda_Access            = data.aws_iam_policy_document.lambda_execution_access.json
    NRG_PCI_STAGE_SecretManager_Access     = data.aws_iam_policy_document.nrg_payccr_secrets_manager_access.json
    NRG_PCI_STAGE_CloudWatch_Access        = data.aws_iam_policy_document.cloudwatch_logs_access.json
    NRG_PCI_STAGE_S3Logs_Access            = data.aws_iam_policy_document.s3_logs_policy_doc.json
    NRG_PCI_STAGE_SES_Access               = data.aws_iam_policy_document.nrg_pci_paycc_ses_access.json
    NRG_PCI_STAGE_SNS_Access               = data.aws_iam_policy_document.nrg_pci_paycc_sns_access.json
    NRG_PCI_STAGE_SQS_Access               = data.aws_iam_policy_document.nrg_pci_paycc_sqs_access.json
  }
}

####################
# Invoke Module to create Private Lambda Application Role
####################
module "nrg_pci_private_lambda_execution_role" {
  source           = "app.terraform.io/nrg-digital/digital-cross-account-role/aws"
  role_name        = "svc-nrg-pci-private-lambda-execution-role-${local.environment}"
  role_description = "NRG PCI Private Lambda Execution Role"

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
    NRG_PCI_STAGE_AccountAPIGateway_Access = data.aws_iam_policy_document.paycc_api_gateway_access.json
    NRG_PCI_STAGE_Lambda_Access            = data.aws_iam_policy_document.lambda_execution_access.json
    NRG_PCI_STAGE_SecretManager_Access     = data.aws_iam_policy_document.nrg_paycc_secrets_manager_access.json
    NRG_PCI_STAGE_CloudWatch_Access        = data.aws_iam_policy_document.cloudwatch_logs_access.json
    NRG_PCI_STAGE_S3Logs_Access            = data.aws_iam_policy_document.s3_logs_policy_doc.json
    NRG_PCI_STAGE_SES_Access               = data.aws_iam_policy_document.nrg_pci_paycc_ses_access.json
    NRG_PCI_STAGE_SNS_Access               = data.aws_iam_policy_document.nrg_pci_paycc_sns_access.json
    NRG_PCI_STAGE_SQS_Access               = data.aws_iam_policy_document.nrg_pci_paycc_sqs_access.json
  }
}

####################
# Invoke Module to create NRG Dynatrace ActiveGate ec2 IAM Role
####################
module "dynatrace_activegate_ec2_iam_role" {
  source = "app.terraform.io/nrg-digital/digital-cross-account-role/aws"
  providers = {
    aws = aws
  }

  role_name        = "svc-nrg-pci-dynatrace-ec2-iam-role-${local.environment}"
  role_description = "NRG Dyantrace ec2 IAM Role"

  trusted_arns = [
    "ec2.amazonaws.com"
  ]
  policy_type          = local.policy_type
  managed_policy_names = ["CloudWatchAgentServerPolicy"]
  inline_policies = {
    NRG_PCI_ASG_Access              = data.aws_iam_policy_document.dynatrace_autoscalegroup_manage_access.json
    NRG_PCI_ec2_Cloudwatch_Access   = data.aws_iam_policy_document.dynatrace_ec2_cloudwatch_access.json
    NRG_PCI_ec2_Route53_Access      = data.aws_iam_policy_document.dynatrace_ec2_route53_access.json
    NRG_PCI_ec2_Access              = data.aws_iam_policy_document.dynatrace_ec2_manage_tags_access.json
    NRG_PCI_MonitoredAccount_Access = data.aws_iam_policy_document.dynatrace_assume_policy.json
  }
}

####################
# Invoke Module to create NRG Dynatrace Monitoring Role
####################
module "terraform_cloud_dt_svc_monitoring_role" {
  source = "app.terraform.io/nrg-digital/digital-cross-account-role/aws"
  providers = {
    aws = aws
  }

  role_name        = "svc-dt-monitor-acct-pci-${local.environment}"
  role_description = "Cross-account Role for Monitoring Access on ${local.common_name_prefix} account"
  //max_session_duration = 43200

  trusted_arns         = ["${module.dynatrace_activegate_ec2_iam_role.role_arn}"]
  policy_type          = "AWS"
  managed_policy_names = []
  inline_policies = {
    NRG_Dynatrace_Monitored_Account_Access = data.aws_iam_policy_document.dynatrace_aws_monitoring_access.json
  }
}