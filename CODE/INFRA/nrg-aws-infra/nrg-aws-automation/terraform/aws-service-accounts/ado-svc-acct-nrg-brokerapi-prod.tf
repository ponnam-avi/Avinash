####################
# NOTE:
#       The ADO service account has a dependency on the NRG BrokerAPI prod Terraform project. The AWS resources must be
#       created before we can reference those AWS resources via Terraform state and build AWS IAM policies.
####################

####################
# Get Terraform State from nrg-brokerapi-prod Workspace
####################
data "terraform_remote_state" "nrg_brokerapi_workspace_prod" {
  backend = "remote"
  config = {
    organization = "nrg-digital"
    workspaces = {
      name = "nrg-api-prod"
    }
  }
}

####################
# Get Terraform State from infrastructure-nrg-dehq-prod Workspace
####################
data "terraform_remote_state" "nrg_infrastructure_workspace_prod" {
  backend = "remote"
  config = {
    organization = "nrg-digital"
    workspaces = {
      name = "infrastructure-nrg-dehq-prod"
    }
  }
}


####################
# Create Project specific IAM Policy for API Gateway
####################
data "aws_iam_policy_document" "nrg_api_prod_brokerapi_api_gateway_deploy_policy" {
  version = "2012-10-17"

  statement {
    sid     = "APIGatewayBasePathMappings"
    effect  = "Allow"
    actions = local.apigateway_manage_actions
    resources = [
      "arn:aws:apigateway:${local.aws_region}::/domainnames/${data.terraform_remote_state.nrg_brokerapi_workspace_prod.outputs.public_api_gateway_custom_domain}/basepathmappings",
      "arn:aws:apigateway:${local.aws_region}::/domainnames/${data.terraform_remote_state.nrg_brokerapi_workspace_prod.outputs.public_api_gateway_custom_domain}/basepathmappings/*",
      "arn:aws:apigateway:${local.aws_region}::/restapis/${data.terraform_remote_state.nrg_brokerapi_workspace_prod.outputs.public_api_gateway_custom_domain}/authorizers"
    ]
  }
}


####################
# Create Project specific IAM Policy for s3 SAM buckets
####################
data "aws_iam_policy_document" "nrg_api_prod_brokerapi_s3_deploy_policy" {
  source_json = data.aws_iam_policy_document.s3_deploy_base_policy.json
  version     = "2012-10-17"

  statement {
    sid     = "S3ReadObject"
    effect  = "Allow"
    actions = local.s3_read_object_actions
    resources = [
      "arn:aws:s3:::${data.terraform_remote_state.nrg_brokerapi_workspace_prod.outputs.sam_bucket}/${data.terraform_remote_state.nrg_brokerapi_workspace_prod.outputs.project_name}/*"
    ]
  }

  statement {
    sid     = "S3WriteObject"
    effect  = "Allow"
    actions = local.s3_write_object_actions
    resources = [
      "arn:aws:s3:::${data.terraform_remote_state.nrg_brokerapi_workspace_prod.outputs.sam_bucket}/${data.terraform_remote_state.nrg_brokerapi_workspace_prod.outputs.project_name}/*"
    ]
  }

  statement {
    sid     = "S3ListBucket"
    effect  = "Allow"
    actions = ["s3:ListBucket"]
    resources = [
      "arn:aws:s3:::${data.terraform_remote_state.nrg_brokerapi_workspace_prod.outputs.sam_bucket}/${data.terraform_remote_state.nrg_brokerapi_workspace_prod.outputs.project_name}/*"
    ]
  }

  statement {
    sid     = "S3PutObject"
    effect  = "Allow"
    actions = local.s3_write_object_actions
    resources = [
      "arn:aws:s3:::${data.terraform_remote_state.nrg_brokerapi_workspace_prod.outputs.sam_bucket}/${data.terraform_remote_state.nrg_brokerapi_workspace_prod.outputs.project_name}/*"
    ]
  }
}

