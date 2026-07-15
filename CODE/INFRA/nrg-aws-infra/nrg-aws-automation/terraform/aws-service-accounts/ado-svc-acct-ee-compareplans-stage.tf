####################
# NOTE:
#       The ADO service account has a dependency on the EE Compareplans Stage Terraform project. The AWS resources must be
#       created before we can reference those AWS resources via Terraform state and build AWS IAM policies.
####################

####################
# Get Terraform State from ee-compareplans-stage Workspace
####################
data "terraform_remote_state" "ee_compareplans_workspace_stage" {
  backend = "remote"
  config = {
    organization = "nrg-digital"
    workspaces = {
      name = "ee-compareplans-stage"
    }
  }
}

####################
# Get Terraform State from infrastructure-ee-stage Workspace
####################
data "terraform_remote_state" "ee_infrastructure_workspace_stage" {
  backend = "remote"
  config = {
    organization = "nrg-digital"
    workspaces = {
      name = "infrastructure-ee-stage"
    }
  }
}

####################
# Create Project specific IAM Policy for API Gateway
####################
data "aws_iam_policy_document" "nrg_ee_stage_compareplans_api_gateway_deploy_policy" {
  version = "2012-10-17"

  statement {
    sid     = "APIGatewayBasePathMappings"
    effect  = "Allow"
    actions = local.apigateway_manage_actions
    resources = [
      "arn:aws:apigateway:${local.aws_region}::/domainnames/${data.terraform_remote_state.ee_compareplans_workspace_stage.outputs.public_api_gateway_custom_domain}/basepathmappings"
    ]
  }
}

####################
# Create Project specific IAM Policy for s3 buckets (SAM, www and admin buckets)
####################
data "aws_iam_policy_document" "nrg_ee_stage_compareplans_s3_deploy_policy" {
  source_json = data.aws_iam_policy_document.s3_deploy_base_policy.json
  version     = "2012-10-17"

  statement {
    sid     = "S3ReadObject"
    effect  = "Allow"
    actions = local.s3_read_object_actions
    resources = [
      "arn:aws:s3:::${data.terraform_remote_state.ee_infrastructure_workspace_stage.outputs.s3_sam_bucket_id}/${data.terraform_remote_state.ee_compareplans_workspace_stage.outputs.project_name}/*"
    ]
  }

  statement {
    sid     = "S3WriteObject"
    effect  = "Allow"
    actions = local.s3_write_object_actions
    resources = [
      "arn:aws:s3:::${data.terraform_remote_state.ee_infrastructure_workspace_stage.outputs.s3_sam_bucket_id}/${data.terraform_remote_state.ee_compareplans_workspace_stage.outputs.project_name}/*"
    ]
  }

  statement {
    sid     = "S3ListBucket"
    effect  = "Allow"
    actions = ["s3:ListBucket"]
    resources = [
      "arn:aws:s3:::${data.terraform_remote_state.ee_infrastructure_workspace_stage.outputs.s3_sam_bucket_id}/${data.terraform_remote_state.ee_compareplans_workspace_stage.outputs.project_name}/*"
    ]
  }
}

data "aws_iam_policy_document" "nrg_ee_stage_compareplans_dynamodb_roles_policy" {
  version = "2012-10-17"

  statement {
    sid     = "DynamoDBReadRoles"
    effect  = "Allow"
    actions = local.dynamodb_read_actions
    resources = [
      "arn:aws:dynamodb:${local.aws_region}:${local.aws_account_id.ee_stage}:table/EverythingEnergy*"
    ]
  }

  statement {
    sid     = "DynamoDBWriteRoles"
    effect  = "Allow"
    actions = local.dynamodb_write_actions
    resources = [
      "arn:aws:dynamodb:${local.aws_region}:${local.aws_account_id.ee_stage}:table/EverythingEnergy*"
    ]
  }

  statement {
    sid     = "DynamoDBManageRoles"
    effect  = "Allow"
    actions = local.dynamodb_manage_actions
    resources = [
      "arn:aws:dynamodb:${local.aws_region}:${local.aws_account_id.ee_stage}:table/EverythingEnergy*"
    ]
  }
}



####################
# Create Project specific IAM Policy for Parameter Store
####################
data "aws_iam_policy_document" "nrg_ee_stage_compareplans_ssm_parameter_store_roles_policy" {
  version = "2012-10-17"

  statement {
    sid     = "SSMParameterStoreReadRoles"
    effect  = "Allow"
    actions = local.ssm_parameterstore_read_actions
    resources = [
      "arn:aws:ssm:${local.aws_region}:${local.aws_account_id.ee_stage}:parameter/nrg-ee-stage/${data.terraform_remote_state.ee_compareplans_workspace_stage.outputs.project_name}/*"
    ]
  }

  statement {
    sid     = "SSMParameterStoreManageRoles"
    effect  = "Allow"
    actions = local.ssm_parameterstore_manage_actions
    resources = [
      "arn:aws:ssm:${local.aws_region}:${local.aws_account_id.ee_stage}:parameter/nrg-ee-stage/${data.terraform_remote_state.ee_compareplans_workspace_stage.outputs.project_name}/*"
    ]
  }
}

