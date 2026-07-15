####################
# NOTE:
#       The ADO service account has a dependency on the pci Prelive Project Terraform project. The AWS resources must be
#       created before we can reference those AWS resources via Terraform state and build AWS IAM policies.
####################
####################
# Get Terraform State from pci Prelive Workspace
####################
data "terraform_remote_state" "pci_workspace_prelive" {
  backend = "remote"
  config = {
    organization = "nrg-digital"
    workspaces = {
      name = "nrg-pci-payapps-prelive"
    }
  }
}


####################
# Get Terraform State from infrastructure-pci-prelive Workspace
####################
data "terraform_remote_state" "pci_prelive_infrastructure_workspace" {
  backend = "remote"
  config = {
    organization = "nrg-digital"
    workspaces = {
      name = "infrastructure-nrg-pci-prelive"
    }
  }
}

####################
# Get Terraform State from infrastructure-pci-prelive Workspace
####################
data "terraform_remote_state" "pci_call_recordings_workspace_prelive" {
  backend = "remote"
  config = {
    organization = "nrg-digital"
    workspaces = {
      name = "nrg-pci-call-recordings-prelive"
    }
  }
}


####################
# Project specific IAM Policies
####################
data "aws_iam_policy_document" "pci_prelive_custom_policy" {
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
    actions = local.waf_webacl_list_actions
    resources = [
      "arn:aws:wafv2:${local.aws_region}:${local.aws_account_id.nrg_pci_prelive}:regional/webacl/*"
    ]
  }

  statement {
    effect  = "Allow"
    actions = local.waf_webacl_manage_actions
    resources = [
      "arn:aws:wafv2:${local.aws_region}:${local.aws_account_id.nrg_pci_prelive}:regional/webacl/*"
    ]
  }

  statement {
  effect  = "Allow"
    actions = local.apigateway_manage_webacl_actions
    resources = concat([
      for public_api_gateway_id in data.terraform_remote_state.pci_workspace_prelive.outputs.external_public_api_gateway_ids :
      "arn:aws:apigateway:${local.aws_region}::/restapis/${public_api_gateway_id}/stages/api"
      ], [
      for public_api_gateway_id in data.terraform_remote_state.pci_workspace_prelive.outputs.internal_public_api_gateway_ids :
      "arn:aws:apigateway:${local.aws_region}::/restapis/${public_api_gateway_id}/stages/api"
    ])
  }

  statement {
    effect  = "Allow"
    actions = local.cloudfront_rw_actions
    resources = [
      "arn:aws:cloudfront::${local.aws_account_id.nrg_pci_prelive}:distribution/*"
    ]
  }

  statement {
    effect  = "Allow"
    actions = local.cloudwatch_alarm_access
    resources = [
      "arn:aws:cloudwatch:${local.aws_region}:${local.aws_account_id.nrg_pci_prelive}:alarm:*"
    ]
  }

  statement {
    actions   = ["iam:CreateServiceLinkedRole"]
    resources = ["arn:aws:iam::${local.aws_account_id.nrg_prelive}:role/aws-service-role/ecs.application-autoscaling.amazonaws.com/AWSServiceRoleForApplicationAutoScaling_ECSService"]
  }

  statement {
    effect    = "Allow"
    actions   = ["iam:CreateServiceLinkedRole"]
    resources = ["arn:aws:iam::${local.aws_account_id.nrg_prelive}:role/aws-service-role/lambda.application-autoscaling.amazonaws.com/AWSServiceRoleForApplicationAutoScaling_LambdaConcurrency"]
  }

  statement {
    sid     = "StateMachineManage"
    effect  = "Allow"
    actions = local.state_machine_manage_actions
    resources = [
      "arn:aws:states:*:*:*"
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
    sid     = "CloudWatchLogManageAccess"
    effect  = "Allow"
    actions = concat(local.cloudwatch_logs_manage_access, local.cloudwatch_logs_filters_manage_actions)
    resources = [
      "*"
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
# Create Project specific IAM Policy for s3 buckets (SAM, Auth Captures and Plan Documents buckets)
####################
data "aws_iam_policy_document" "s3_deploy_policy_prelive" {
  source_json = data.aws_iam_policy_document.s3_deploy_base_policy.json
  version     = "2012-10-17"

  statement {
    effect  = "Allow"
    actions = local.s3_lrw_actions
    resources = [
      "arn:aws:s3:::${data.terraform_remote_state.pci_call_recordings_workspace_prelive.outputs.s3_sam_artifacts_id}/paycc*",
      "arn:aws:s3:::${data.terraform_remote_state.pci_workspace_prelive.outputs.s3_digital_ops_assets_bucket_id}*",
      "arn:aws:s3:::${data.terraform_remote_state.pci_workspace_prelive.outputs.s3_logs_bucket_id}*",
      "arn:aws:s3:::${data.terraform_remote_state.pci_workspace_prelive.outputs.s3_paycc_external_static_assets_bucket_id}*",
      "arn:aws:s3:::${data.terraform_remote_state.pci_workspace_prelive.outputs.s3_paycc_internal_static_assets_bucket_id}*"
    ]
  }
}

####################
# Create autoscaling specific IAM Policy for Lambda
####################
data "aws_iam_policy_document" "lambda_autoscale_policy_prelive" {
  version = "2012-10-17"

  statement {
    effect  = "Allow"
    actions = local.application_autoscaling_full_access
    resources = [
      "*"
    ]
  }

  statement {
    effect    = "Allow"
    actions   = ["iam:CreateServiceLinkedRole"]
    resources = ["arn:aws:iam::${local.aws_account_id.nrg_prelive}:role/aws-service-role/lambda.application-autoscaling.amazonaws.com/AWSServiceRoleForApplicationAutoScaling_LambdaConcurrency"]
  }
}

####################
# Setup ADO Service Account for Prelive Environment
####################
resource "aws_iam_user" "azure_devops_user_pci_prelive" {
  name = "svc-azure-devops-cloud-pci-payapps-prelive"
}

//had to pick the name as terraform_cloud_pci_payapps_prelive_role as terraform_cloud_pci_prelive_role is already used in OE svc account role.
module "terraform_cloud_pci_payapps_prelive_role" {
  source = "app.terraform.io/nrg-digital/cloudops-crossaccount-role/aws"
  providers = {
    aws = aws.nrg_pci_prelive
  }

  role_name        = "svc-ado-nrg-pci-payapps-deploy-prelive"
  role_description = "Cross-account Role for Azure DevOps for pci payapps Prelive"

  trusted_arns         = [aws_iam_user.azure_devops_user_pci_prelive.arn]
  policy_type          = local.policy_type
  managed_policy_names = local.environment_account_managed_policies
  inline_policies = {
    pci_custom                 = data.aws_iam_policy_document.pci_prelive_custom_policy.json
    s3                         = data.aws_iam_policy_document.s3_deploy_policy_prelive.json
    pci_apigateway             = data.aws_iam_policy_document.apigateway_manage_base_policy.json
    pci_cloudformation         = data.aws_iam_policy_document.cloudformation_manage_base_policy.json
    pci_cloudwatchLogs_filters = data.aws_iam_policy_document.cloudwatch_logs_filters_manage_base_policy.json
    pci_ec2                    = data.aws_iam_policy_document.ec2_read_base_policy.json
    pci_iam_roles_read         = data.aws_iam_policy_document.iam_roles_read_base_policy.json
    pci_iam_read               = data.aws_iam_policy_document.iam_read_base_policy.json
    pci_lambda                 = data.aws_iam_policy_document.lambda_manage_base_policy.json
    pci_lambda_autoscale       = data.aws_iam_policy_document.lambda_autoscale_policy_prelive.json
    pci_lambda_events          = data.aws_iam_policy_document.lambda_eventsource_base_policy.json
  }
}

resource "aws_iam_user_policy" "ado_pci_prelive_assume_role_policy" {
  user = aws_iam_user.azure_devops_user_pci_prelive.id
  name = "CrossAccountRoles"

  policy = <<-POLICY
    {
      "Version": "2012-10-17",
      "Statement": {
        "Effect": "Allow",
        "Action": "sts:AssumeRole",
        "Resource": [
          "${module.terraform_cloud_pci_payapps_prelive_role.role_arn}"
        ]
      }
    }
  POLICY
}