data "aws_iam_policy_document" "nrg_ap_prod_brokerapi_dynamodb_roles_policy" {
  version = "2012-10-17"

  statement {
    sid     = "DynamoDBReadRoles"
    effect  = "Allow"
    actions = local.dynamodb_read_actions
    resources = [
      "arn:aws:dynamodb:${local.aws_region}:${local.aws_account_id.nrg_api_prod}:table/Broker*"
    ]
  }

  statement {
    sid     = "DynamoDBWriteRoles"
    effect  = "Allow"
    actions = local.dynamodb_write_actions
    resources = [
      "arn:aws:dynamodb:${local.aws_region}:${local.aws_account_id.nrg_api_prod}:table/Broker*"
    ]
  }

  statement {
    sid     = "DynamoDBManageRoles"
    effect  = "Allow"
    actions = local.dynamodb_manage_actions
    resources = [
      "arn:aws:dynamodb:${local.aws_region}:${local.aws_account_id.nrg_api_prod}:table/Broker*"
    ]
  }
}

####################
# Create Project specific IAM Policy for Parameter Store
####################
data "aws_iam_policy_document" "nrg_api_prod_brokerapi_ssm_parameter_store_roles_policy" {
  version = "2012-10-17"

  statement {
    sid     = "SSMParameterStoreReadRoles"
    effect  = "Allow"
    actions = local.ssm_parameterstore_read_actions
    resources = [
      "arn:aws:ssm:${local.aws_region}:${local.aws_account_id.nrg_api_prod}:parameter/nrg-nei-prod/${data.terraform_remote_state.nrg_brokerapi_workspace_prod.outputs.project_name}/*"
    ]
  }

  statement {
    sid     = "SSMParameterStoreManageRoles"
    effect  = "Allow"
    actions = local.ssm_parameterstore_manage_actions
    resources = [
      "arn:aws:ssm:${local.aws_region}:${local.aws_account_id.nrg_api_prod}:parameter/nrg-nei-prod/${data.terraform_remote_state.nrg_brokerapi_workspace_prod.outputs.project_name}/*"
    ]
  }
}

####################
# Create Project specific IAM Policy for Setting WAFACL on API Gateway
####################
data "aws_iam_policy_document" "nrg_api_prod_brokerapi_waf_deploy_policy" {
  version = "2012-10-17"

  statement {
    sid     = "ListWebACLs"
    effect  = "Allow"
    actions = local.waf_webacl_list_actions
    resources = [
      "arn:aws:wafv2:${local.aws_region}:${local.aws_account_id.nrg_api_prod}:regional/webacl/*"
    ]
  }

  statement {
    sid     = "ManageWAFWebACL"
    effect  = "Allow"
    actions = local.waf_webacl_manage_actions
    resources = [
      data.terraform_remote_state.nrg_brokerapi_workspace_prod.outputs.waf_acl_arn_api_gw
    ]
  }

  statement {
    sid     = "ManageAPIGatewayWebACL"
    effect  = "Allow"
    actions = local.apigateway_manage_webacl_actions
    resources = [
      "arn:aws:apigateway:${local.aws_region}::/restapis/${data.terraform_remote_state.nrg_brokerapi_workspace_prod.outputs.public_api_gateway_id}/stages/api"
    ]
  }
}

data "aws_iam_policy_document" "nrg_api_prod_brokerapi_cloudfront_roles_policy" {
  version = "2012-10-17"

  statement {
    sid     = "CloudFrontReadRoles"
    effect  = "Allow"
    actions = local.cloudfront_read_actions
    resources = [
      "arn:aws:cloudfront::${local.aws_account_id.nrg_api_prod}:distribution/*"
    ]
  }

  statement {
    sid     = "CloudFrontWriteRoles"
    effect  = "Allow"
    actions = local.cloudfront_write_actions
    resources = [
      "arn:aws:cloudfront::${local.aws_account_id.nrg_api_prod}:distribution/*"
    ]
  }
}

####################
# Setup ADO Service Account for prod Environment
####################
resource "aws_iam_user" "azure_devops_user_nrg_api_prod_brokerapi" {
  name = "svc-azure-devops-cloud-nrg-brokerapi-prod"
}

