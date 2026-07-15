####################
# NOTE:
#       The ADO service account has a dependency on the NRG Datalake Data Marketplace DEV Project Terraform project. The AWS resources must be
#       created before we can reference those AWS resources via Terraform state and build AWS IAM policies.
####################

####################
# Get Terraform State from NRG Datalake Data Marketplace Dev Workspace
####################
data "terraform_remote_state" "nrg_datalake_data_mktpl_workspace_dev" {
  backend = "remote"
  config = {
    organization = "nrg-digital"
    workspaces = {
      name = "nrg-datalake-data-marketplace-dev"
    }
  }
}

####################
# Get Terraform State from infrastructure-nrg-dev Workspace
####################
data "terraform_remote_state" "nrg_datalake_dev_infrastructure_workspace" {
  backend = "remote"
  config = {
    organization = "nrg-digital"
    workspaces = {
      name = "infrastructure-nrg-datalake-dev"
    }
  }
}

####################
# Create Project specific IAM Policy for API Gateway
####################
data "aws_iam_policy_document" "nrg_datalake_data_mktpl_dev_api_gateway_deploy_policy" {
  version = "2012-10-17"

  statement {
    sid     = "APIGatewayBasePathMappings"
    effect  = "Allow"
    actions = local.apigateway_manage_actions
    resources = [
      "arn:aws:apigateway:${local.aws_region}::/domainnames/${data.terraform_remote_state.nrg_datalake_data_mktpl_workspace_dev.outputs.public_api_gateway_custom_domain}/basepathmappings",
      "arn:aws:apigateway:${local.aws_region}::/restapis/${data.terraform_remote_state.nrg_datalake_data_mktpl_workspace_dev.outputs.public_api_gateway_custom_domain}/authorizers"
    ]
  }
}


####################
# Create Project specific IAM Policy for s3 buckets (SAM & www buckets)
####################
data "aws_iam_policy_document" "nrg_datalake_data_mktpl_dev_s3_deploy_policy" {
  source_json = data.aws_iam_policy_document.s3_deploy_base_policy.json
  version     = "2012-10-17"

  statement {
    sid     = "S3ListBucket"
    effect  = "Allow"
    actions = local.s3_read_actions
    resources = [
      "arn:aws:s3:::${data.terraform_remote_state.nrg_datalake_dev_infrastructure_workspace.outputs.s3_sam_bucket_id}",
      "arn:aws:s3:::${data.terraform_remote_state.nrg_datalake_data_mktpl_workspace_dev.outputs.s3_www_static_assets_bucket_id}",
      "arn:aws:s3:::${data.terraform_remote_state.nrg_datalake_data_mktpl_workspace_dev.outputs.s3_nlp_sagemaker_bucket_id}"
    ]
  }

  statement {
    sid     = "S3ReadObject"
    effect  = "Allow"
    actions = local.s3_read_object_actions
    resources = [
      "arn:aws:s3:::${data.terraform_remote_state.nrg_datalake_dev_infrastructure_workspace.outputs.s3_sam_bucket_id}/${data.terraform_remote_state.nrg_datalake_data_mktpl_workspace_dev.outputs.project_name}/*",
      "arn:aws:s3:::${data.terraform_remote_state.nrg_datalake_dev_infrastructure_workspace.outputs.s3_sam_bucket_id}/media/*",
      "arn:aws:s3:::${data.terraform_remote_state.nrg_datalake_data_mktpl_workspace_dev.outputs.s3_www_static_assets_bucket_id}/*",
      "arn:aws:s3:::${data.terraform_remote_state.nrg_datalake_data_mktpl_workspace_dev.outputs.s3_nlp_sagemaker_bucket_id}/*"
    ]
  }

  statement {
    sid     = "S3WriteObject"
    effect  = "Allow"
    actions = local.s3_write_object_actions
    resources = [
      "arn:aws:s3:::${data.terraform_remote_state.nrg_datalake_dev_infrastructure_workspace.outputs.s3_sam_bucket_id}/${data.terraform_remote_state.nrg_datalake_data_mktpl_workspace_dev.outputs.project_name}/*",
      "arn:aws:s3:::${data.terraform_remote_state.nrg_datalake_dev_infrastructure_workspace.outputs.s3_sam_bucket_id}/media/*",
      "arn:aws:s3:::${data.terraform_remote_state.nrg_datalake_data_mktpl_workspace_dev.outputs.s3_www_static_assets_bucket_id}/*",
      "arn:aws:s3:::${data.terraform_remote_state.nrg_datalake_data_mktpl_workspace_dev.outputs.s3_nlp_sagemaker_bucket_id}/*"
    ]
  }

  statement {
    sid     = "DynamoDBManageItems"
    effect  = "Allow"
    actions = local.dynamodb_manage_items
    resources = [
      "arn:aws:dynamodb:${local.aws_region}:${local.aws_account_id.nrg_datalake_dev}:table/data-marketplace*"
    ]
  }

}

