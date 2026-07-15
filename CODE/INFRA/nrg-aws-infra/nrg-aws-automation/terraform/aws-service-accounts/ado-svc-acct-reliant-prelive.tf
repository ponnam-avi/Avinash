####################
# NOTE:
#       The ADO service account has a dependency on the Reliant prelive Project Terraform project. The AWS resources must be
#       created before we can reference those AWS resources via Terraform state and build AWS IAM policies.
####################
####################
# Get Terraform State from reliant prelive Workspace
####################
data "terraform_remote_state" "reliant_workspace_prelive" {
  backend = "remote"
  config = {
    organization = "nrg-digital"
    workspaces = {
      name = "reliant-prelive"
    }
  }
}


####################
# Get Terraform State from infrastructure-reliant-prelive Workspace
####################
data "terraform_remote_state" "reliant_prelive_oam_infrastructure_workspace" {
  backend = "remote"
  config = {
    organization = "nrg-digital"
    workspaces = {
      name = "infrastructure-reliant-prelive"
    }
  }
}


####################
# Project specific IAM Policies
####################
data "aws_iam_policy_document" "reliant_prelive_custom_policy" {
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
    sid     = "Mixed"
    effect  = "Allow"
    actions = concat(local.cloudwatch_events_manage_actions, local.cloudwatch_logs_queries_manage_actions, local.application_autoscaling_full_access, local.combined_generic_access)
    resources = [
      "*"
    ]
  }
  
  statement {
    effect  = "Allow"
    actions = local.dynamodb_rw_actions
    resources = [
      "arn:aws:dynamodb:${local.aws_region}:${local.aws_account_id.reliant_prelive}:table/Cognito*",
      "arn:aws:dynamodb:${local.aws_region}:${local.aws_account_id.reliant_prelive}:table/Oam*"
    ]
  }

  statement {
    effect  = "Allow"
    actions = local.ssm_parameterstore_rm_actions
    resources = [
      "arn:aws:ssm:${local.aws_region}:${local.aws_account_id.reliant_prelive}:parameter/nrg-reliant-prelive/oam/*"
    ]
  }


  statement {
    effect  = "Allow"
    actions = local.waf_webacl_list_actions
    resources = [
      "arn:aws:wafv2:${local.aws_region}:${local.aws_account_id.reliant_prelive}:regional/webacl/*"
    ]
  }
  statement {
    effect  = "Allow"
    actions = local.waf_webacl_manage_actions
    resources = [
      data.terraform_remote_state.reliant_workspace_prelive.outputs.api_gw_waf_acl_arn,
      data.terraform_remote_state.reliant_workspace_prelive.outputs.digital_regional_wafv2_acl_arn,
    ]
  }
  statement {
    effect  = "Allow"
    actions = local.apigateway_manage_webacl_actions
    resources = [
      "arn:aws:apigateway:${local.aws_region}::/restapis/${data.terraform_remote_state.reliant_workspace_prelive.outputs.oam_public_api_gateway_id}/stages/api*"
    ]
  }

  statement {
    effect  = "Allow"
    actions = local.cloudfront_rw_actions
    resources = [
      "arn:aws:cloudfront::${local.aws_account_id.reliant_prelive}:distribution/*"
    ]
  }

  statement {
    effect  = "Allow"
    actions = local.cloudwatch_alarm_access
    resources = [
      "arn:aws:cloudwatch:${local.aws_region}:${local.aws_account_id.reliant_prelive}:alarm:*"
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

data "aws_iam_policy_document" "reliant_prelive_s3_deploy_policy" {
  source_json = data.aws_iam_policy_document.s3_deploy_base_policy.json
  version     = "2012-10-17"

  statement {
    effect  = "Allow"
    actions = local.s3_rw_object_actions
    resources = [
      "arn:aws:s3:::${data.terraform_remote_state.reliant_workspace_prelive.outputs.s3_oam_static_assets_id}*",
      "arn:aws:s3:::${data.terraform_remote_state.reliant_prelive_oam_infrastructure_workspace.outputs.s3_sam_bucket_id}*"
    ]
  }
}

####################
# Setup ADO Service Account for prelive Environment
####################
resource "aws_iam_user" "azure_devops_user_reliant_prelive" {
  name = "svc-azure-devops-cloud-reliant-prelive"
}

//had to pick the name as terraform_cloud_reliant_prelive_oam_role as terraform_cloud_reliant_prelive_role is already used in OE svc account role.
module "terraform_cloud_reliant_prelive_oam_role" {
  source = "app.terraform.io/nrg-digital/cloudops-crossaccount-role/aws"
  providers = {
    aws = aws.reliant_prelive
  }

  role_name        = "svc-ado-nrg-reliant-deploy-prelive"
  role_description = "Cross-account Role for Azure DevOps for Reliant prelive"

  trusted_arns         = [aws_iam_user.azure_devops_user_reliant_prelive.arn]
  policy_type          = local.policy_type
  managed_policy_names = local.environment_account_managed_policies
  inline_policies = {
    reliant_custom                 = data.aws_iam_policy_document.reliant_prelive_custom_policy.json
    reliant_s3                     = data.aws_iam_policy_document.reliant_prelive_s3_deploy_policy.json
    reliant_apigateway             = data.aws_iam_policy_document.apigateway_manage_base_policy.json
    reliant_cloudformation         = data.aws_iam_policy_document.cloudformation_manage_base_policy.json
    reliant_cloudwatchLogs_filters = data.aws_iam_policy_document.cloudwatch_logs_filters_manage_base_policy.json
    reliant_ec2                    = data.aws_iam_policy_document.ec2_read_base_policy.json
    reliant_iam_roles_read         = data.aws_iam_policy_document.iam_roles_read_base_policy.json
    reliant_iam_read               = data.aws_iam_policy_document.iam_read_base_policy.json
    reliant_lambda                 = data.aws_iam_policy_document.lambda_manage_base_policy.json
    reliant_lambda_events          = data.aws_iam_policy_document.lambda_eventsource_base_policy.json
  }
}

resource "aws_iam_user_policy" "ado_reliant_prelive_assume_role_policy" {
  user = aws_iam_user.azure_devops_user_reliant_prelive.id
  name = "CrossAccountRoles"

  policy = <<-POLICY
    {
      "Version": "2012-10-17",
      "Statement": {
        "Effect": "Allow",
        "Action": "sts:AssumeRole",
        "Resource": [
          "${module.terraform_cloud_reliant_prelive_oam_role.role_arn}"
        ]
      }
    }
  POLICY
}