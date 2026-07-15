####################
# NOTE:
#       The ADO service account has a dependency on the NRG Protects HPWL Stage Terraform project. The AWS resources must be
#       created before we can reference those AWS resources via Terraform state and build AWS IAM policies.
####################

####################
# Get Terraform State from nrgp_hpwl_stage Workspace
####################
data "terraform_remote_state" "nrgp_hpwl_stage" {
  backend = "remote"
  config = {
    organization = "nrg-digital"
    workspaces = {
      name = "nrgp-hpwl-stage"
    }
  }
}

####################
# Get Terraform State from nrgp_oam_stage Workspace
####################
data "terraform_remote_state" "nrgp_oam_stage" {
  backend = "remote"
  config = {
    organization = "nrg-digital"
    workspaces = {
      name = "nrgp-oam-stage"
    }
  }
}

####################
# Get Terraform State from infrastructure-homeprotection-stage Workspace
####################
data "terraform_remote_state" "infrastructure_homeprotection_stage" {
  backend = "remote"
  config = {
    organization = "nrg-digital"
    workspaces = {
      name = "infrastructure-homeprotection-stage"
    }
  }
}

####################
# Create Project specific IAM Policy for s3 buckets (SAM and www)
####################
data "aws_iam_policy_document" "nrgp_hpwl_stage_s3_deploy_policy" {
  source_json = data.aws_iam_policy_document.s3_deploy_base_policy.json
  version     = "2012-10-17"

  statement {
    sid     = "S3ReadObject"
    effect  = "Allow"
    actions = local.s3_read_object_actions
    resources = [
      "arn:aws:s3:::${data.terraform_remote_state.infrastructure_homeprotection_stage.outputs.s3_sam_bucket_id}/${data.terraform_remote_state.nrgp_hpwl_stage.outputs.project_name}/*",
      "arn:aws:s3:::${data.terraform_remote_state.infrastructure_homeprotection_stage.outputs.s3_sam_bucket_id}/${data.terraform_remote_state.nrgp_oam_stage.outputs.project_name}/*",
      "arn:aws:s3:::${data.terraform_remote_state.nrgp_hpwl_stage.outputs.s3_static_assets_bucket_id}*",
      "arn:aws:s3:::${data.terraform_remote_state.nrgp_oam_stage.outputs.s3_static_assets_bucket_id}*"
    ]
  }

  statement {
    sid     = "S3WriteObject"
    effect  = "Allow"
    actions = local.s3_write_object_actions
    resources = [
      "arn:aws:s3:::${data.terraform_remote_state.infrastructure_homeprotection_stage.outputs.s3_sam_bucket_id}/${data.terraform_remote_state.nrgp_hpwl_stage.outputs.project_name}/*",
      "arn:aws:s3:::${data.terraform_remote_state.infrastructure_homeprotection_stage.outputs.s3_sam_bucket_id}/${data.terraform_remote_state.nrgp_oam_stage.outputs.project_name}/*",
      "arn:aws:s3:::${data.terraform_remote_state.nrgp_hpwl_stage.outputs.s3_static_assets_bucket_id}*",
      "arn:aws:s3:::${data.terraform_remote_state.nrgp_oam_stage.outputs.s3_static_assets_bucket_id}*"
    ]
  }

  statement {
    sid     = "S3ListBucket"
    effect  = "Allow"
    actions = ["s3:ListBucket"]
    resources = [
      "arn:aws:s3:::${data.terraform_remote_state.infrastructure_homeprotection_stage.outputs.s3_sam_bucket_id}/${data.terraform_remote_state.nrgp_hpwl_stage.outputs.project_name}/*",
      "arn:aws:s3:::${data.terraform_remote_state.infrastructure_homeprotection_stage.outputs.s3_sam_bucket_id}/${data.terraform_remote_state.nrgp_oam_stage.outputs.project_name}/*",
      "arn:aws:s3:::${data.terraform_remote_state.nrgp_hpwl_stage.outputs.s3_static_assets_bucket_id}*",
      "arn:aws:s3:::${data.terraform_remote_state.nrgp_oam_stage.outputs.s3_static_assets_bucket_id}*"
    ]
  }
}