####################
# Create Project specific IAM Policy for Setting WAFACL on API Gateway
####################
data "aws_iam_policy_document" "nrg_ee_stage_compareplans_waf_deploy_policy" {
  version = "2012-10-17"

  statement {
    sid     = "ListWebACLs"
    effect  = "Allow"
    actions = local.waf_webacl_list_actions
    resources = [
      "arn:aws:wafv2:${local.aws_region}:${local.aws_account_id.ee_stage}:regional/webacl/*"
    ]
  }

  statement {
    sid     = "ManageWAFWebACL"
    effect  = "Allow"
    actions = local.waf_webacl_manage_actions
    resources = [
      data.terraform_remote_state.ee_compareplans_workspace_stage.outputs.waf_acl_arn_api_gw
    ]
  }

  statement {
    sid     = "ManageAPIGatewayWebACL"
    effect  = "Allow"
    actions = local.apigateway_manage_webacl_actions
    resources = [
      "arn:aws:apigateway:${local.aws_region}::/restapis/${data.terraform_remote_state.ee_compareplans_workspace_stage.outputs.public_api_gateway_id}/stages/api"
    ]
  }
}

####################
# Setup ADO Service Account for Stage Environment
####################
resource "aws_iam_user" "azure_devops_user_ee_stage_compareplans" {
  name = "svc-azure-devops-cloud-ee-compareplans-stage"
}

module "terraform_cloud_ee_stage_role" {
  source = "./modules/cross-account-role"
  providers = {
    aws = aws.ee_stage
  }

  role_name        = "svc-ado-nrg-ee-compareplans-deploy-stage"
  role_description = "Cross-account Role for Azure DevOps for EE Stage Environment"

  trusted_arns         = [aws_iam_user.azure_devops_user_ee_stage_compareplans.arn]
  policy_type          = local.policy_type
  managed_policy_names = local.environment_account_managed_policies
  inline_policies = {
    NRG_EE_Compareplans_Stage_APIGateway_Deploy        = data.aws_iam_policy_document.nrg_ee_stage_compareplans_api_gateway_deploy_policy.json
    NRG_EE_Compareplans_Stage_APIGateway_Base_Policy   = data.aws_iam_policy_document.apigateway_manage_base_policy.json
    NRG_EE_Compareplans_Stage_DynamoDB_Deploy          = data.aws_iam_policy_document.nrg_ee_stage_compareplans_dynamodb_roles_policy.json
    NRG_EE_ComparePlans_Stage_S3_Deploy                = data.aws_iam_policy_document.nrg_ee_stage_compareplans_s3_deploy_policy.json
    NRG_EE_ComparePlans_Stage_SSMParameterStore_Deploy = data.aws_iam_policy_document.nrg_ee_stage_compareplans_ssm_parameter_store_roles_policy.json
    NRG_EE_ComparePlans_Stage_WAF_Deploy               = data.aws_iam_policy_document.nrg_ee_stage_compareplans_waf_deploy_policy.json
    NRG_EE_ComparePlans_Stage_CloudFormation_Deploy    = data.aws_iam_policy_document.cloudformation_manage_base_policy.json
    NRG_EE_ComparePlans_Stage_CloudWatch_Events_Deploy = data.aws_iam_policy_document.cloudwatch_events_manage_base_policy.json
    NRG_EE_ComparePlans_Stage_ec2_Deploy               = data.aws_iam_policy_document.ec2_read_base_policy.json
    NRG_EE_ComparePlans_Stage_IamRoles_Read_Deploy     = data.aws_iam_policy_document.iam_roles_read_base_policy.json
    NRG_EE_ComparePlans_Stage_Lambda_Deploy            = data.aws_iam_policy_document.lambda_manage_base_policy.json
  }
}

resource "aws_iam_user_policy" "ado_ee_stage_compareplans_assume_role_policy" {
  user = aws_iam_user.azure_devops_user_ee_stage_compareplans.id
  name = "CrossAccountRoles"

  policy = <<-POLICY
    {
      "Version": "2012-10-17",
      "Statement": {
        "Effect": "Allow",
        "Action": "sts:AssumeRole",
        "Resource": [
          "${module.terraform_cloud_ee_stage_role.role_arn}"
        ]
      }
    }
  POLICY
}
