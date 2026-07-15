####################
# NOTE:
#       The ADO service account has a dependency on the DPTX prelive Project Terraform project. The AWS resources must be
#       created before we can reference those AWS resources via Terraform state and build AWS IAM policies.
####################
####################
# Get Terraform State from dptx- prelive Workspace
####################
data "terraform_remote_state" "dptx_workspace_prelive" {
  backend = "remote"
  config = {
    organization = "nrg-digital"
    workspaces = {
      name = "dptx-prelive"
    }
  }
}
####################
# Get Terraform State from infrastructure-dptx-prelive Workspace
####################
data "terraform_remote_state" "dptx_prelive_infrastructure_workspace" {
  backend = "remote"
  config = {
    organization = "nrg-digital"
    workspaces = {
      name = "infrastructure-dptx-prelive"
    }
  }
}
####################
# Project specific IAM Policies
####################
data "aws_iam_policy_document" "dptx_prelive_custom_policy" {
  version = "2012-10-17"
  statement {
    effect  = "Allow"
    actions = local.apigateway_put_access
    resources = [
      "arn:aws:apigateway:${local.aws_region}::/domainnames/*/basepathmappings",
      "arn:aws:apigateway:${local.aws_region}::/domainnames/*/basepathmappings/*",
      "arn:aws:apigateway:${local.aws_region}::/restapis/*/stages/api",
      "arn:aws:apigateway:${local.aws_region}::/restapis/*/resources/*/methods/*",
      "arn:aws:apigateway:${local.aws_region}::/restapis/*/resources/*/methods/*/integration"
    ]
  }
  
  statement {
    effect  = "Allow"
    actions = local.dynamodb_rw_actions
    resources = [
      "arn:aws:dynamodb:${local.aws_region}:${local.aws_account_id.dptx_prelive}:table/Enrollment*",
      "arn:aws:dynamodb:${local.aws_region}:${local.aws_account_id.dptx_prelive}:table/Cognito*",
      "arn:aws:dynamodb:${local.aws_region}:${local.aws_account_id.dptx_prelive}:table/OAM*"
    ]
  }
  statement {
    effect  = "Allow"
    actions = local.ssm_parameterstore_rm_actions
    resources = [
      "arn:aws:ssm:${local.aws_region}:${local.aws_account_id.dptx_prelive}:parameter/nrg-dptx-prelive/oe/*"
    ]
  }
  statement {
    effect  = "Allow"
    actions = local.sqs_manage_actions
    resources = [
      "arn:aws:sqs:${local.aws_region}:${local.aws_account_id.dptx_prelive}:*"
    ]
  }
  statement {
    effect  = "Allow"
    actions = local.waf_webacl_list_actions
    resources = [
      "arn:aws:wafv2:${local.aws_region}:${local.aws_account_id.dptx_prelive}:regional/webacl/*"
    ]
  }
  statement {
    effect  = "Allow"
    actions = local.waf_webacl_manage_actions
    resources = [
      data.terraform_remote_state.dptx_workspace_prelive.outputs.api_gw_waf_acl_arn,
      data.terraform_remote_state.dptx_workspace_prelive.outputs.digital_regional_wafv2_acl_arn,
    ]
  }
  statement {
    effect  = "Allow"
    actions = local.apigateway_manage_webacl_actions
    resources = [
      "arn:aws:apigateway:${local.aws_region}::/restapis/${data.terraform_remote_state.dptx_workspace_prelive.outputs.oe_public_api_gateway_id}/stages/api*",
      "arn:aws:apigateway:${local.aws_region}::/restapis/${data.terraform_remote_state.dptx_workspace_prelive.outputs.oam_public_api_gateway_id}/stages/api*"
    ]
  }
  statement {
    effect  = "Allow"
    actions = local.cloudfront_rw_actions
    resources = [
      "arn:aws:cloudfront::${local.aws_account_id.dptx_prelive}:distribution/*"
    ]
  }
  statement {
    effect  = "Allow"
    actions = local.cloudwatch_alarm_access
    resources = [
      "arn:aws:cloudwatch:${local.aws_region}:${local.aws_account_id.dptx_prelive}:alarm:*"
    ]
  }
  statement {
    effect  = "Allow"
    actions = local.ses_mail_actions
    resources = [
      "*"
    ]
  }
  statement {
    effect  = "Allow"
    actions = local.sns_read_actions
    resources = [
      "*"
    ]
  }
  statement {
    effect  = "Allow"
    actions = ["lambda:GetFunctionEventInvokeConfig", "lambda:ListFunctionEventInvokeConfigs", "lambda:PutFunctionEventInvokeConfig", "lambda:UpdateFunctionEventInvokeConfig"]
    resources = [
      "arn:aws:lambda:*:*:function:*",
      "arn:aws:lambda:*:*:layer:*"
    ]
  }
}
####################
# Create Project specific IAM Policy for s3 buckets (SAM, www and admin buckets)
####################
data "aws_iam_policy_document" "dptx_prelive_s3_deploy_policy" {
  source_json = data.aws_iam_policy_document.s3_deploy_base_policy.json
  version     = "2012-10-17"
  statement {
    effect  = "Allow"
    actions = local.s3_rw_object_actions
    resources = [
      "arn:aws:s3:::${data.terraform_remote_state.dptx_workspace_prelive.outputs.s3_oam_static_assets_id}*",
      "arn:aws:s3:::${data.terraform_remote_state.dptx_workspace_prelive.outputs.s3_shop_static_assets_id}*",
      "arn:aws:s3:::${data.terraform_remote_state.dptx_workspace_prelive.outputs.s3_signup_tx_static_assets_id}*",      
      "arn:aws:s3:::${data.terraform_remote_state.dptx_workspace_prelive.outputs.s3_sam_bucket_id}*"
    ]
  }
}
####################
# Setup ADO Service Account for prelive Environment
####################
resource "aws_iam_user" "azure_devops_user_dptx_prelive" {
  name = "svc-azure-devops-cloud-dptx-prelive"
}
module "terraform_cloud_dptx_prelive_role" {
  source = "./modules/cross-account-role"
  providers = {
    aws = aws.dptx_prelive
  }
  role_name        = "svc-ado-nrg-dptx-deploy-prelive"
  role_description = "Cross-account Role for Azure DevOps for DPTX prelive"
  trusted_arns         = [aws_iam_user.azure_devops_user_dptx_prelive.arn]
  policy_type          = local.policy_type
  managed_policy_names = local.environment_account_managed_policies
  inline_policies = {
    dptx_custom                 = data.aws_iam_policy_document.dptx_prelive_custom_policy.json
    dptx_s3                     = data.aws_iam_policy_document.dptx_prelive_s3_deploy_policy.json
    dptx_apigateway             = data.aws_iam_policy_document.apigateway_manage_base_policy.json
    dptx_cloudformation         = data.aws_iam_policy_document.cloudformation_manage_base_policy.json
    dptx_cloudwatchLogs_filters = data.aws_iam_policy_document.cloudwatch_logs_filters_manage_base_policy.json
    dptx_ec2                    = data.aws_iam_policy_document.ec2_read_base_policy.json
    dptx_iam_roles_read         = data.aws_iam_policy_document.iam_roles_read_base_policy.json
    dptx_iam_read               = data.aws_iam_policy_document.iam_read_base_policy.json
    dptx_lambda                 = data.aws_iam_policy_document.lambda_manage_base_policy.json
    dptx_lambda_events          = data.aws_iam_policy_document.lambda_eventsource_base_policy.json
  }
}
resource "aws_iam_user_policy" "ado_dptx_prelive_assume_role_policy" {
  user = aws_iam_user.azure_devops_user_dptx_prelive.id
  name = "CrossAccountRoles"
  policy = <<-POLICY
    {
      "Version": "2012-10-17",
      "Statement": {
        "Effect": "Allow",
        "Action": "sts:AssumeRole",
        "Resource": [
          "${module.terraform_cloud_dptx_prelive_role.role_arn}"
        ]
      }
    }
  POLICY
}