####################
# Create Project specific IAM Policy for API Gateway
###################
data "aws_iam_policy_document" "nrgp_hpwl_stage_apigateway_roles_policy" {
  version = "2012-10-17"

  statement {
    sid     = "APIGatewayRoles"
    effect  = "Allow"
    actions = ["apigateway:*"]
    resources = [
      "arn:aws:apigateway:${local.aws_region}::/restapis/${data.terraform_remote_state.nrgp_hpwl_stage.outputs.api_gateway_id}",
      "arn:aws:apigateway:${local.aws_region}::/restapis/${data.terraform_remote_state.nrgp_hpwl_stage.outputs.api_gateway_id}/*",
      "arn:aws:apigateway:${local.aws_region}::/restapis/*",
      "arn:aws:apigateway:${local.aws_region}::/restapis/*/*",
    ]
  }
}

####################
# Create Project specific IAM Policy for Parameter Store
####################
data "aws_iam_policy_document" "nrgp_hpwl_stage_ssm_parameter_store_roles_policy" {
  version = "2012-10-17"

  statement {
    sid     = "SSMParameterStoreReadRoles"
    effect  = "Allow"
    actions = local.ssm_parameterstore_read_actions
    resources = [
      "arn:aws:ssm:${local.aws_region}:${local.aws_account_id.homeprotection_stage}:parameter/homeprotection-stage/${data.terraform_remote_state.nrgp_hpwl_stage.outputs.project_name}/*",
      "arn:aws:ssm:${local.aws_region}:${local.aws_account_id.homeprotection_stage}:parameter/nrg-nrgp-stage/${data.terraform_remote_state.nrgp_hpwl_stage.outputs.project_name}/*",
      "arn:aws:ssm:${local.aws_region}:${local.aws_account_id.homeprotection_stage}:parameter/nrg-nrgp-stage/${data.terraform_remote_state.nrgp_oam_stage.outputs.project_name}/*"
    ]
  }

  statement {
    sid     = "SSMParameterStoreManageRoles"
    effect  = "Allow"
    actions = local.ssm_parameterstore_manage_actions
    resources = [
      "arn:aws:ssm:${local.aws_region}:${local.aws_account_id.homeprotection_stage}:parameter/homeprotection-stage/${data.terraform_remote_state.nrgp_hpwl_stage.outputs.project_name}/*",
      "arn:aws:ssm:${local.aws_region}:${local.aws_account_id.homeprotection_stage}:parameter/nrg-nrgp-stage/${data.terraform_remote_state.nrgp_hpwl_stage.outputs.project_name}/*",
      "arn:aws:ssm:${local.aws_region}:${local.aws_account_id.homeprotection_stage}:parameter/nrg-nrgp-stage/${data.terraform_remote_state.nrgp_oam_stage.outputs.project_name}/*"
    ]
  }
}

####################
# Create Project specific IAM Policy for ECR deployments
####################
data "aws_iam_policy_document" "nrgp_hpwl_stage_ecr_deploy_policy" {
  version = "2012-10-17"

  statement {
    sid     = "ECRDeployActions"
    effect  = "Allow"
    actions = local.ecr_deploy_actions
    resources = [
      "arn:aws:ecr:${local.aws_region}:${local.aws_account_id.homeprotection_stage}:repository/*"
    ]
  }

  statement {
    sid     = "ECRAuthActions"
    effect  = "Allow"
    actions = local.ecr_auth_actions
    resources = [
      "*"
    ]
  }
}

####################
# Create Project specific IAM Policy for ECS deployments
####################
data "aws_iam_policy_document" "nrgp_hpwl_stage_ecs_manage_policy" {
  version = "2012-10-17"

  statement {
    sid     = "ECSManageActions"
    effect  = "Allow"
    actions = local.ecs_manage_access
    resources = [
      "arn:aws:ecs:${local.aws_region}:${local.aws_account_id.homeprotection_stage}:*"
    ]
  }
}

####################
# Create Project specific IAM Policy for Cognito deployments
####################
data "aws_iam_policy_document" "nrgp_hpwl_stage_cognito_deploy_policy" {
  version = "2012-10-17"

  statement {
    sid     = "CognitoDeployActions"
    effect  = "Allow"
    actions = local.cognito_deploy_actions
    resources = [
      "arn:aws:cognito-idp:${local.aws_region}:${local.aws_account_id.homeprotection_stage}:userpool/*"
    ]
  }
}

