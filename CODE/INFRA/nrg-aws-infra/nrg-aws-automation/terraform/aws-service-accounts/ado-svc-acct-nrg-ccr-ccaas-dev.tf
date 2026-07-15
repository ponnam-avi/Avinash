####################
# NOTE:
#       The ADO service account has a dependency on the NRG CCR Dev Project Terraform project. The AWS resources must be
#       created before we can reference those AWS resources via Terraform state and build AWS IAM policies.
####################

####################
# Get Terraform State from nrg-ccr-dev Workspace
####################
data "terraform_remote_state" "nrg_ccr_dev_workspace" {
  backend = "remote"
  config = {
    organization = "nrg-digital"
    workspaces = {
      name = "nrg-ccr-dev"
    }
  }
}

####################
# Get Terraform State from infrastructure-ccr-dev Workspace
####################
data "terraform_remote_state" "nrg_ccr_dev_infrastructure_workspace" {
  backend = "remote"
  config = {
    organization = "nrg-digital"
    workspaces = {
      name = "infrastructure-nrg-ccr-dev"
    }
  }
}

####################
# Create Project specific IAM Policy for API Gateway
####################
data "aws_iam_policy_document" "nrg_ccr_dev_custom_policy" {
  version = "2012-10-17"
  
  statement {
    effect  = "Allow"
    actions = local.apigateway_put_access
    resources = concat([
      "arn:aws:apigateway:${local.aws_region}::/domainnames/*/basepathmappings",
      "arn:aws:apigateway:${local.aws_region}::/domainnames/*/basepathmappings/*",
      "arn:aws:apigateway:${local.aws_region}::/restapis/*/stages/api",
      "arn:aws:apigateway:${local.aws_region}::/restapis/*/resources/*/methods/*",
      "arn:aws:apigateway:${local.aws_region}::/restapis/*/resources/*/methods/*/integration"
    ])
  }
}

####################
# Create Project specific IAM Policy for ECS
####################
data "aws_iam_policy_document" "ecs_manage_policy" {
  version = "2012-10-17"
  
  statement {
    sid     = "ECSFullAccess"
    effect  = "Allow"
    actions = local.ecs_full_access
    resources = [
      "arn:aws:ecs:${local.aws_region}:${local.aws_account_id.nrg_ccr_dev}:*"
    ]
  }

  statement {
    sid     = "CombinedGenericAccess"
    effect  = "Allow"
    actions = local.combined_generic_access
    resources = [
      "*"
    ]
  }
}

####################
# Create Project specific IAM Policy for Setting WAFACL on API Gateway
####################
data "aws_iam_policy_document" "nrg_ccr_dev_waf_deploy_policy" {
  version = "2012-10-17"

  statement {
    sid     = "ListWebACLs"
    effect  = "Allow"
    actions = local.waf_webacl_list_actions
    resources = [
      "arn:aws:wafv2:${local.aws_region}:${local.aws_account_id.nrg_ccr_dev}:regional/webacl/*"
    ]
  }

  statement {
    sid     = "ManageWAFWebACL"
    effect  = "Allow"
    actions = local.waf_webacl_manage_actions
    resources = [
      data.terraform_remote_state.nrg_ccr_dev_workspace.outputs.waf_acl_arn,
      data.terraform_remote_state.nrg_ccr_dev_workspace.outputs.remittance_waf_acl_arn
    ]
  }

  statement {
    sid     = "ManageAPIGatewayWebACL"
    effect  = "Allow"
    actions = local.apigateway_manage_webacl_actions
    resources = [
      "arn:aws:apigateway:${local.aws_region}::/restapis/${data.terraform_remote_state.nrg_ccr_dev_workspace.outputs.public_api_gateway_id}/stages/api",
      "arn:aws:apigateway:${local.aws_region}::/restapis/${data.terraform_remote_state.nrg_ccr_dev_workspace.outputs.remittance_rest_api_gw_id}/stages/api",
      "arn:aws:apigateway:${local.aws_region}::/restapis/${data.terraform_remote_state.nrg_ccr_dev_workspace.outputs.bank_remittance_rest_api_gw_id}/stages/api",
      "arn:aws:apigateway:${local.aws_region}::/restapis/${data.terraform_remote_state.nrg_ccr_dev_workspace.outputs.card_remittance_rest_api_gw_id}/stages/api",
      "arn:aws:apigateway:${local.aws_region}::/restapis/${data.terraform_remote_state.nrg_ccr_dev_workspace.outputs.remittance_http_api_gw_id}/stages/api",
      "arn:aws:apigateway:${local.aws_region}::/restapis/${data.terraform_remote_state.nrg_ccr_dev_workspace.outputs.bank_remittance_http_api_gw_id}/stages/api",
      "arn:aws:apigateway:${local.aws_region}::/restapis/${data.terraform_remote_state.nrg_ccr_dev_workspace.outputs.card_remittance_http_api_gw_id}/stages/api"
    ]
  }
}

