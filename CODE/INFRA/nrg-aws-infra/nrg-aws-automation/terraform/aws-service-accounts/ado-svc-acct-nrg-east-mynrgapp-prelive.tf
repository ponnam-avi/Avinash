####################
# NOTE:
#       The ADO service account has a dependency on the neg east mynrgapp prelive Project Terraform project. The AWS resources must be
#       created before we can reference those AWS resources via Terraform state and build AWS IAM policies.
####################

####################
# Get Terraform State from Digital API prelive Workspace
####################
data "terraform_remote_state" "nrg_east_mynrgapp_workspace_prelive" {
  backend = "remote"
  config = {
    organization = "nrg-digital"
    workspaces = {
      name = "nrg-east-mynrgapp-prelive"
    }
  }
}

####################
# Project specific IAM Policies
####################
data "aws_iam_policy_document" "nrg_east_mynrgapp_prelive_apigateway_deploy_policy" {
  version = "2012-10-17"

  statement {
    sid     = "ApiGW1"
    effect  = "Allow"
    actions = local.apigateway_manage_actions
    resources = concat([
      for api_gateway_domain_name in data.terraform_remote_state.nrg_east_mynrgapp_workspace_prelive.outputs.public_api_gateway_domain_names :
      "arn:aws:apigateway:${local.aws_region}::/domainnames/${api_gateway_domain_name}/basepathmappings"
    ],[
      for api_gateway_domain_name in data.terraform_remote_state.nrg_east_mynrgapp_workspace_prelive.outputs.public_api_gateway_domain_names :
      "arn:aws:apigateway:${local.aws_region}::/domainnames/${api_gateway_domain_name}/basepathmappings/*"
    ])
  }

  statement {
    sid     = "Waf1"
    effect  = "Allow"
    actions = local.waf_webacl_list_actions
    resources = [
      "arn:aws:wafv2:${local.aws_region}:${local.aws_account_id.nrg_east_prelive}:regional/webacl/*"
    ]
  }

    statement {
    sid     = "Waf2"
    effect  = "Allow"
    actions = local.waf_webacl_manage_actions
    resources = [
      data.terraform_remote_state.nrg_east_mynrgapp_workspace_prelive.outputs.api_gw_waf_acl_arn
    ]
  }
    
  statement {
    sid     = "Waf3"
    effect  = "Allow"
    actions = local.apigateway_manage_webacl_actions
    resources = concat([
      for public_api_gateway_id in data.terraform_remote_state.nrg_east_mynrgapp_workspace_prelive.outputs.public_api_gateway_ids :
      "arn:aws:apigateway:${local.aws_region}::/restapis/${public_api_gateway_id}/stages/api"
    ])
  }

  statement {
    sid     = "CombinedGeneric"
    effect  = "Allow"
    actions = local.combined_generic_access
    resources = [
      "*"
    ]
  }
}

####################
# Create Project specific IAM Policy for s3 buckets (SAM, Auth Captures and Plan Documents buckets)
####################
data "aws_iam_policy_document" "nrg_east_mynrgapp_prelive_s3_deploy_policy" {
  source_json = data.aws_iam_policy_document.s3_deploy_base_policy.json
  version     = "2012-10-17"

  statement {
    sid     = "S3Manage"
    effect  = "Allow"
    actions = local.s3_lrw_actions
    resources = [
      "arn:aws:s3:::${data.terraform_remote_state.nrg_east_mynrgapp_workspace_prelive.outputs.s3_sam_artifacts_id}/${data.terraform_remote_state.nrg_east_mynrgapp_workspace_prelive.outputs.nrg_east_mynrgapp_sam_artifact_folder}*",
    ]
  }
}

####################
# Create autoscaling specific IAM Policy for Lambda
####################
data "aws_iam_policy_document" "nrg_east_mynrgapp_prelive_lambda_autoscale_policy" {
  version = "2012-10-17"

  statement {
    sid     = "AutoScalelambdafunctions"
    effect  = "Allow"
    actions = local.application_autoscaling_full_access
    resources = [
      "*"
    ]
  }

  statement {
    sid       = "AutoScaleServiceLinkedRole"
    effect    = "Allow"
    actions   = ["iam:CreateServiceLinkedRole"]
    resources = ["arn:aws:iam::${local.aws_account_id.nrg_east_prelive}:role/aws-service-role/lambda.application-autoscaling.amazonaws.com/AWSServiceRoleForApplicationAutoScaling_LambdaConcurrency"]
  }
}

####################
# Setup ADO Service Account for prelive Environment
####################
resource "aws_iam_user" "azure_devops_user_nrg_east_mynrgapp_prelive" {
  name = "svc-azure-devops-cloud-nrg-east-mynrgapp-prelive"
}

