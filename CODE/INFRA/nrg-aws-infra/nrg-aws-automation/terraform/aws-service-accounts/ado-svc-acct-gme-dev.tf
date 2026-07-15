####################
# NOTE:
#       The ADO service account has a dependency on the GME Dev Project Terraform project. The AWS resources must be
#       created before we can reference those AWS resources via Terraform state and build AWS IAM policies.
####################

####################
# Get Terraform State from gme- Dev Workspace
####################
data "terraform_remote_state" "gme_workspace_dev" {
  backend = "remote"
  config = {
    organization = "nrg-digital"
    workspaces = {
      name = "gme-dev"
    }
  }
}

####################
# Get Terraform State from infrastructure-gme-dev Workspace
####################
data "terraform_remote_state" "gme_dev_infrastructure_workspace" {
  backend = "remote"
  config = {
    organization = "nrg-digital"
    workspaces = {
      name = "infrastructure-gme-dev"
    }
  }
}

####################
# Project specific IAM Policies
####################
data "aws_iam_policy_document" "gme_dev_custom_policy" {
  version = "2012-10-17"

  statement {
    sid     = "ApiGW1"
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
    sid     = "Waf1"
    effect  = "Allow"
    actions = local.waf_webacl_list_actions
    resources = [
      "arn:aws:wafv2:${local.aws_region}:${local.aws_account_id.gme_dev}:regional/webacl/*"
    ]
  }
  
  statement {
    sid     = "Waf2"
    effect  = "Allow"
    actions = local.waf_webacl_manage_actions
    resources = [
      data.terraform_remote_state.gme_workspace_dev.outputs.oe_api_gw_waf_acl_arn,
      data.terraform_remote_state.gme_workspace_dev.outputs.oam_api_gw_waf_acl_arn,
      data.terraform_remote_state.gme_workspace_dev.outputs.account_api_gw_waf_acl_arn,
      data.terraform_remote_state.gme_workspace_dev.outputs.ga_api_gw_waf_acl_arn
    ]
  }
  
  statement {
    sid     = "Waf3"
    effect  = "Allow"
    actions = local.apigateway_manage_webacl_actions
    resources = [
      "arn:aws:apigateway:${local.aws_region}::/restapis/${data.terraform_remote_state.gme_workspace_dev.outputs.oe_public_api_gateway_id}/stages/api",
      "arn:aws:apigateway:${local.aws_region}::/restapis/${data.terraform_remote_state.gme_workspace_dev.outputs.oam_public_api_gateway_id}/stages/api",
      "arn:aws:apigateway:${local.aws_region}::/restapis/${data.terraform_remote_state.gme_workspace_dev.outputs.account_public_api_gateway_id}/stages/api",
      "arn:aws:apigateway:${local.aws_region}::/restapis/${data.terraform_remote_state.gme_workspace_dev.outputs.ga_public_api_gateway_id}/stages/api"
    ]
  }

  statement {
    sid     = "CloudFront1"
    effect  = "Allow"
    actions = local.cloudfront_rw_actions
    resources = [
      "arn:aws:cloudfront::${local.aws_account_id.gme_dev}:distribution/*"
    ]
  }

  statement {
    sid     = "CombinedGeneric"
    effect  = "Allow"
    actions = local.combined_generic_access
    resources = [
      "*"
    ]
  }

  statement {
    effect  = "Allow"
    actions = ["lambda:ListLayerVersions"]
    resources = [
      "*"
    ]
  }
}
####################
# Create Project specific IAM Policy for s3 buckets (SAM, www and admin buckets)
####################
data "aws_iam_policy_document" "gme_dev_s3_deploy_policy" {
  source_json = data.aws_iam_policy_document.s3_deploy_base_policy.json
  version     = "2012-10-17"

  statement {
    sid     = "S3Read"
    effect  = "Allow"
    actions = local.s3_read_object_actions
    resources = [
      "arn:aws:s3:::${data.terraform_remote_state.gme_workspace_dev.outputs.s3_sam_bucket_id}*",
      "arn:aws:s3:::${data.terraform_remote_state.gme_workspace_dev.outputs.s3_shop_static_assets_id}*",
      "arn:aws:s3:::${data.terraform_remote_state.gme_workspace_dev.outputs.s3_signup_static_assets_id}*",
      "arn:aws:s3:::${data.terraform_remote_state.gme_workspace_dev.outputs.s3_signup_east_static_assets_id}*",
      "arn:aws:s3:::${data.terraform_remote_state.gme_workspace_dev.outputs.s3_oam_static_assets_id}*",
      "arn:aws:s3:::${data.terraform_remote_state.gme_workspace_dev.outputs.s3_account_static_assets_id}*",
      "arn:aws:s3:::${data.terraform_remote_state.gme_workspace_dev.outputs.s3_signup_ga_static_assets_id}*",
      "arn:aws:s3:::${data.terraform_remote_state.gme_workspace_dev.outputs.s3_ops_bucket_id}*"
    ]
  }

  statement {
    sid     = "S3Write"
    effect  = "Allow"
    actions = local.s3_write_object_actions
    resources = [
      "arn:aws:s3:::${data.terraform_remote_state.gme_workspace_dev.outputs.s3_sam_bucket_id}*",
      "arn:aws:s3:::${data.terraform_remote_state.gme_workspace_dev.outputs.s3_shop_static_assets_id}*",
      "arn:aws:s3:::${data.terraform_remote_state.gme_workspace_dev.outputs.s3_signup_static_assets_id}*",
      "arn:aws:s3:::${data.terraform_remote_state.gme_workspace_dev.outputs.s3_signup_east_static_assets_id}*",
      "arn:aws:s3:::${data.terraform_remote_state.gme_workspace_dev.outputs.s3_oam_static_assets_id}*",
      "arn:aws:s3:::${data.terraform_remote_state.gme_workspace_dev.outputs.s3_account_static_assets_id}*",
      "arn:aws:s3:::${data.terraform_remote_state.gme_workspace_dev.outputs.s3_signup_ga_static_assets_id}*",
      "arn:aws:s3:::${data.terraform_remote_state.gme_workspace_dev.outputs.s3_ops_bucket_id}*"
    ]
  }

  statement {
    sid     = "S3List"
    effect  = "Allow"
    actions = ["s3:ListBucket"]
    resources = [
      "arn:aws:s3:::${data.terraform_remote_state.gme_workspace_dev.outputs.s3_sam_bucket_id}*",
      "arn:aws:s3:::${data.terraform_remote_state.gme_workspace_dev.outputs.s3_shop_static_assets_id}*",
      "arn:aws:s3:::${data.terraform_remote_state.gme_workspace_dev.outputs.s3_signup_static_assets_id}*",
      "arn:aws:s3:::${data.terraform_remote_state.gme_workspace_dev.outputs.s3_signup_east_static_assets_id}*",
      "arn:aws:s3:::${data.terraform_remote_state.gme_workspace_dev.outputs.s3_oam_static_assets_id}*",
      "arn:aws:s3:::${data.terraform_remote_state.gme_workspace_dev.outputs.s3_account_static_assets_id}*",
      "arn:aws:s3:::${data.terraform_remote_state.gme_workspace_dev.outputs.s3_signup_ga_static_assets_id}*",
      "arn:aws:s3:::${data.terraform_remote_state.gme_workspace_dev.outputs.s3_ops_bucket_id}*"
    ]
  }
}

