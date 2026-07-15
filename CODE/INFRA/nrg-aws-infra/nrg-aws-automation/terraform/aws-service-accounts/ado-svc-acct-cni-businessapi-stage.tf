####################
# NOTE:
#       The ADO service account has a dependency on the CNI BusinessAPI Stage Terraform project. The AWS resources must be
#       created before we can reference those AWS resources via Terraform state and build AWS IAM policies.
####################

####################
# Get Terraform State from cni-businessapi-stage Workspace
####################
data "terraform_remote_state" "cni_businessapi_workspace_stage" {
  backend = "remote"
  config = {
    organization = "nrg-digital"
    workspaces = {
      name = "cni-businessapi-stage"
    }
  }
}

####################
# Get Terraform State from infrastructure-cni-stage Workspace
####################
data "terraform_remote_state" "cni_infrastructure_workspace_stage" {
  backend = "remote"
  config = {
    organization = "nrg-digital"
    workspaces = {
      name = "infrastructure-cni-stage"
    }
  }
}

####################
# Create Project specific IAM Policy for API Gateway
####################
data "aws_iam_policy_document" "nrg_cni_stage_businessapi_api_gateway_deploy_policy" {
  version = "2012-10-17"

  statement {
    sid     = "APIGatewayBasePathMappings"
    effect  = "Allow"
    actions = local.apigateway_manage_actions
    resources = [
      "arn:aws:apigateway:${local.aws_region}::/domainnames/${data.terraform_remote_state.cni_businessapi_workspace_stage.outputs.public_api_gateway_custom_domain}/basepathmappings",
      "arn:aws:apigateway:${local.aws_region}::/domainnames/${data.terraform_remote_state.cni_businessapi_workspace_stage.outputs.public_api_gateway_custom_domain}/basepathmappings/*",
      "arn:aws:apigateway:${local.aws_region}::/restapis/${data.terraform_remote_state.cni_businessapi_workspace_stage.outputs.public_api_gateway_custom_domain}/authorizers",
      "arn:aws:apigateway:${local.aws_region}::/domainnames/${data.terraform_remote_state.cni_businessapi_workspace_stage.outputs.public_api_gateway_custom_domain_enrollment}/basepathmappings",
      "arn:aws:apigateway:${local.aws_region}::/domainnames/${data.terraform_remote_state.cni_businessapi_workspace_stage.outputs.public_api_gateway_custom_domain_enrollment}/basepathmappings/*",
      "arn:aws:apigateway:${local.aws_region}::/restapis/${data.terraform_remote_state.cni_businessapi_workspace_stage.outputs.public_api_gateway_custom_domain_enrollment}/authorizers",
      "arn:aws:apigateway:${local.aws_region}::/restapis/lsa18t4k23/authorizers",
      "arn:aws:apigateway:${local.aws_region}::/restapis/f4dziicghk/authorizers"
    ]
  }
}

####################
# Create Project specific IAM Policy for s3 SAM buckets
####################
data "aws_iam_policy_document" "nrg_cni_stage_businessapi_s3_deploy_policy" {
  source_json = data.aws_iam_policy_document.s3_deploy_base_policy.json
  version     = "2012-10-17"

  statement {
    sid     = "S3ReadObject"
    effect  = "Allow"
    actions = local.s3_read_object_actions
    resources = [
      "arn:aws:s3:::${data.terraform_remote_state.cni_infrastructure_workspace_stage.outputs.s3_sam_bucket_id}/${data.terraform_remote_state.cni_businessapi_workspace_stage.outputs.project_name}/*"
    ]
  }

  statement {
    sid     = "S3WriteObject"
    effect  = "Allow"
    actions = local.s3_write_object_actions
    resources = [
      "arn:aws:s3:::${data.terraform_remote_state.cni_infrastructure_workspace_stage.outputs.s3_sam_bucket_id}/${data.terraform_remote_state.cni_businessapi_workspace_stage.outputs.project_name}/*"
    ]
  }

  statement {
    sid     = "S3ListBucket"
    effect  = "Allow"
    actions = ["s3:ListBucket"]
    resources = [
      "arn:aws:s3:::${data.terraform_remote_state.cni_infrastructure_workspace_stage.outputs.s3_sam_bucket_id}/${data.terraform_remote_state.cni_businessapi_workspace_stage.outputs.project_name}/*"
    ]
  }
}