data "aws_iam_policy_document" "nrg_datalake_data_mktpl_dev_dynamodb_roles_policy" {
  version = "2012-10-17"

  statement {
    sid     = "DynamoDBReadRoles"
    effect  = "Allow"
    actions = local.dynamodb_read_actions
    resources = [
      "arn:aws:dynamodb:${local.aws_region}:${local.aws_account_id.nrg_datalake_dev}:table/data-marketplace*"
    ]
  }

  statement {
    sid     = "DynamoDBWriteRoles"
    effect  = "Allow"
    actions = local.dynamodb_write_actions
    resources = [
      "arn:aws:dynamodb:${local.aws_region}:${local.aws_account_id.nrg_datalake_dev}:table/data-marketplace*"
    ]
  }

  statement {
    sid     = "DynamoDBManageRoles"
    effect  = "Allow"
    actions = local.dynamodb_manage_actions
    resources = [
      "arn:aws:dynamodb:${local.aws_region}:${local.aws_account_id.nrg_datalake_dev}:table/data-marketplace*"
    ]
  }
}

####################
# Create Project specific IAM Policy for Parameter Store
####################
data "aws_iam_policy_document" "nrg_datalake_data_mktpl_dev_ssm_parameter_store_roles_policy" {
  version = "2012-10-17"

  statement {
    sid     = "SSMParameterStoreReadRoles"
    effect  = "Allow"
    actions = local.ssm_parameterstore_read_actions
    resources = [
      "arn:aws:ssm:${local.aws_region}:${local.aws_account_id.nrg_datalake_dev}:parameter/nrg-datalake-dev/${data.terraform_remote_state.nrg_datalake_data_mktpl_workspace_dev.outputs.project_name}/*"
    ]
  }

  statement {
    sid     = "SSMParameterStoreManageRoles"
    effect  = "Allow"
    actions = local.ssm_parameterstore_manage_actions
    resources = [
      "arn:aws:ssm:${local.aws_region}:${local.aws_account_id.nrg_datalake_dev}:parameter/nrg-datalake-dev/${data.terraform_remote_state.nrg_datalake_data_mktpl_workspace_dev.outputs.project_name}/*"
    ]
  }
}


####################
# Create Project specific IAM Policy for Setting WAFACL on API Gateway
####################
data "aws_iam_policy_document" "nrg_datalake_data_mktpl_dev_waf_deploy_policy" {
  version = "2012-10-17"

  statement {
    sid     = "ListWebACLs"
    effect  = "Allow"
    actions = local.waf_webacl_list_actions
    resources = [
      "arn:aws:wafv2:${local.aws_region}:${local.aws_account_id.nrg_datalake_dev}:regional/webacl/*"
    ]
  }

  statement {
    sid     = "ManageWAFWebACL"
    effect  = "Allow"
    actions = local.waf_webacl_manage_actions
    resources = [
      data.terraform_remote_state.nrg_datalake_data_mktpl_workspace_dev.outputs.waf_acl_arn_regional
    ]
  }

  statement {
    sid     = "ManageAPIGatewayWebACL"
    effect  = "Allow"
    actions = local.apigateway_manage_webacl_actions
    resources = [
      "arn:aws:apigateway:${local.aws_region}::/restapis/${data.terraform_remote_state.nrg_datalake_data_mktpl_workspace_dev.outputs.public_api_gateway_id}/stages/api"
    ]
  }
}

####################
# Create Project specific IAM Policy for SageMaker
####################
data "aws_iam_policy_document" "nrg_datalake_data_mktpl_dev_sagemaker_deploy_policy" {
  version = "2012-10-17"

  statement {
    sid     = "SageMakermanageApis"
    effect  = "Allow"
    actions = local.sagemaker_manage_access
    resources = [
      "arn:aws:sagemaker:${local.aws_region}:${local.aws_account_id.nrg_datalake_dev}:endpoint/*",
      "arn:aws:sagemaker:${local.aws_region}:${local.aws_account_id.nrg_datalake_dev}:endpoint-config/*",
      "arn:aws:sagemaker:${local.aws_region}:${local.aws_account_id.nrg_datalake_dev}:model/*"
    ]
  }

  statement {
    sid     = "SageMakerReadApis"
    effect  = "Allow"
    actions = local.sagemaker_read_actions
    resources = [
      "*"
    ]
  }
}

