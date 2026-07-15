####################
# NOTE:
#       The ADO service account has a dependency on the Digital API Prod Project Terraform project. The AWS resources must be
#       created before we can reference those AWS resources via Terraform state and build AWS IAM policies.
####################

####################
# Get Terraform State from nrg-pci-call-recordings-prod  Workspace
####################
data "terraform_remote_state" "nrg_pci_call_recordings_workspace_prod" {
  backend = "remote"
  config = {
    organization = "nrg-digital"
    workspaces = {
      name = "nrg-pci-call-recordings-prod"
    }
  }
}

####################
# Get Terraform State from infrastructure-nrg-pci-prod Workspace
####################
data "terraform_remote_state" "nrg_pci_prod_infrastructure_workspace" {
  backend = "remote"
  config = {
    organization = "nrg-digital"
    workspaces = {
      name = "infrastructure-nrg-pci-prod"
    }
  }
}

####################
# Project specific IAM Policies
####################
data "aws_iam_policy_document" "nrg_pci_call_recordings_prod_api_custom_policy" {
  version = "2012-10-17"

  statement {
    sid     = "Waf1"
    effect  = "Allow"
    actions = local.apigateway_manage_webacl_actions
    resources = [
      for private_api_gateway_id in data.terraform_remote_state.nrg_pci_call_recordings_workspace_prod.outputs.private_api_gateway_ids :
      "arn:aws:apigateway:${local.aws_region}::/restapis/${private_api_gateway_id}/stages/api"
    ] 
  }

  statement {
    sid     = "manageapigateway"
    effect  = "Allow"
    actions = local.apigateway_manage_actions
    resources = [
      for private_api_gateway_id in data.terraform_remote_state.nrg_pci_call_recordings_workspace_prod.outputs.private_api_gateway_ids :
      "arn:aws:apigateway:${local.aws_region}::/restapis/${private_api_gateway_id}/stages/api"
    ] 
  }

    statement {
    effect  = "Allow"
    actions = local.cloudfront_rw_actions
    resources = [
      "arn:aws:cloudfront::${local.aws_account_id.nrg_pci_prod}:distribution/*"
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
}

####################
# Create Project specific IAM Policy for s3 buckets (SAM, Auth Captures and Plan Documents buckets)
####################
data "aws_iam_policy_document" "nrg_pci_call_recordings_prod_s3_deploy_policy" {
  source_json = data.aws_iam_policy_document.s3_deploy_base_policy.json
  version     = "2012-10-17"

  statement {
    sid     = "S3Manage"
    effect  = "Allow"
    actions = local.s3_lrw_actions
    resources = [
      "arn:aws:s3:::${data.terraform_remote_state.nrg_pci_call_recordings_workspace_prod.outputs.s3_sam_artifacts_id}/${data.terraform_remote_state.nrg_pci_call_recordings_workspace_prod.outputs.sam_bucket_call_retrieval_app_folder_path}*",
      "arn:aws:s3:::${data.terraform_remote_state.nrg_pci_call_recordings_workspace_prod.outputs.s3_call_retrieval_static_assests_id}*",
      "arn:aws:s3:::${data.terraform_remote_state.nrg_pci_call_recordings_workspace_prod.outputs.s3_digital_ops_assets_id}*"
    ]
  }
}

####################
# Create autoscaling specific IAM Policy for Lambda
####################
data "aws_iam_policy_document" "nrg_pci_call_recordings_prod_lambda_autoscale_policy" {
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
    resources = ["arn:aws:iam::${local.aws_account_id.nrg_pci_prod}:role/aws-service-role/lambda.application-autoscaling.amazonaws.com/AWSServiceRoleForApplicationAutoScaling_LambdaConcurrency"]
  }
}

data "aws_iam_policy_document" "nrg_pci_call_recordings_prod_ssm_parameter_store_roles_policy" {
  version = "2012-10-17"

  statement {
    sid     = "SSMParameterStoreReadRoles"
    effect  = "Allow"
    actions = local.ssm_parameterstore_read_actions
    resources = [
      "arn:aws:ssm:${local.aws_region}:${local.aws_account_id.nrg_pci_prod}:parameter/aft/*"
    ]
  }

  statement {
    sid     = "SSMParameterStoreManageRoles"
    effect  = "Allow"
    actions = local.ssm_parameterstore_manage_actions
    resources = [
      "arn:aws:ssm:${local.aws_region}:${local.aws_account_id.nrg_pci_prod}:parameter/aft/*"
    ]
  }
}

####################
# Setup ADO Service Account for PROD Environment
####################
resource "aws_iam_user" "azure_devops_user_nrg_pci_prod" {
  name = "svc-azure-devops-cloud-nrg-pci-call-recordings-prod"
}

module "terraform_cloud_nrg_pci_prod_role" {
  source = "./modules/cross-account-role"
  providers = {
    aws = aws.nrg_pci_prod
  }

  role_name        = "svc-ado-nrg-pci-call-recordings-deploy-prod"
  role_description = "Cross-account Role for Azure DevOps for NRG PCI Prod"

  trusted_arns         = [aws_iam_user.azure_devops_user_nrg_pci_prod.arn]
  policy_type          = local.policy_type
  managed_policy_names = local.environment_account_managed_policies
  inline_policies = {
    nrg_pci_prod_ssmparameterstore_deploy      = data.aws_iam_policy_document.nrg_pci_call_recordings_prod_ssm_parameter_store_roles_policy.json
    nrg_pci_prod_apigateway                    = data.aws_iam_policy_document.apigateway_manage_base_policy.json
    nrg_pci_prod_custom                        = data.aws_iam_policy_document.nrg_pci_call_recordings_prod_api_custom_policy.json
    nrg_pci_prod_s3                            = data.aws_iam_policy_document.nrg_pci_call_recordings_prod_s3_deploy_policy.json
    nrg_pci_prod_cloudWatch_alarms_deploy      = data.aws_iam_policy_document.cloudwatch_alarms_manage_base_policy.json
    nrg_pci_prod_cloudwatch_events_deploy      = data.aws_iam_policy_document.cloudwatch_events_manage_base_policy.json
    nrg_pci_prod_cloudwatchqueries_deploy      = data.aws_iam_policy_document.cloudwatch_queries_manage_base_policy.json
    nrg_pci_prod_cloudwatchlogs_filters        = data.aws_iam_policy_document.cloudwatch_logs_filters_manage_base_policy.json
    nrg_pci_prod_iam_roles_read                = data.aws_iam_policy_document.iam_roles_read_base_policy.json
    nrg_pci_prod_iam_read                      = data.aws_iam_policy_document.iam_read_base_policy.json
    nrg_pci_prod_lambda                        = data.aws_iam_policy_document.lambda_manage_base_policy.json
    nrg_pci_prod_lambda_events                 = data.aws_iam_policy_document.lambda_eventsource_base_policy.json
    nrg_pci_prod_ec2                           = data.aws_iam_policy_document.ec2_read_base_policy.json
    nrg_pci_prod_cloudformation                = data.aws_iam_policy_document.cloudformation_manage_base_policy.json
    nrg_pci_prod_sns_deploy                    = data.aws_iam_policy_document.sns_manage_base_policy.json
    nrg_pci_prod_sqs_deploy                    = data.aws_iam_policy_document.sqs_manage_base_policy.json
    nrg_pci_prod_lambda_autoscale_deploy       = data.aws_iam_policy_document.nrg_pci_call_recordings_prod_lambda_autoscale_policy.json
  }
}

resource "aws_iam_user_policy" "ado_nrg_pci_prod_assume_role_policy" {
  user = aws_iam_user.azure_devops_user_nrg_pci_prod.id
  name = "CrossAccountRoles"

  policy = <<-POLICY
    {
      "Version": "2012-10-17",
      "Statement": {
        "Effect": "Allow",
        "Action": "sts:AssumeRole",
        "Resource": [
          "${module.terraform_cloud_nrg_pci_prod_role.role_arn}"
        ]
      }
    }
  POLICY
}