data "aws_iam_policy_document" "nrg_ccr_dev_cloudfront_roles_policy" {
  version = "2012-10-17"

  statement {
    sid     = "CloudFrontReadRoles"
    effect  = "Allow"
    actions = local.cloudfront_read_actions
    resources = [
      "arn:aws:cloudfront::${local.aws_account_id.nrg_ccr_dev}:distribution/*"
    ]
  }

  statement {
    sid     = "CloudFrontWriteRoles"
    effect  = "Allow"
    actions = local.cloudfront_write_actions
    resources = [
      "arn:aws:cloudfront::${local.aws_account_id.nrg_ccr_dev}:distribution/*"
    ]
  }
}

####################
# Create Project specific IAM Policy for s3 buckets (SAM, www and admin buckets)
####################
data "aws_iam_policy_document" "nrg_ccr_dev_s3_deploy_policy" {
  source_json = data.aws_iam_policy_document.s3_deploy_base_policy.json
  version     = "2012-10-17"

  statement {
    sid     = "S3ReadObject"
    effect  = "Allow"
    actions = local.s3_read_object_actions
    resources = [
      "arn:aws:s3:::${data.terraform_remote_state.nrg_ccr_dev_infrastructure_workspace.outputs.s3_sam_bucket_id}/${data.terraform_remote_state.nrg_ccr_dev_workspace.outputs.project_name}/*",
      "arn:aws:s3:::${data.terraform_remote_state.nrg_ccr_dev_workspace.outputs.s3_sam_bucket_id}*",
      "arn:aws:s3:::${data.terraform_remote_state.nrg_ccr_dev_workspace.outputs.s3_ops_assets_bucket_id}*",
      "arn:aws:s3:::${data.terraform_remote_state.nrg_ccr_dev_workspace.outputs.s3_pci_remittance_app_bucket_id}*",
	    "arn:aws:s3:::${data.terraform_remote_state.nrg_ccr_dev_workspace.outputs.s3_pci_remittance_bank_app_bucket_id}*",
	    "arn:aws:s3:::${data.terraform_remote_state.nrg_ccr_dev_workspace.outputs.s3_pci_remittance_card_app_bucket_id}*",
      "arn:aws:s3:::${data.terraform_remote_state.nrg_ccr_dev_workspace.outputs.s3_pci_remittance_sam_artifacts_folder}*",
      "arn:aws:s3:::${data.terraform_remote_state.nrg_ccr_dev_workspace.outputs.s3_pci_remittance_bank_sam_artifacts_folder}*",
      "arn:aws:s3:::${data.terraform_remote_state.nrg_ccr_dev_workspace.outputs.s3_pci_remittance_card_sam_artifacts_folder}*"
    ]
  }

  statement {
    sid     = "S3WriteObject"
    effect  = "Allow"
    actions = local.s3_write_object_actions
    resources = [
      "arn:aws:s3:::${data.terraform_remote_state.nrg_ccr_dev_infrastructure_workspace.outputs.s3_sam_bucket_id}/${data.terraform_remote_state.nrg_ccr_dev_workspace.outputs.project_name}/*",
      "arn:aws:s3:::${data.terraform_remote_state.nrg_ccr_dev_workspace.outputs.s3_sam_bucket_id}*",
      "arn:aws:s3:::${data.terraform_remote_state.nrg_ccr_dev_workspace.outputs.s3_ops_assets_bucket_id}*",
      "arn:aws:s3:::${data.terraform_remote_state.nrg_ccr_dev_workspace.outputs.s3_pci_remittance_app_bucket_id}*",
	    "arn:aws:s3:::${data.terraform_remote_state.nrg_ccr_dev_workspace.outputs.s3_pci_remittance_bank_app_bucket_id}*",
	    "arn:aws:s3:::${data.terraform_remote_state.nrg_ccr_dev_workspace.outputs.s3_pci_remittance_card_app_bucket_id}*",
      "arn:aws:s3:::${data.terraform_remote_state.nrg_ccr_dev_workspace.outputs.s3_pci_remittance_sam_artifacts_folder}*",
      "arn:aws:s3:::${data.terraform_remote_state.nrg_ccr_dev_workspace.outputs.s3_pci_remittance_bank_sam_artifacts_folder}*",
      "arn:aws:s3:::${data.terraform_remote_state.nrg_ccr_dev_workspace.outputs.s3_pci_remittance_card_sam_artifacts_folder}*"
    ]
  }

  statement {
    sid     = "S3ListBucket"
    effect  = "Allow"
    actions = ["s3:ListBucket"]
    resources = [
      "arn:aws:s3:::${data.terraform_remote_state.nrg_ccr_dev_infrastructure_workspace.outputs.s3_sam_bucket_id}/${data.terraform_remote_state.nrg_ccr_dev_workspace.outputs.project_name}/*",
      "arn:aws:s3:::${data.terraform_remote_state.nrg_ccr_dev_workspace.outputs.s3_sam_bucket_id}*",
      "arn:aws:s3:::${data.terraform_remote_state.nrg_ccr_dev_workspace.outputs.s3_ops_assets_bucket_id}*",
      "arn:aws:s3:::${data.terraform_remote_state.nrg_ccr_dev_workspace.outputs.s3_pci_remittance_app_bucket_id}*",
	    "arn:aws:s3:::${data.terraform_remote_state.nrg_ccr_dev_workspace.outputs.s3_pci_remittance_bank_app_bucket_id}*",
	    "arn:aws:s3:::${data.terraform_remote_state.nrg_ccr_dev_workspace.outputs.s3_pci_remittance_card_app_bucket_id}*",
      "arn:aws:s3:::${data.terraform_remote_state.nrg_ccr_dev_workspace.outputs.s3_pci_remittance_sam_artifacts_folder}*",
      "arn:aws:s3:::${data.terraform_remote_state.nrg_ccr_dev_workspace.outputs.s3_pci_remittance_bank_sam_artifacts_folder}*",
      "arn:aws:s3:::${data.terraform_remote_state.nrg_ccr_dev_workspace.outputs.s3_pci_remittance_card_sam_artifacts_folder}*"
    ]
  }
}