data "aws_iam_policy_document" "nrg_datalake_dev_mktpl_dev_sagemaker_pass_role_deploy_policy" {
  version = "2012-10-17"

  statement {
    sid    = "MktplPassRole"
    effect = "Allow"
    actions = [
      "iam:PassRole",
      "iam:GetRole",
      "iam:ListRoles"
    ]
    resources = [
      data.terraform_remote_state.nrg_datalake_data_mktpl_workspace_dev.outputs.sagemaker_model_role
    ]
  }
}


####################
# Setup ADO Service Account for NRG DataLake Dev env
####################
resource "aws_iam_user" "azure_devops_user_nrg_datalake_dev_data_mktpl" {
  name = "svc-azure-devops-cloud-nrg-data-mktpl-dev"
}

module "terraform_cloud_nrg_datalake_dev_data_mktpl_role" {
  source = "./modules/cross-account-role"
  providers = {
    aws = aws.nrg_datalake_dev
  }

  role_name        = "svc-ado-nrg-datalake-data-mktpl-deploy-dev"
  role_description = "Cross-account Role for Azure DevOps for NRG Datalake Data Marketplace DEV"

  trusted_arns         = [aws_iam_user.azure_devops_user_nrg_datalake_dev_data_mktpl.arn]
  policy_type          = local.policy_type
  managed_policy_names = local.environment_account_managed_policies
  inline_policies = {
    NRG_Datalake_Data_MktPl_DEV_APIGateway_Deploy        = data.aws_iam_policy_document.nrg_datalake_data_mktpl_dev_api_gateway_deploy_policy.json
    NRG_Datalake_Data_MktPl_DEV_DynamoDB_Deploy          = data.aws_iam_policy_document.nrg_datalake_data_mktpl_dev_dynamodb_roles_policy.json
    NRG_Datalake_Data_MktPl_DEV_S3_Deploy                = data.aws_iam_policy_document.nrg_datalake_data_mktpl_dev_s3_deploy_policy.json
    NRG_Datalake_Data_MktPl_DEV_DynamoDB_Deploy          = data.aws_iam_policy_document.nrg_datalake_data_mktpl_dev_dynamodb_roles_policy.json
    NRG_Datalake_Data_MktPl_DEV_WAF_Deploy               = data.aws_iam_policy_document.nrg_datalake_data_mktpl_dev_waf_deploy_policy.json
    NRG_Datalake_Data_MktPl_DEV_CloudFormation_Deploy    = data.aws_iam_policy_document.cloudformation_manage_base_policy.json
    NRG_Datalake_Data_MktPl_DEV_CloudWatch_Alarms_Deploy = data.aws_iam_policy_document.cloudwatch_alarms_manage_base_policy.json
    NRG_Datalake_Data_MktPl_DEV_CloudWatch_Events_Deploy = data.aws_iam_policy_document.cloudwatch_events_manage_base_policy.json
    NRG_Datalake_Data_MktPl_DEV_ec2_Deploy               = data.aws_iam_policy_document.ec2_read_base_policy.json
    NRG_Datalake_Data_MktPl_DEV_IamRoles_Read_Deploy     = data.aws_iam_policy_document.iam_roles_read_base_policy.json
    NRG_Datalake_Data_MktPl_DEV_IamRoles_Attach_Deploy   = data.aws_iam_policy_document.iam_roles_attach_base_policy.json
    NRG_Datalake_Data_MktPl_DEV_Lambda_Deploy            = data.aws_iam_policy_document.lambda_manage_base_policy.json
    NRG_Datalake_Data_MktPl_DEV_Lambda_Events_Deploy     = data.aws_iam_policy_document.lambda_eventsource_base_policy.json
    NRG_Datalake_Data_MktPl_DEV_SNS_Deploy               = data.aws_iam_policy_document.sns_manage_base_policy.json
    NRG_Datalake_Data_MktPl_DEV_SQS_Deploy               = data.aws_iam_policy_document.sqs_manage_base_policy.json
    NRG_Datalake_Data_MktPl_DEV_Sagemaker_Deploy         = data.aws_iam_policy_document.nrg_datalake_data_mktpl_dev_sagemaker_deploy_policy.json
    NRG_Datalake_Dev_SagemakerPassRole_Deploy            = data.aws_iam_policy_document.nrg_datalake_dev_mktpl_dev_sagemaker_pass_role_deploy_policy.json
  }
}

resource "aws_iam_user_policy" "ado_nrg_datalake_dev_data_mktpl_assume_role_policy" {
  user = aws_iam_user.azure_devops_user_nrg_datalake_dev_data_mktpl.id
  name = "CrossAccountRoles"

  policy = <<-POLICY
    {
      "Version": "2012-10-17",
      "Statement": {
        "Effect": "Allow",
        "Action": "sts:AssumeRole",
        "Resource": [
          "${module.terraform_cloud_nrg_datalake_dev_data_mktpl_role.role_arn}"
        ]
      }
    }
  POLICY
}