####################
# Create Project specific IAM Policy for CloudFront deployments
####################
data "aws_iam_policy_document" "nrgp_hpwl_stage_cloudfront_deploy_policy" {
  version = "2012-10-17"

  statement {
    sid     = "CloudFrontReadActions"
    effect  = "Allow"
    actions = local.cloudfront_read_actions
    resources = [
      "arn:aws:cloudfront::${local.aws_account_id.homeprotection_stage}:distribution/*"
    ]
  }

  statement {
    sid     = "CloudFrontWriteActions"
    effect  = "Allow"
    actions = local.cloudfront_write_actions
    resources = [
      "arn:aws:cloudfront::${local.aws_account_id.homeprotection_stage}:distribution/*"
    ]
  }
}

####################
# Create Project specific IAM Policy for assigning KMS keys during deployments
####################
data "aws_iam_policy_document" "nrgp_hpwl_stage_kms_deploy_policy" {
  version = "2012-10-17"

  statement {
    sid     = "KMSActions"
    effect  = "Allow"
    actions = local.kms_deployment_actions
    resources = [
      "arn:aws:kms:${local.aws_region}:${local.aws_account_id.homeprotection_stage}:key/*"
    ]
  }
}

####################
# Setup ADO Service Account for Stage Environment
####################
resource "aws_iam_user" "azure_devops_user_nrgp_hpwl_stage" {
  name = "svc-azure-devops-cloud-nrgp-hpwl-stage"
}

module "terraform_cloud_nrgp_hpwl_stage_role" {
  source = "./modules/cross-account-role"
  providers = {
    aws = aws.homeprotection_stage
  }

  role_name        = "svc-ado-nrgp-hpwl-deploy-stage"
  role_description = "Cross-account Role for Azure DevOps for NRG Protects HPWL Project"

  trusted_arns         = [aws_iam_user.azure_devops_user_nrgp_hpwl_stage.arn]
  policy_type          = local.policy_type
  managed_policy_names = local.environment_account_managed_policies
  inline_policies = {
    NRGP_HPWL_Stage_APIGateway_Deploy        = data.aws_iam_policy_document.nrgp_hpwl_stage_apigateway_roles_policy.json
    NRGP_HPWL_Stage_Lambda_Deploy            = data.aws_iam_policy_document.lambda_manage_base_policy.json
    NRGP_HPWL_Stage_S3_Deploy                = data.aws_iam_policy_document.nrgp_hpwl_stage_s3_deploy_policy.json
    NRGP_HPWL_Stage_SSMParameterStore_Deploy = data.aws_iam_policy_document.nrgp_hpwl_stage_ssm_parameter_store_roles_policy.json
    NRGP_HPWL_Stage_CloudFormation_Deploy    = data.aws_iam_policy_document.cloudformation_manage_base_policy.json
    NRGP_HPWL_Stage_CloudWatch_Events_Deploy = data.aws_iam_policy_document.cloudwatch_events_manage_base_policy.json
    NRGP_HPWL_Stage_EC2_Deploy               = data.aws_iam_policy_document.ec2_read_base_policy.json
    NRGP_HPWL_Stage_IamRoles_Read_Deploy     = data.aws_iam_policy_document.iam_roles_read_base_policy.json
    NRGP_HPWL_Stage_IamRoles_Attach_Deploy   = data.aws_iam_policy_document.iam_roles_attach_base_policy.json
    NRGP_HPWL_Stage_ECR_Deploy               = data.aws_iam_policy_document.nrgp_hpwl_stage_ecr_deploy_policy.json
    NRGP_HPWL_Stage_ECS_Deploy               = data.aws_iam_policy_document.nrgp_hpwl_stage_ecs_manage_policy.json
    NRGP_HPWL_Stage_CloudFront_Deploy        = data.aws_iam_policy_document.nrgp_hpwl_stage_cloudfront_deploy_policy.json
    NRGP_HPWL_Stage_Cognito_Deploy           = data.aws_iam_policy_document.nrgp_hpwl_stage_cognito_deploy_policy.json
    NRGP_HPWL_Stage_KMS_Deploy               = data.aws_iam_policy_document.nrgp_hpwl_stage_kms_deploy_policy.json
  }
}

resource "aws_iam_user_policy" "ado_nrgp_hpwl_stage_assume_role_policy" {
  user = aws_iam_user.azure_devops_user_nrgp_hpwl_stage.id
  name = "CrossAccountRoles"

  policy = <<-POLICY
    {
      "Version": "2012-10-17",
      "Statement": {
        "Effect": "Allow",
        "Action": "sts:AssumeRole",
        "Resource": [
          "${module.terraform_cloud_nrgp_hpwl_stage_role.role_arn}"
        ]
      }
    }
  POLICY
}