####################
# Create autoscaling specific IAM Policy for Lambda
####################
data "aws_iam_policy_document" "nrg_ccr_dev_lambda_autoscale_policy" {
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
    resources = ["arn:aws:iam::${local.aws_account_id.nrg_ccr_dev}:role/aws-service-role/lambda.application-autoscaling.amazonaws.com/AWSServiceRoleForApplicationAutoScaling_LambdaConcurrency"]
  }
}

data "aws_iam_policy_document" "nrg_ccr_dev_ssm_parameter_store_roles_policy" {
  version = "2012-10-17"

  statement {
    sid     = "SSMParameterStoreReadRoles"
    effect  = "Allow"
    actions = local.ssm_parameterstore_read_actions
    resources = [
      "arn:aws:ssm:${local.aws_region}:${local.aws_account_id.nrg_ccr_dev}:parameter/nrg_ccr_dev/*"
    ]
  }

  statement {
    sid     = "SSMParameterStoreManageRoles"
    effect  = "Allow"
    actions = local.ssm_parameterstore_manage_actions
    resources = [
      "arn:aws:ssm:${local.aws_region}:${local.aws_account_id.nrg_ccr_dev}:parameter/nrg_ccr_dev/*"
    ]
  }
}

####################
# Setup ADO Service Account for Dev Environment
####################
resource "aws_iam_user" "azure_devops_user_ccr" {
  name = "svc-azure-devops-cloud-nrg-ccr-ccaas-dev"
}

