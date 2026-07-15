####################
# NOTE:
#       The ADO service account has a dependency on the DE Prod Project Terraform project. The AWS resources must be
#       created before we can reference those AWS resources via Terraform state and build AWS IAM policies.
####################

####################
# Get Terraform State from de- Prod Workspace
####################
data "terraform_remote_state" "de_workspace_prod" {
  backend = "remote"
  config = {
    organization = "nrg-digital"
    workspaces = {
      name = "de-prod"
    }
  }
}

####################
# Get Terraform State from infrastructure-de-Prod Workspace
####################
data "terraform_remote_state" "de_prod_infrastructure_workspace" {
  backend = "remote"
  config = {
    organization = "nrg-digital"
    workspaces = {
      name = "infrastructure-de-prod"
    }
  }
}

####################
# Project specific IAM Policies
####################
data "aws_iam_policy_document" "de_prod_custom_policy" {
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
      "arn:aws:dynamodb:${local.aws_region}:${local.aws_account_id.de_prod}:table/Enrollment*",
      "arn:aws:dynamodb:${local.aws_region}:${local.aws_account_id.de_prod}:table/Cognito*",
      "arn:aws:dynamodb:${local.aws_region}:${local.aws_account_id.de_prod}:table/OAM*"
    ]
  }

  statement {
    effect  = "Allow"
    actions = local.ssm_parameterstore_rm_actions
    resources = [
      "arn:aws:ssm:${local.aws_region}:${local.aws_account_id.de_prod}:parameter/nrg-de-prod/oe/*"
    ]
  }


  statement {
    effect  = "Allow"
    actions = local.waf_webacl_list_actions
    resources = [
      "arn:aws:wafv2:${local.aws_region}:${local.aws_account_id.de_prod}:regional/webacl/*"
    ]
  }
  statement {
    effect  = "Allow"
    actions = local.waf_webacl_manage_actions
    resources = [
      data.terraform_remote_state.de_workspace_prod.outputs.api_gw_waf_acl_arn,
    ]
  }
  statement {
    effect  = "Allow"
    actions = local.apigateway_manage_webacl_actions
    resources = [
      "arn:aws:apigateway:${local.aws_region}::/restapis/${data.terraform_remote_state.de_workspace_prod.outputs.oe_public_api_gateway_id}/stages/api*",
      "arn:aws:apigateway:${local.aws_region}::/restapis/${data.terraform_remote_state.de_workspace_prod.outputs.oam_public_api_gateway_id}/stages/api*"
    ]
  }

  statement {
    effect  = "Allow"
    actions = local.cloudfront_rw_actions
    resources = [
      "arn:aws:cloudfront::${local.aws_account_id.de_prod}:distribution/*"
    ]
  }

  statement {
    effect  = "Allow"
    actions = local.cloudwatch_alarm_access
    resources = [
      "arn:aws:cloudwatch:${local.aws_region}:${local.aws_account_id.de_prod}:alarm:*"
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
data "aws_iam_policy_document" "de_prod_s3_deploy_policy" {
  source_json = data.aws_iam_policy_document.s3_deploy_base_policy.json
  version     = "2012-10-17"

  statement {
    effect  = "Allow"
    actions = local.s3_rw_object_actions
    resources = [
      "arn:aws:s3:::${data.terraform_remote_state.de_workspace_prod.outputs.s3_account_static_assets_id}*",
      "arn:aws:s3:::${data.terraform_remote_state.de_workspace_prod.outputs.s3_oam_static_assets_id}*",
      "arn:aws:s3:::${data.terraform_remote_state.de_workspace_prod.outputs.s3_shop_static_assets_id }*",
      "arn:aws:s3:::${data.terraform_remote_state.de_workspace_prod.outputs.s3_signup_east_static_assets_id }*",
      "arn:aws:s3:::${data.terraform_remote_state.de_workspace_prod.outputs.s3_signup_tx_static_assets_id  }*",      
      "arn:aws:s3:::${data.terraform_remote_state.de_workspace_prod.outputs.s3_sam_bucket_id}*"
    ]
  }
}



####################
# Setup ADO Service Account for Prod Environment
####################
resource "aws_iam_user" "azure_devops_user_de_prod" {
  name = "svc-azure-devops-cloud-de-prod"
}

module "terraform_cloud_de_prod_role" {
  source = "./modules/cross-account-role"
  providers = {
    aws = aws.de_prod
  }

  role_name        = "svc-ado-nrg-de-deploy-prod"
  role_description = "Cross-account Role for Azure DevOps for DE Prod"

  trusted_arns         = [aws_iam_user.azure_devops_user_de_prod.arn]
  policy_type          = local.policy_type
  managed_policy_names = local.environment_account_managed_policies
  inline_policies = {
    de_custom                 = data.aws_iam_policy_document.de_prod_custom_policy.json
    de_s3                     = data.aws_iam_policy_document.de_prod_s3_deploy_policy.json
    de_apigateway             = data.aws_iam_policy_document.apigateway_manage_base_policy.json
    de_cloudformation         = data.aws_iam_policy_document.cloudformation_manage_base_policy.json
    de_cloudwatchLogs_filters = data.aws_iam_policy_document.cloudwatch_logs_filters_manage_base_policy.json
    de_ec2                    = data.aws_iam_policy_document.ec2_read_base_policy.json
    de_iam_roles_read         = data.aws_iam_policy_document.iam_roles_read_base_policy.json
    de_iam_read               = data.aws_iam_policy_document.iam_read_base_policy.json
    de_lambda                 = data.aws_iam_policy_document.lambda_manage_base_policy.json
    de_lambda_events          = data.aws_iam_policy_document.lambda_eventsource_base_policy.json
    de_sqs                    = data.aws_iam_policy_document.sqs_manage_base_policy.json
    de_cloudwatch_events      = data.aws_iam_policy_document.cloudwatch_events_manage_base_policy.json 
  }
}

resource "aws_iam_user_policy" "ado_de_prod_assume_role_policy" {
  user = aws_iam_user.azure_devops_user_de_prod.id
  name = "CrossAccountRoles"

  policy = <<-POLICY
    {
      "Version": "2012-10-17",
      "Statement": {
        "Effect": "Allow",
        "Action": "sts:AssumeRole",
        "Resource": [
          "${module.terraform_cloud_de_prod_role.role_arn}"
        ]
      }
    }
  POLICY
}