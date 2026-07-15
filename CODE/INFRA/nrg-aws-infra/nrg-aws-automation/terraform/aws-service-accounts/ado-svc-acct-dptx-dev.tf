####################
# NOTE:
#       The ADO service account has a dependency on the DPTX Dev Project Terraform project. The AWS resources must be
#       created before we can reference those AWS resources via Terraform state and build AWS IAM policies.
####################

####################
# Get Terraform State from dptx- Dev Workspace
####################
data "terraform_remote_state" "dptx_workspace_dev" {
  backend = "remote"
  config = {
    organization = "nrg-digital"
    workspaces = {
      name = "dptx-dev"
    }
  }
}

####################
# Get Terraform State from infrastructure-dptx-dev Workspace
####################
data "terraform_remote_state" "dptx_dev_infrastructure_workspace" {
  backend = "remote"
  config = {
    organization = "nrg-digital"
    workspaces = {
      name = "infrastructure-dptx-dev"
    }
  }
}

####################
# Project specific IAM Policies
####################
data "aws_iam_policy_document" "dptx_dev_custom_policy" {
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
      "arn:aws:dynamodb:${local.aws_region}:${local.aws_account_id.dptx_dev}:table/Enrollment*",
      "arn:aws:dynamodb:${local.aws_region}:${local.aws_account_id.dptx_dev}:table/Cognito*",
      "arn:aws:dynamodb:${local.aws_region}:${local.aws_account_id.dptx_dev}:table/OAM*"
    ]
  }

  statement {
    effect  = "Allow"
    actions = local.ssm_parameterstore_rm_actions
    resources = [
      "arn:aws:ssm:${local.aws_region}:${local.aws_account_id.dptx_dev}:parameter/nrg-dptx-dev/oe/*"
    ]
  }
  statement {
    effect  = "Allow"
    actions = local.sqs_manage_actions
    resources = [
      "arn:aws:sqs:${local.aws_region}:${local.aws_account_id.dptx_dev}:*"
    ]
  }
  statement {
    effect  = "Allow"
    actions = local.waf_webacl_list_actions
    resources = [
      "arn:aws:wafv2:${local.aws_region}:${local.aws_account_id.dptx_dev}:regional/webacl/*"
    ]
  }
  statement {
    effect  = "Allow"
    actions = local.waf_webacl_manage_actions
    resources = [
      data.terraform_remote_state.dptx_workspace_dev.outputs.api_gw_waf_acl_arn,
      data.terraform_remote_state.dptx_workspace_dev.outputs.digital_regional_wafv2_acl_arn,
    ]
  }
  statement {
    effect  = "Allow"
    actions = local.apigateway_manage_webacl_actions
    resources = [
      "arn:aws:apigateway:${local.aws_region}::/restapis/${data.terraform_remote_state.dptx_workspace_dev.outputs.oe_public_api_gateway_id}/stages/api*",
      "arn:aws:apigateway:${local.aws_region}::/restapis/${data.terraform_remote_state.dptx_workspace_dev.outputs.oam_public_api_gateway_id}/stages/api*"
    ]
  }

  statement {
    effect  = "Allow"
    actions = local.cloudfront_rw_actions
    resources = [
      "arn:aws:cloudfront::${local.aws_account_id.dptx_dev}:distribution/*"
    ]
  }

  statement {
    effect  = "Allow"
    actions = local.cloudwatch_alarm_access
    resources = [
      "arn:aws:cloudwatch:${local.aws_region}:${local.aws_account_id.dptx_dev}:alarm:*"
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

data "aws_iam_policy_document" "dptx_dev_s3_deploy_policy" {
  source_json = data.aws_iam_policy_document.s3_deploy_base_policy.json
  version     = "2012-10-17"

  statement {
    effect  = "Allow"
    actions = local.s3_rw_object_actions
    resources = [
      "arn:aws:s3:::${data.terraform_remote_state.dptx_workspace_dev.outputs.s3_oam_static_assets_id}*",
      "arn:aws:s3:::${data.terraform_remote_state.dptx_workspace_dev.outputs.s3_shop_static_assets_id}*",
      "arn:aws:s3:::${data.terraform_remote_state.dptx_workspace_dev.outputs.s3_signup_tx_static_assets_id}*",      
      "arn:aws:s3:::${data.terraform_remote_state.dptx_workspace_dev.outputs.s3_sam_bucket_id}*"
    ]
  }
}

####################
# Setup ADO Service Account for Dev Environment
####################
resource "aws_iam_user" "azure_devops_user_dptx_dev" {
  name = "svc-azure-devops-cloud-dptx-dev"
}

module "terraform_cloud_dptx_dev_role" {
  source = "./modules/cross-account-role"
  providers = {
    aws = aws.dptx_dev
  }

  role_name        = "svc-ado-nrg-dptx-deploy-dev"
  role_description = "Cross-account Role for Azure DevOps for DPTX Dev"

  trusted_arns         = [aws_iam_user.azure_devops_user_dptx_dev.arn]
  policy_type          = local.policy_type
  managed_policy_names = local.environment_account_managed_policies
  inline_policies = {
    dptx_custom                 = data.aws_iam_policy_document.dptx_dev_custom_policy.json
    dptx_s3                     = data.aws_iam_policy_document.dptx_dev_s3_deploy_policy.json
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

resource "aws_iam_user_policy" "ado_dptx_dev_assume_role_policy" {
  user = aws_iam_user.azure_devops_user_dptx_dev.id
  name = "CrossAccountRoles"

  policy = <<-POLICY
    {
      "Version": "2012-10-17",
      "Statement": {
        "Effect": "Allow",
        "Action": "sts:AssumeRole",
        "Resource": [
          "${module.terraform_cloud_dptx_dev_role.role_arn}"
        ]
      }
    }
  POLICY
}