module "terraform_cloud_nrg_api_prod_brokerapi_role" {
  source = "./modules/cross-account-role"
  providers = {
    aws = aws.nrg_api_prod
  }

  role_name        = "svc-ado-nrg-nrg-brokerapi-deploy-prod"
  role_description = "Cross-account Role for Azure DevOps for NRG prod Environment"

  trusted_arns         = [aws_iam_user.azure_devops_user_nrg_api_prod_brokerapi.arn]
  policy_type          = local.policy_type
  managed_policy_names = local.environment_account_managed_policies
  inline_policies = {
    NRG_API_BrokerAPI_prod_DynamoDB_Deploy               = data.aws_iam_policy_document.nrg_ap_prod_brokerapi_dynamodb_roles_policy.json
    NRG_API_BrokerAPI_prod_APIGateway_Deploy             = data.aws_iam_policy_document.apigateway_manage_base_policy.json
    NRG_API_BrokerAPI_prod_APIGateway_basepath_Deploy    = data.aws_iam_policy_document.nrg_api_prod_brokerapi_api_gateway_deploy_policy.json
    NRG_API_BrokerAPI_prod_S3_Deploy                     = data.aws_iam_policy_document.nrg_api_prod_brokerapi_s3_deploy_policy.json
    NRG_API_BrokerAPI_prod_WAF_Deploy                    = data.aws_iam_policy_document.nrg_api_prod_brokerapi_waf_deploy_policy.json
    NRG_API_BrokerAPI_prod_CloudFront_Deploy             = data.aws_iam_policy_document.nrg_api_prod_brokerapi_cloudfront_roles_policy.json
    NRG_API_BrokerAPI_prod_SSMParameterStore_Deploy      = data.aws_iam_policy_document.nrg_api_prod_brokerapi_ssm_parameter_store_roles_policy.json
    NRG_API_BrokerAPI_prod_CloudFormation_Deploy         = data.aws_iam_policy_document.cloudformation_manage_base_policy.json
    NRG_API_BrokerAPI_prod_CloudWatch_Events_Deploy      = data.aws_iam_policy_document.cloudwatch_events_manage_base_policy.json
    NRG_API_BrokerAPI_prod_ec2_Deploy                    = data.aws_iam_policy_document.ec2_read_base_policy.json
    NRG_API_BrokerAPI_prod_IamRoles_Read_Deploy          = data.aws_iam_policy_document.iam_roles_read_base_policy.json
    NRG_API_BrokerAPI_prod_Lambda_Deploy                 = data.aws_iam_policy_document.lambda_manage_base_policy.json
    NRG_API_BrokerAPI_prod_SNS_Deploy                    = data.aws_iam_policy_document.sns_manage_base_policy.json
    NRG_API_BrokerAPI_prod_SQS_Deploy                    = data.aws_iam_policy_document.sqs_manage_base_policy.json
    NRG_API_BrokerAPI_prod_CloudWatch_Alarms_Deploy      = data.aws_iam_policy_document.cloudwatch_alarms_manage_base_policy.json
    NRG_API_BrokerAPI_prod_CloudWatchQueries_Deploy      = data.aws_iam_policy_document.cloudwatch_queries_manage_base_policy.json
    NRG_API_BrokerAPI_prod_CloudWatchLogs_Filters_Deploy = data.aws_iam_policy_document.cloudwatch_logs_filters_manage_base_policy.json
    NRG_API_BrokerAPI_prod_Lambda_Events_Deploy          = data.aws_iam_policy_document.lambda_eventsource_base_policy.json
  }
}

resource "aws_iam_user_policy" "ado_api_prod_brokerapi_assume_role_policy" {
  user = aws_iam_user.azure_devops_user_nrg_api_prod_brokerapi.id
  name = "CrossAccountRoles"

  policy = <<-POLICY
    {
      "Version": "2012-10-17",
      "Statement": {
        "Effect": "Allow",
        "Action": "sts:AssumeRole",
        "Resource": [
          "${module.terraform_cloud_nrg_api_prod_brokerapi_role.role_arn}"
        ]
      }
    }
  POLICY
}