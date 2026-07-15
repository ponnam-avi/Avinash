####################
# NOTE:
#       The ADO service account has a dependency on the DE Canada prelive Project Terraform project. The AWS resources must be
#       created before we can reference those AWS resources via Terraform state and build AWS IAM policies.
####################

####################
# Get Terraform State from de-canada-prelive Workspace
####################
data "terraform_remote_state" "de_canada_workspace_prelive" {
  backend = "remote"
  config = {
    organization = "nrg-digital"
    workspaces = {
      name = "de-canada-prelive"
    }
  }
}

####################
# Get Terraform State from infrastructure-de-canada-prelive Workspace
####################
data "terraform_remote_state" "de_canada_prelive_infrastructure_workspace" {
  backend = "remote"
  config = {
    organization = "nrg-digital"
    workspaces = {
      name = "infrastructure-de-canada-prelive"
    }
  }
}

####################
# Project specific IAM Policies
####################
data "aws_iam_policy_document" "de_canada_prelive_custom_policy" {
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
    actions = local.apigateway_manage_actions
    resources = concat([
      for api_gateway_domain_name in data.terraform_remote_state.de_canada_workspace_prelive.outputs.mobile_api_gateway_domain :
      "arn:aws:apigateway:${local.aws_region}::/domainnames/${api_gateway_domain_name}/basepathmappings"
      ], [
      for api_gateway_domain_name in data.terraform_remote_state.de_canada_workspace_prelive.outputs.mobile_api_gateway_domain :
      "arn:aws:apigateway:${local.aws_region}::/domainnames/${api_gateway_domain_name}/basepathmappings/*"
    ])
  }

  statement {
    effect  = "Allow"
    actions = local.dynamodb_full_access
    resources = [
      "arn:aws:dynamodb:${local.aws_region}:${local.aws_account_id.de_canada_prelive}:table/Enrollment*",
      "arn:aws:dynamodb:${local.aws_region}:${local.aws_account_id.de_canada_prelive}:table/Cognito*"
    ]
  }

  statement {
    effect  = "Allow"
    actions = local.ssm_parameterstore_rm_actions
    resources = [
      "arn:aws:ssm:${local.aws_region}:${local.aws_account_id.de_canada_prelive}:parameter/nrg-de-canada-prelive/oe/*"
    ]
  }

  statement {
    effect  = "Allow"
    actions = local.waf_webacl_list_actions
    resources = [
      "arn:aws:wafv2:${local.aws_region}:${local.aws_account_id.de_canada_prelive}:regional/webacl/*"
    ]
  }
  statement {
    effect  = "Allow"
    actions = local.waf_webacl_manage_actions
    resources = [
      data.terraform_remote_state.de_canada_workspace_prelive.outputs.shop_api_gw_waf_acl_arn,
      data.terraform_remote_state.de_canada_workspace_prelive.outputs.account_api_gw_waf_acl_arn
    ]
  }

    statement {
    effect  = "Allow"
    actions = local.apigateway_manage_webacl_actions
    resources = concat([
      for public_api_gateway_id in data.terraform_remote_state.de_canada_workspace_prelive.outputs.mobile_public_api_gateway_ids :
      "arn:aws:apigateway:${local.aws_region}::/restapis/${public_api_gateway_id}/stages/api"
    ])
  }

  statement {
    effect  = "Allow"
    actions = local.apigateway_manage_webacl_actions
    resources = [
      "arn:aws:apigateway:${local.aws_region}::/restapis/${data.terraform_remote_state.de_canada_workspace_prelive.outputs.shop_public_api_gateway_id}/stages/api",
      "arn:aws:apigateway:${local.aws_region}::/restapis/${data.terraform_remote_state.de_canada_workspace_prelive.outputs.account_public_api_gateway_id}/stages/api"
    ]
  }

  statement {
    effect  = "Allow"
    actions = local.cloudfront_rw_actions
    resources = [
      "arn:aws:cloudfront::${local.aws_account_id.de_canada_prelive}:distribution/*"
    ]
  }

  statement {
    effect  = "Allow"
    actions = local.ecs_manage_access
    resources = [
      "arn:aws:ecs:${local.aws_region}:${local.aws_account_id.de_canada_prelive}:*"
    ]
  }
  statement {
    effect  = "Allow"
    actions = local.ecs_untag_access
    resources = [
      "arn:aws:ecs:${local.aws_region}:${local.aws_account_id.de_canada_prelive}:capacity-provider/*",
      "arn:aws:ecs:${local.aws_region}:${local.aws_account_id.de_canada_prelive}:container-instance/*",
      "arn:aws:ecs:${local.aws_region}:${local.aws_account_id.de_canada_prelive}:service/*",
      "arn:aws:ecs:${local.aws_region}:${local.aws_account_id.de_canada_prelive}:task/*",
      "arn:aws:ecs:${local.aws_region}:${local.aws_account_id.de_canada_prelive}:task-definition/*",
      "arn:aws:ecs:${local.aws_region}:${local.aws_account_id.de_canada_prelive}:task-set/*"
    ]
  }

  statement {
    effect  = "Allow"
    actions = local.combined_generic_access
    resources = [
      "*"
    ]
  }

  statement {
    effect  = "Allow"
    actions = local.cloudwatch_alarm_access
    resources = [
      "arn:aws:cloudwatch:${local.aws_region}:${local.aws_account_id.de_canada_prelive}:alarm:*"
    ]
  }

  statement {
    effect    = "Allow"
    actions   = ["iam:CreateServiceLinkedRole"]
    resources = ["arn:aws:iam::${local.aws_account_id.de_canada_prelive}:role/aws-service-role/ecs.application-autoscaling.amazonaws.com/AWSServiceRoleForApplicationAutoScaling_ECSService"]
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
# Create Project specific IAM Policy for s3 buckets (SAM Artifacts, www and admin buckets)
####################
data "aws_iam_policy_document" "de_canada_prelive_s3_deploy_policy" {
  source_json = data.aws_iam_policy_document.s3_deploy_base_policy.json
  version     = "2012-10-17"

  statement {
    effect  = "Allow"
    actions = local.s3_rw_object_condensed_actions
    resources = [
      "arn:aws:s3:::${data.terraform_remote_state.de_canada_prelive_infrastructure_workspace.outputs.s3_sam_bucket_id}*",
      "arn:aws:s3:::${data.terraform_remote_state.de_canada_workspace_prelive.outputs.s3_shop_dep_static_assets_id}*",
      "arn:aws:s3:::${data.terraform_remote_state.de_canada_workspace_prelive.outputs.s3_shop_ders_static_assets_id}*",
      "arn:aws:s3:::${data.terraform_remote_state.de_canada_workspace_prelive.outputs.s3_account_static_assets_id}*"
    ]
  }
}

####################
# Setup ADO Service Account for prelive Environment
####################
resource "aws_iam_user" "azure_devops_user_de_canada_prelive" {
  name = "svc-azure-devops-cloud-de-canada-prelive"
}

module "terraform_cloud_de_canada_prelive_role" {
  source = "./modules/cross-account-role"
  providers = {
    aws = aws.de_canada_prelive
  }

  role_name        = "svc-ado-nrg-de-canada-deploy-prelive"
  role_description = "Cross-account Role for Azure DevOps for DE Canada prelive"

  trusted_arns         = [aws_iam_user.azure_devops_user_de_canada_prelive.arn]
  policy_type          = local.policy_type
  managed_policy_names = local.environment_account_managed_policies
  inline_policies = {
    de_canada_custom                 = data.aws_iam_policy_document.de_canada_prelive_custom_policy.json
    de_canada_s3                     = data.aws_iam_policy_document.de_canada_prelive_s3_deploy_policy.json
    de_canada_apigateway             = data.aws_iam_policy_document.apigateway_manage_base_policy.json
    de_canada_cloudformation         = data.aws_iam_policy_document.cloudformation_manage_base_policy.json
    de_canada_cloudwatchLogs_filters = data.aws_iam_policy_document.cloudwatch_logs_filters_manage_base_policy.json
    de_canada_ec2                    = data.aws_iam_policy_document.ec2_read_base_policy.json
    de_canada_iam_roles_read         = data.aws_iam_policy_document.iam_roles_read_base_policy.json
    de_canada_iam_read               = data.aws_iam_policy_document.iam_read_base_policy.json
    de_canada_lambda                 = data.aws_iam_policy_document.lambda_manage_base_policy.json
    de_canada_lambda_events          = data.aws_iam_policy_document.lambda_eventsource_base_policy.json
    de_canada_cloudwatch_events      = data.aws_iam_policy_document.cloudwatch_events_manage_base_policy.json
  }
}

resource "aws_iam_user_policy" "ado_de_canada_prelive_assume_role_policy" {
  user = aws_iam_user.azure_devops_user_de_canada_prelive.id
  name = "CrossAccountRoles"

  policy = <<-POLICY
    {
      "Version": "2012-10-17",
      "Statement": {
        "Effect": "Allow",
        "Action": "sts:AssumeRole",
        "Resource": [
          "${module.terraform_cloud_de_canada_prelive_role.role_arn}"
        ]
      }
    }
  POLICY
}