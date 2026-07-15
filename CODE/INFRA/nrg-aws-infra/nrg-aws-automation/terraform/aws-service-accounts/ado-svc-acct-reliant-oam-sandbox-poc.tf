####################
# NOTE:
#       The ADO service account has a dependency on the Reliant Sandbox POC Terraform project. The AWS resources must be
#       created before we can reference those AWS resources via Terraform state and build AWS IAM policies.
####################

####################
# Get Terraform State from reliant- Sandbox Workspace
####################
data "terraform_remote_state" "reliant_sandbox_oam_workspace_sandbox" {
  backend = "remote"
  config = {
    organization = "nrg-digital"
    workspaces = {
      name = "reliant-sandbox-oam-poc-sandbox"
    }
  }
}

####################
# Get Terraform State from infrastructure-reliant-sandbox Workspace
####################
data "terraform_remote_state" "reliant_sandbox_infrastructure_workspace" {
  backend = "remote"
  config = {
    organization = "nrg-digital"
    workspaces = {
      name = "infrastructure-reliant-sandbox"
    }
  }
}

####################
# Project specific IAM Policies
####################
data "aws_iam_policy_document" "reliant_sandbox_oam_custom_policy" {
  version = "2012-10-17"

   statement {
    effect  = "Allow"
    actions = local.apigateway_manage_actions
    resources = ([
      "arn:aws:apigateway:${local.aws_region}::/domainnames/${data.terraform_remote_state.reliant_sandbox_oam_workspace_sandbox.outputs.public_api_gateway_custom_domain}/basepathmappings",
      "arn:aws:apigateway:${local.aws_region}::/domainnames/${data.terraform_remote_state.reliant_sandbox_oam_workspace_sandbox.outputs.public_api_gateway_custom_domain}/basepathmappings/*",
      "arn:aws:apigateway:${local.aws_region}::/restapis/${data.terraform_remote_state.reliant_sandbox_oam_workspace_sandbox.outputs.public_api_gateway_id}/deployments",
      "arn:aws:apigateway:${local.aws_region}::/restapis/${data.terraform_remote_state.reliant_sandbox_oam_workspace_sandbox.outputs.public_api_gateway_id}/deployments/*",
      "arn:aws:apigateway:${local.aws_region}::/restapis/*/stages",
      "arn:aws:apigateway:${local.aws_region}::/restapis/*/stages/*"
    ])
  }

  
  statement {
    effect  = "Allow"
    actions = local.dynamodb_rw_actions
    resources = [
      "arn:aws:dynamodb:${local.aws_region}:${local.aws_account_id.reliant_sandbox}:table/Enrollment*",
      "arn:aws:dynamodb:${local.aws_region}:${local.aws_account_id.reliant_sandbox}:table/Cognito*"
    ]
  }

  statement {
    effect  = "Allow"
    actions = local.ssm_parameterstore_rm_actions
    resources = [
      "arn:aws:ssm:${local.aws_region}:${local.aws_account_id.reliant_sandbox}:parameter/nrg-reliant-sandbox/oam/*"
    ]
  }


  statement {
    effect  = "Allow"
    actions = local.waf_webacl_list_actions
    resources = [
      "arn:aws:wafv2:${local.aws_region}:${local.aws_account_id.reliant_sandbox}:regional/webacl/*"
    ]
  }
  statement {
    effect  = "Allow"
    actions = local.waf_webacl_manage_actions
    resources = [
      data.terraform_remote_state.reliant_sandbox_oam_workspace_sandbox.outputs.api_gw_waf_acl_arn,
    ]
  }
  
  statement {
    effect  = "Allow"
    actions = local.apigateway_manage_webacl_actions
    resources = ([
      "arn:aws:apigateway:${local.aws_region}::/restapis/${data.terraform_remote_state.reliant_sandbox_oam_workspace_sandbox.outputs.public_api_gateway_id}/stages/api"
    ])
  }

  statement {
    effect  = "Allow"
    actions = local.apigateway_put_access
    resources = ([
      "arn:aws:apigateway:${local.aws_region}::/restapis/${data.terraform_remote_state.reliant_sandbox_oam_workspace_sandbox.outputs.public_api_gateway_id}/stages/api"
    ])
  }

  statement {
    effect  = "Allow"
    actions = local.cloudfront_rw_actions
    resources = [
      "arn:aws:cloudfront::${local.aws_account_id.reliant_sandbox}:distribution/*"
    ]
  }

  statement {
    effect  = "Allow"
    actions = local.cloudwatch_alarm_access
    resources = [
      "arn:aws:cloudwatch:${local.aws_region}:${local.aws_account_id.reliant_sandbox}:alarm:*"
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
data "aws_iam_policy_document" "reliant_sandbox_oam_s3_deploy_policy" {
  source_json = data.aws_iam_policy_document.s3_deploy_base_policy.json
  version     = "2012-10-17"

  statement {
    effect  = "Allow"
    actions = local.s3_rw_object_actions
    resources = [
      "arn:aws:s3:::${data.terraform_remote_state.reliant_sandbox_oam_workspace_sandbox.outputs.s3_test_apps1_static_assets_id}*",
      "arn:aws:s3:::${data.terraform_remote_state.reliant_sandbox_oam_workspace_sandbox.outputs.s3_test_apps2_static_assets_id}*",
      "arn:aws:s3:::${data.terraform_remote_state.reliant_sandbox_oam_workspace_sandbox.outputs.s3_test_apps3_static_assets_id}*",
      "arn:aws:s3:::${data.terraform_remote_state.reliant_sandbox_oam_workspace_sandbox.outputs.s3_test_apps4_static_assets_id}*",
      "arn:aws:s3:::${data.terraform_remote_state.reliant_sandbox_infrastructure_workspace.outputs.s3_sam_bucket_id}*"
    ]
  }
}
####################
# Create IAM Policy for DynamoDB
####################
data "aws_iam_policy_document" "reliant_sandbox_oam_dynamodb_policy" {
  statement {
    sid    = "DynamoDBRead"
    effect = "Allow"
    actions = local.dynamodb_read_actions
    resources = [
      "arn:aws:dynamodb:${local.aws_region}:${local.aws_account_id.reliant_sandbox}:table/POC*"
    ]
  }

  statement {
    sid    = "DynamoDBWrite"
    effect = "Allow"
    actions = local.dynamodb_write_actions
    resources = [
      "arn:aws:dynamodb:${local.aws_region}:${local.aws_account_id.reliant_sandbox}:table/POC*"
    ]
  }

  statement {
    sid    = "DynamoDBManage"
    effect = "Allow"
    actions = local.dynamodb_manage_actions
    resources = [
      "arn:aws:dynamodb:${local.aws_region}:${local.aws_account_id.reliant_sandbox}:table/POC*"
    ]
  }
  
  statement {
    sid    = "DynamoDBDeveloperPolicy"
    effect = "Allow"
    actions = local.dynamodb_developer_actions
    resources = [
      "arn:aws:dynamodb:${local.aws_region}:${local.aws_account_id.reliant_sandbox}:table/POC*"
    ]
  }

  statement {
    sid    = "DynamoDBStreamsPolicy"
    effect = "Allow"
    actions = local.dynamodb_streams_actions
    resources = [
      "arn:aws:dynamodb:${local.aws_region}:${local.aws_account_id.reliant_sandbox}:table/POC*"
    ]
  }
}
####################
# Setup ADO Service Account for sandbox Environment
####################
resource "aws_iam_user" "azure_devops_cloud_reliant_oam_poc" {
  name = "svc-azure-devops-cloud-reliant-oam-poc-sandbox"
}

module "terraform_cloud_reliant_sandbox_role" {
  source = "./modules/cross-account-role"
  providers = {
    aws = aws.reliant_sandbox
  }

  role_name        = "svc-ado-nrg-reliant-oam-poc-deploy-sandbox"
  role_description = "Cross-account Role for Azure DevOps for Reliant Sandbox OAM poc"

  trusted_arns         = [aws_iam_user.azure_devops_cloud_reliant_oam_poc.arn]
  policy_type          = local.policy_type
  managed_policy_names = local.environment_account_managed_policies
  inline_policies = {
    reliant_oam_sandbox_custom                 = data.aws_iam_policy_document.reliant_sandbox_oam_custom_policy.json
    reliant_oam_sandbox_s3                     = data.aws_iam_policy_document.reliant_sandbox_oam_s3_deploy_policy.json
    reliant_oam_sandbox_apigateway             = data.aws_iam_policy_document.apigateway_manage_base_policy.json
    reliant_oam_sandbox_dynamodb               = data.aws_iam_policy_document.reliant_sandbox_oam_dynamodb_policy.json
    reliant_oam_sandbox_cloudformation         = data.aws_iam_policy_document.cloudformation_manage_base_policy.json
    reliant_oam_sandbox_cloudwatchLogs_filters = data.aws_iam_policy_document.cloudwatch_logs_filters_manage_base_policy.json
    reliant_oam_sandbox_ec2                    = data.aws_iam_policy_document.ec2_read_base_policy.json
    reliant_oam_sandbox_iam_roles_read         = data.aws_iam_policy_document.iam_roles_read_base_policy.json
    reliant_oam_sandbox_iam_read               = data.aws_iam_policy_document.iam_read_base_policy.json
    reliant_oam_sandbox_lambda                 = data.aws_iam_policy_document.lambda_manage_base_policy.json
    reliant_oam_sandbox_lambda_events          = data.aws_iam_policy_document.lambda_eventsource_base_policy.json
  }
}

resource "aws_iam_user_policy" "ado_reliant_sandbox_assume_role_policy" {
  user = aws_iam_user.azure_devops_cloud_reliant_oam_poc.id
  name = "CrossAccountRoles"

  policy = <<-POLICY
    {
      "Version": "2012-10-17",
      "Statement": {
        "Effect": "Allow",
        "Action": "sts:AssumeRole",
        "Resource": [
          "${module.terraform_cloud_reliant_sandbox_role.role_arn}"
        ]
      }
    }
  POLICY
}