####################
# Setup ADO Service Account for Dev Environment
####################
resource "aws_iam_user" "azure_devops_user_gme_dev" {
  name = "svc-azure-devops-cloud-gme-dev"
}

module "terraform_cloud_gme_dev_role" {
  source = "./modules/cross-account-role"
  providers = {
    aws = aws.gme_dev
  }

  role_name        = "svc-ado-nrg-gme-deploy-dev"
  role_description = "Cross-account Role for Azure DevOps for GME Dev"

  trusted_arns         = [aws_iam_user.azure_devops_user_gme_dev.arn]
  policy_type          = local.policy_type
  managed_policy_names = local.environment_account_managed_policies
  inline_policies = {
    gme_custom                 = data.aws_iam_policy_document.gme_dev_custom_policy.json
    gme_s3                     = data.aws_iam_policy_document.gme_dev_s3_deploy_policy.json
    gme_apigateway             = data.aws_iam_policy_document.apigateway_manage_base_policy.json
    gme_cloudwatchLogs_filters = data.aws_iam_policy_document.cloudwatch_logs_filters_manage_base_policy.json
    gme_iam_roles_read         = data.aws_iam_policy_document.iam_roles_read_base_policy.json
    gme_iam_read               = data.aws_iam_policy_document.iam_read_base_policy.json
    gme_lambda                 = data.aws_iam_policy_document.lambda_manage_base_policy.json
    gme_lambda_events          = data.aws_iam_policy_document.lambda_eventsource_base_policy.json
    gme_ec2                    = data.aws_iam_policy_document.ec2_read_base_policy.json
    gme_cloudformation         = data.aws_iam_policy_document.cloudformation_manage_base_policy.json
    gme_sns_deploy             = data.aws_iam_policy_document.sns_manage_base_policy.json
    gme_cloudWatch_alarms_deploy = data.aws_iam_policy_document.cloudwatch_alarms_manage_base_policy.json
    gme_dynamodb               = data.aws_iam_policy_document.gme_dev_dynamodb_policy.json
  }
}

resource "aws_iam_user_policy" "ado_gme_dev_assume_role_policy" {
  user = aws_iam_user.azure_devops_user_gme_dev.id
  name = "CrossAccountRoles"

  policy = <<-POLICY
    {
      "Version": "2012-10-17",
      "Statement": {
        "Effect": "Allow",
        "Action": "sts:AssumeRole",
        "Resource": [
          "${module.terraform_cloud_gme_dev_role.role_arn}"
        ]
      }
    }
  POLICY
}

data "aws_iam_policy_document" "gme_dev_dynamodb_policy" {
  version = "2012-10-17"

  statement {
    effect = "Allow"
    actions = concat(local.dynamodb_read_actions, local.dynamodb_write_actions)
    resources = [
          "arn:aws:dynamodb:${local.aws_region}:${local.aws_account_id.gme_dev}:table/GmeGa*"
        ]
     }
  }