module "terraform_cloud_nrg_east_mynrgapp_prelive_role" {
  source = "./modules/cross-account-role"
  providers = {
    aws = aws.nrg_east_prelive
  }

  role_name        = "svc-ado-nrg-east-mynrgapp-prelive"
  role_description = "Cross-account Role for Azure DevOps for NRG east mynrgapp prelive"

  trusted_arns         = [aws_iam_user.azure_devops_user_nrg_east_mynrgapp_prelive.arn]
  policy_type          = local.policy_type
  managed_policy_names = local.environment_account_managed_policies
  inline_policies = {
    nrg_east_mynrgapp_custom                        = data.aws_iam_policy_document.nrg_east_mynrgapp_prelive_apigateway_deploy_policy.json
    nrg_east_mynrgapp_s3                            = data.aws_iam_policy_document.nrg_east_mynrgapp_prelive_s3_deploy_policy.json
    nrg_east_mynrgapp_apigateway                    = data.aws_iam_policy_document.apigateway_manage_base_policy.json
    nrg_east_mynrgapp_cloudWatch_alarms_deploy      = data.aws_iam_policy_document.cloudwatch_alarms_manage_base_policy.json
    nrg_east_mynrgapp_prelive_cloudwatch_events_deploy  = data.aws_iam_policy_document.cloudwatch_events_manage_base_policy.json
    nrg_east_mynrgapp_prelive_cloudwatchqueries_deploy  = data.aws_iam_policy_document.cloudwatch_queries_manage_base_policy.json
    nrg_east_mynrgapp_cloudwatchlogs_filters        = data.aws_iam_policy_document.cloudwatch_logs_filters_manage_base_policy.json
    nrg_east_mynrgapp_iam_roles_read                = data.aws_iam_policy_document.iam_roles_read_base_policy.json
    nrg_east_mynrgapp_iam_read                      = data.aws_iam_policy_document.iam_read_base_policy.json
    nrg_east_mynrgapp_lambda                        = data.aws_iam_policy_document.lambda_manage_base_policy.json
    nrg_east_mynrgapp_lambda_events                 = data.aws_iam_policy_document.lambda_eventsource_base_policy.json
    nrg_east_mynrgapp_cloudformation                = data.aws_iam_policy_document.cloudformation_manage_base_policy.json
    nrg_east_mynrgapp_sns_deploy                    = data.aws_iam_policy_document.sns_manage_base_policy.json
    nrg_east_mynrgapp_sqs_deploy                    = data.aws_iam_policy_document.sqs_manage_base_policy.json
    nrg_east_mynrgapp_lambda_autoscale_deploy       = data.aws_iam_policy_document.nrg_east_mynrgapp_prelive_lambda_autoscale_policy.json
    nrg_east_mynrgapp_ec2                           = data.aws_iam_policy_document.ec2_read_base_policy.json
    nrg_east_mynrgapp_dynamodb_roles_policy         = data.aws_iam_policy_document.nrg_east_mynrgapp_prelive_dynamodb_roles_policy.json
  }
}

data "aws_iam_policy_document" "nrg_east_mynrgapp_prelive_dynamodb_roles_policy" {
  version = "2012-10-17"
  statement {
    sid     = "DynamoDBReadRoles"
    effect  = "Allow"
    actions = local.dynamodb_read_actions
    resources = [
      "arn:aws:dynamodb:${local.aws_region}:${local.aws_account_id.nrg_east_prelive}:table/mynrgapp*"
    ]
  }
  statement {
    sid     = "DynamoDBWriteRoles"
    effect  = "Allow"
    actions = local.dynamodb_write_actions
    resources = [
      "arn:aws:dynamodb:${local.aws_region}:${local.aws_account_id.nrg_east_prelive}:table/mynrgapp*"
    ]
  }
  statement {
    sid     = "DynamoDBManageRoles"
    effect  = "Allow"
    actions = local.dynamodb_manage_actions
    resources = [
      "arn:aws:dynamodb:${local.aws_region}:${local.aws_account_id.nrg_east_prelive}:table/mynrgapp*"
    ]
  }
}

resource "aws_iam_user_policy" "ado_nrg_east_mynrgapp_prelive_assume_role_policy" {
  user = aws_iam_user.azure_devops_user_nrg_east_mynrgapp_prelive.id
  name = "CrossAccountRoles"

  policy = <<-POLICY
    {
      "Version": "2012-10-17",
      "Statement": {
        "Effect": "Allow",
        "Action": "sts:AssumeRole",
        "Resource": [
          "${module.terraform_cloud_nrg_east_mynrgapp_prelive_role.role_arn}"
        ]
      }
    }
  POLICY
}