module "terraform_cloud_nrg_ccr_dev_role" {
  source = "./modules/cross-account-role"
  providers = {
    aws = aws.nrg_ccr_dev
  }

  role_name        = "svc-ado-nrg-ccr-deploy-dev"
  role_description = "Cross-account Role for Azure DevOps for ccr Dev"

  trusted_arns         = [aws_iam_user.azure_devops_user_ccr.arn]
  policy_type          = local.policy_type
  managed_policy_names = local.environment_account_managed_policies
  inline_policies = {
    NRG_ccr_Dev_WAF_Deploy                    = data.aws_iam_policy_document.nrg_ccr_dev_waf_deploy_policy.json
    NRG_ccr_Dev_APIGateway_Deploy             = data.aws_iam_policy_document.apigateway_manage_base_policy.json
    NRG_ccr_Dev_APIGateway_basepath_Deploy    = data.aws_iam_policy_document.nrg_ccr_dev_custom_policy.json
    NRG_ccr_Dev_S3_Deploy                     = data.aws_iam_policy_document.nrg_ccr_dev_s3_deploy_policy.json
    NRG_ccr_Dev_ec2_Deploy                    = data.aws_iam_policy_document.ec2_read_base_policy.json
    NRG_ccr_Dev_CloudFormation_Deploy         = data.aws_iam_policy_document.cloudformation_manage_base_policy.json
    NRG_ccr_Dev_CloudWatch_Alarms_Deploy      = data.aws_iam_policy_document.cloudwatch_alarms_manage_base_policy.json
    NRG_ccr_Dev_CloudWatch_Events_Deploy      = data.aws_iam_policy_document.cloudwatch_events_manage_base_policy.json
    NRG_ccr_Dev_CloudWatchQueries_Deploy      = data.aws_iam_policy_document.cloudwatch_queries_manage_base_policy.json
    NRG_ccr_Dev_CloudWatchLogs_Filters_Deploy = data.aws_iam_policy_document.cloudwatch_logs_filters_manage_base_policy.json
    NRG_ccr_Dev_IamRoles_Read_Deploy          = data.aws_iam_policy_document.iam_roles_read_base_policy.json
    NRG_ccr_Dev_Iam_Read_Deploy               = data.aws_iam_policy_document.iam_read_base_policy.json
    NRG_ccr_Dev_Lambda_Deploy                 = data.aws_iam_policy_document.lambda_manage_base_policy.json
    NRG_ccr_Dev_Lambda_Events_Deploy          = data.aws_iam_policy_document.lambda_eventsource_base_policy.json
    NRG_ccr_Dev_Lambda_AutoScale_Deploy       = data.aws_iam_policy_document.nrg_ccr_dev_lambda_autoscale_policy.json
    NRG_ccr_Dev_SSMParameterStore_Deploy      = data.aws_iam_policy_document.nrg_ccr_dev_ssm_parameter_store_roles_policy.json
    NRG_ccr_Dev_SNS_Deploy                    = data.aws_iam_policy_document.sns_manage_base_policy.json
    NRG_ccr_Dev_ECS_Deploy                    = data.aws_iam_policy_document.ecs_manage_policy.json
  }
}

resource "aws_iam_user_policy" "ado_nrg_ccr_dev_assume_role_policy" {
  user = aws_iam_user.azure_devops_user_ccr.id
  name = "CrossAccountRoles"

  policy = <<-POLICY
    {
      "Version": "2012-10-17",
      "Statement": {
        "Effect": "Allow",
        "Action": "sts:AssumeRole",
        "Resource": [
          "${module.terraform_cloud_nrg_ccr_dev_role.role_arn}"
        ]
      }
    }
  POLICY
}
