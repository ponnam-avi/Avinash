####################
# NOTE:
#       The ADO service account has a dependency on the NRG Datalake Data Marketplace Project Terraform project. The AWS resources must be
#       created before we can reference those AWS resources via Terraform state and build AWS IAM policies.
####################

####################
# Get Terraform State from NRG Datalakes data marketplace Prod Workspace
####################
data "terraform_remote_state" "nrg_datalake_data_mktpl_workspace_prod" {
  backend = "remote"
  config = {
    organization = "nrg-digital"
    workspaces = {
      name = "nrg-datalake-data-marketplace-prod"
    }
  }
}

####################
# Get Terraform State from infrastructure-nrg-datalake-prod Workspace
####################
data "terraform_remote_state" "nrg_datalake_prod_infrastructure_workspace" {
  backend = "remote"
  config = {
    organization = "nrg-digital"
    workspaces = {
      name = "infrastructure-nrg-datalake-prod"
    }
  }
}

####################
# Create Project specific IAM Policy for API Gateway
####################
data "aws_iam_policy_document" "nrg_datalake_data_mktpl_api_gateway_deploy_policy" {
  version = "2012-10-17"

  statement {
    sid     = "APIGatewayBasePathMappings"
    effect  = "Allow"
    actions = local.apigateway_manage_actions
    resources = [
      "arn:aws:apigateway:${local.aws_region}::/domainnames/${data.terraform_remote_state.nrg_datalake_data_mktpl_workspace_prod.outputs.public_api_gateway_custom_domain}/basepathmappings"
    ]
  }
}


####################
# Create Project specific IAM Policy for s3 buckets (SAM & www buckets)
####################
data "aws_iam_policy_document" "nrg_datalake_data_mktpl_s3_deploy_policy" {
  source_json = data.aws_iam_policy_document.s3_deploy_base_policy.json
  version     = "2012-10-17"

  statement {
    sid     = "S3ReadObject"
    effect  = "Allow"
    actions = local.s3_read_object_actions
    resources = [
      "arn:aws:s3:::${data.terraform_remote_state.nrg_datalake_prod_infrastructure_workspace.outputs.s3_sam_bucket_id}/${data.terraform_remote_state.nrg_datalake_data_mktpl_workspace_prod.outputs.project_name}/*",
      "arn:aws:s3:::${data.terraform_remote_state.nrg_datalake_prod_infrastructure_workspace.outputs.s3_sam_bucket_id}/media/*",
      "arn:aws:s3:::${data.terraform_remote_state.nrg_datalake_data_mktpl_workspace_prod.outputs.s3_www_static_assets_bucket_id}/*"
    ]
  }

  statement {
    sid     = "S3WriteObject"
    effect  = "Allow"
    actions = local.s3_write_object_actions
    resources = [
      "arn:aws:s3:::${data.terraform_remote_state.nrg_datalake_prod_infrastructure_workspace.outputs.s3_sam_bucket_id}/${data.terraform_remote_state.nrg_datalake_data_mktpl_workspace_prod.outputs.project_name}/*",
      "arn:aws:s3:::${data.terraform_remote_state.nrg_datalake_prod_infrastructure_workspace.outputs.s3_sam_bucket_id}/media/*",
      "arn:aws:s3:::${data.terraform_remote_state.nrg_datalake_data_mktpl_workspace_prod.outputs.s3_www_static_assets_bucket_id}/*"
    ]
  }

  statement {
    sid     = "S3ListBucket"
    effect  = "Allow"
    actions = ["s3:ListBucket"]
    resources = [
      "arn:aws:s3:::${data.terraform_remote_state.nrg_datalake_prod_infrastructure_workspace.outputs.s3_sam_bucket_id}",
      "arn:aws:s3:::${data.terraform_remote_state.nrg_datalake_data_mktpl_workspace_prod.outputs.s3_www_static_assets_bucket_id}"
    ]
  }

  statement {
    sid     = "DynamoDBManageItems"
    effect  = "Allow"
    actions = local.dynamodb_manage_items
    resources = [
      "arn:aws:dynamodb:${local.aws_region}:${local.aws_account_id.nrg_datalake_prod}:table/data-marketplace*"
    ]
  }

}

data "aws_iam_policy_document" "nrg_datalake_data_mktpl_dynamodb_roles_policy" {
  version = "2012-10-17"

  statement {
    sid     = "DynamoDBReadRoles"
    effect  = "Allow"
    actions = local.dynamodb_read_actions
    resources = [
      "arn:aws:dynamodb:${local.aws_region}:${local.aws_account_id.nrg_datalake_prod}:table/data-marketplace*"
    ]
  }

  statement {
    sid     = "DynamoDBWriteRoles"
    effect  = "Allow"
    actions = local.dynamodb_write_actions
    resources = [
      "arn:aws:dynamodb:${local.aws_region}:${local.aws_account_id.nrg_datalake_prod}:table/data-marketplace*"
    ]
  }

  statement {
    sid     = "DynamoDBManageRoles"
    effect  = "Allow"
    actions = local.dynamodb_manage_actions
    resources = [
      "arn:aws:dynamodb:${local.aws_region}:${local.aws_account_id.nrg_datalake_prod}:table/data-marketplace*"
    ]
  }
}