####################
# Create Project specific IAM Policy for Parameter Store
####################
data "aws_iam_policy_document" "nrg_cni_stage_businessapi_ssm_parameter_store_roles_policy" {
  version = "2012-10-17"

  statement {
    sid     = "SSMParameterStoreReadRoles"
    effect  = "Allow"
    actions = local.ssm_parameterstore_read_actions
    resources = [
      ##this is setup to use nrg-nei-stage parameter store policy
      "arn:aws:ssm:${local.aws_region}:${local.aws_account_id.cni_stage}:parameter/nrg-nei-dev/${data.terraform_remote_state.cni_businessapi_workspace_stage.outputs.project_name}/*"
    ]
  }

  statement {
    sid     = "SSMParameterStoreManageRoles"
    effect  = "Allow"
    actions = local.ssm_parameterstore_manage_actions
    resources = [
      "arn:aws:ssm:${local.aws_region}:${local.aws_account_id.cni_stage}:parameter/nrg-nei-dev/${data.terraform_remote_state.cni_businessapi_workspace_stage.outputs.project_name}/*"
    ]
  }
}

####################
# Create Project specific IAM Policy for Setting WAFACL on API Gateway
####################
data "aws_iam_policy_document" "nrg_cni_stage_businessapi_waf_deploy_policy" {
  version = "2012-10-17"

  statement {
    sid     = "ListWebACLs"
    effect  = "Allow"
    actions = local.waf_webacl_list_actions
    resources = [
      "arn:aws:wafv2:${local.aws_region}:${local.aws_account_id.cni_stage}:regional/webacl/*"
    ]
  }

  statement {
    sid     = "ManageWAFWebACL"
    effect  = "Allow"
    actions = local.waf_webacl_manage_actions
    resources = [
      data.terraform_remote_state.cni_businessapi_workspace_stage.outputs.waf_acl_arn_api_gw,
      data.terraform_remote_state.cni_businessapi_workspace_stage.outputs.waf_acl_arn
    ]
  }

  statement {
    sid     = "ManageAPIGatewayWebACL"
    effect  = "Allow"
    actions = local.apigateway_manage_webacl_actions
    resources = [
      "arn:aws:apigateway:${local.aws_region}::/restapis/${data.terraform_remote_state.cni_businessapi_workspace_stage.outputs.public_api_gateway_id}/stages/api",
      "arn:aws:apigateway:${local.aws_region}::/restapis/${data.terraform_remote_state.cni_businessapi_workspace_stage.outputs.public_api_enrollment_gateway_id}/stages/api"
    ]
  }
}

####################
# Setup ADO Service Account for Stage Environment
####################
resource "aws_iam_user" "azure_devops_user_cni_stage_businessapi" {
  name = "svc-azure-devops-cloud-cni-businessapi-stage"
}

module "terraform_cloud_cni_stage_businessapi_role" {
  source = "./modules/cross-account-role"
  providers = {
    aws = aws.cni_stage
  }

  role_name        = "svc-ado-nrg-cni-businessapi-deploy-stage"
  role_description = "Cross-account Role for Azure DevOps for CNI Stage Environment"

  trusted_arns         = [aws_iam_user.azure_devops_user_cni_stage_businessapi.arn]
  policy_type          = local.policy_type
  managed_policy_names = local.environment_account_managed_policies
  inline_policies = {
    NRG_CNI_BusinessAPI_Stage_APIGateway_Deploy        = data.aws_iam_policy_document.nrg_cni_stage_businessapi_api_gateway_deploy_policy.json
    NRG_CNI_BusinessAPI_Stage_S3_Deploy                = data.aws_iam_policy_document.nrg_cni_stage_businessapi_s3_deploy_policy.json
    NRG_CNI_BusinessAPI_Stage_SSMParameterStore_Deploy = data.aws_iam_policy_document.nrg_cni_stage_businessapi_ssm_parameter_store_roles_policy.json
    NRG_CNI_BusinessAPI_Stage_WAF_Deploy               = data.aws_iam_policy_document.nrg_cni_stage_businessapi_waf_deploy_policy.json
    NRG_CNI_BusinessAPI_Stage_CloudFormation_Deploy    = data.aws_iam_policy_document.cloudformation_manage_base_policy.json
    NRG_CNI_BusinessAPI_Stage_CloudWatch_Events_Deploy = data.aws_iam_policy_document.cloudwatch_events_manage_base_policy.json
    NRG_CNI_BusinessAPI_Stage_ec2_Deploy               = data.aws_iam_policy_document.ec2_read_base_policy.json
    NRG_CNI_BusinessAPI_Stage_IamRoles_Read_Deploy     = data.aws_iam_policy_document.iam_roles_read_base_policy.json
    NRG_CNI_BusinessAPI_Stage_Lambda_Deploy            = data.aws_iam_policy_document.lambda_manage_base_policy.json
  }
}

resource "aws_iam_user_policy" "ado_cni_stage_businessapi_assume_role_policy" {
  user = aws_iam_user.azure_devops_user_cni_stage_businessapi.id
  name = "CrossAccountRoles"

  policy = <<-POLICY
    {
      "Version": "2012-10-17",
      "Statement": {
        "Effect": "Allow",
        "Action": "sts:AssumeRole",
        "Resource": [
          "${module.terraform_cloud_cni_stage_businessapi_role.role_arn}"
        ]
      }
    }
  POLICY
}