####################
# Create Project specific IAM Policy for Parameter Store
####################
data "aws_iam_policy_document" "nrg_datalake_data_mktpl_ssm_parameter_store_roles_policy" {
  version = "2012-10-17"

  statement {
    sid     = "SSMParameterStoreReadRoles"
    effect  = "Allow"
    actions = local.ssm_parameterstore_read_actions
    resources = [
      "arn:aws:ssm:${local.aws_region}:${local.aws_account_id.nrg_datalake_prod}:parameter/nrg-datalake-prod/${data.terraform_remote_state.ee_compareplans_workspace_prod.outputs.project_name}/*"
    ]
  }

  statement {
    sid     = "SSMParameterStoreManageRoles"
    effect  = "Allow"
    actions = local.ssm_parameterstore_manage_actions
    resources = [
      "arn:aws:ssm:${local.aws_region}:${local.aws_account_id.nrg_datalake_prod}:parameter/nrg-datalake-prod/${data.terraform_remote_state.ee_compareplans_workspace_prod.outputs.project_name}/*"
    ]
  }
}


####################
# Create Project specific IAM Policy for Setting WAFACL on API Gateway
####################
data "aws_iam_policy_document" "nrg_datalake_data_mktpl_waf_deploy_policy" {
  version = "2012-10-17"

  statement {
    sid     = "ListWebACLs"
    effect  = "Allow"
    actions = local.waf_webacl_list_actions
    resources = [
      "arn:aws:wafv2:${local.aws_region}:${local.aws_account_id.nrg_datalake_prod}:regional/webacl/*"
    ]
  }

  statement {
    sid     = "ManageWAFWebACL"
    effect  = "Allow"
    actions = local.waf_webacl_manage_actions
    resources = [
      data.terraform_remote_state.nrg_datalake_data_mktpl_workspace_prod.outputs.waf_acl_arn_regional
    ]
  }

  statement {
    sid     = "ManageAPIGatewayWebACL"
    effect  = "Allow"
    actions = local.apigateway_manage_webacl_actions
    resources = [
      "arn:aws:apigateway:${local.aws_region}::/restapis/${data.terraform_remote_state.nrg_datalake_data_mktpl_workspace_prod.outputs.public_api_gateway_id}/stages/api"
    ]
  }
}

####################
# Setup ADO Service Account for NRG Dev Retail Choice Environment
####################
resource "aws_iam_user" "azure_devops_user_nrg_datalake_prod_data_mktpl" {
  name = "svc-azure-devops-cloud-nrg-data-mktpl-prod"
}

module "terraform_cloud_nrg_datalake_prod_data_mktpl_role" {
  source = "./modules/cross-account-role"
  providers = {
    aws = aws.nrg_datalake_prod
  }

  role_name        = "svc-ado-nrg-datalake-data-mktpl-deploy-prod"
  role_description = "Cross-account Role for Azure DevOps for NRG Datalake Data Marketplace"

  trusted_arns         = [aws_iam_user.azure_devops_user_nrg_datalake_prod_data_mktpl.arn]
  policy_type          = local.policy_type
  managed_policy_names = local.environment_account_managed_policies
  inline_policies = {
    NRG_Datalake_Data_MktPl_Prod_APIGateway_Deploy        = data.aws_iam_policy_document.nrg_datalake_data_mktpl_api_gateway_deploy_policy.json
    NRG_Datalake_Data_MktPl_Prod_DynamoDB_Deploy          = data.aws_iam_policy_document.nrg_datalake_data_mktpl_dynamodb_roles_policy.json
    NRG_Datalake_Data_MktPl_Prod_S3_Deploy                = data.aws_iam_policy_document.nrg_datalake_data_mktpl_s3_deploy_policy.json
    NRG_Datalake_Data_Mktpl_Prod_SSMParameterStore_Deploy = data.aws_iam_policy_document.nrg_datalake_data_mktpl_ssm_parameter_store_roles_policy.json
    NRG_Datalake_Data_MktPl_Prod_WAF_Deploy               = data.aws_iam_policy_document.nrg_datalake_data_mktpl_waf_deploy_policy.json
    NRG_Datalake_Data_MktPl_Prod_CloudFormation_Deploy    = data.aws_iam_policy_document.cloudformation_manage_base_policy.json
    NRG_Datalake_Data_MktPl_Prod_CloudWatch_Events_Deploy = data.aws_iam_policy_document.cloudwatch_events_manage_base_policy.json
    NRG_Datalake_Data_MktPl_Prod_ec2_Deploy               = data.aws_iam_policy_document.ec2_read_base_policy.json
    NRG_Datalake_Data_MktPl_Prod_IamRoles_Read_Deploy     = data.aws_iam_policy_document.iam_roles_read_base_policy.json
    NRG_Datalake_Data_MktPl_Prod_Lambda_Deploy            = data.aws_iam_policy_document.lambda_manage_base_policy.json
    NRG_Datalake_Data_MktPl_Prod_Lambda_Events_Deploy     = data.aws_iam_policy_document.lambda_eventsource_base_policy.json
    NRG_Datalake_Data_MktPl_Prod_SNS_Deploy               = data.aws_iam_policy_document.sns_manage_base_policy.json
    NRG_Datalake_Data_MktPl_Prod_SQS_Deploy               = data.aws_iam_policy_document.sqs_manage_base_policy.json
  }
}

resource "aws_iam_user_policy" "ado_nrg_datalake_prod_data_mktpl_assume_role_policy" {
  user = aws_iam_user.azure_devops_user_nrg_datalake_prod_data_mktpl.id
  name = "CrossAccountRoles"

  policy = <<-POLICY
    {
      "Version": "2012-10-17",
      "Statement": {
        "Effect": "Allow",
        "Action": "sts:AssumeRole",
        "Resource": [
          "${module.terraform_cloud_nrg_datalake_prod_data_mktpl_role.role_arn}"
        ]
      }
    }
  POLICY
}
