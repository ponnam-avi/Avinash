####################
# NOTE:
#       The ADO service account has a dependency on the NRG business_oam prod Terraform project. The AWS resources must be
#       created before we can reference those AWS resources via Terraform state and build AWS IAM policies.
####################

####################
# Get Terraform State from nrg-business_oam-dev Workspace
####################
data "terraform_remote_state" "nrg_business_oam_workspace_dev" {
  backend = "remote"
  config = {
    organization = "nrg-digital"
    workspaces = {
      name = "nrg-business-oam-dev"
    }
  }
}

####################
# Get Terraform State from infrastructure-nrg-api-dev Workspace
####################
data "terraform_remote_state" "nrg_infrastructure_workspace_business_oam_dev" {
  backend = "remote"
  config = {
    organization = "nrg-digital"
    workspaces = {
      name = "infrastructure-nrg-business-oam-dev"
    }
  }
}

####################
# Create Project specific IAM Policy for s3 SAM buckets
####################
data "aws_iam_policy_document" "nrg_business_oam_dev_business_oam_s3_deploy_policy" {
  source_json = data.aws_iam_policy_document.s3_deploy_base_policy.json
  version     = "2012-10-17"

  statement {
    sid     = "S3ReadObject"
    effect  = "Allow"
    actions = local.s3_read_object_actions
    resources = [
      "arn:aws:s3:::${data.terraform_remote_state.nrg_business_oam_workspace_dev.outputs.sam_bucket}/${data.terraform_remote_state.nrg_business_oam_workspace_dev.outputs.project_name}/*"
    ]
  }

  statement {
    sid     = "S3WriteObject"
    effect  = "Allow"
    actions = local.s3_write_object_actions
    resources = [
      "arn:aws:s3:::${data.terraform_remote_state.nrg_business_oam_workspace_dev.outputs.sam_bucket}/${data.terraform_remote_state.nrg_business_oam_workspace_dev.outputs.project_name}/*"
    ]
  }

  statement {
    sid     = "S3ListBucket"
    effect  = "Allow"
    actions = ["s3:ListBucket"]
    resources = [
      "arn:aws:s3:::${data.terraform_remote_state.nrg_business_oam_workspace_dev.outputs.sam_bucket}/${data.terraform_remote_state.nrg_business_oam_workspace_dev.outputs.project_name}/*"
    ]
  }

  statement {
    sid     = "S3PutObject"
    effect  = "Allow"
    actions = local.s3_write_object_actions
    resources = [
      "arn:aws:s3:::${data.terraform_remote_state.nrg_business_oam_workspace_dev.outputs.sam_bucket}/${data.terraform_remote_state.nrg_business_oam_workspace_dev.outputs.project_name}/*"
    ]
  }
}

data "aws_iam_policy_document" "nrg_dev_business_oam_dynamodb_roles_policy" {
  version = "2012-10-17"

  statement {
    sid     = "DynamoDBReadRoles"
    effect  = "Allow"
    actions = local.dynamodb_read_actions
    resources = [
      "arn:aws:dynamodb:${local.aws_region}:${local.aws_account_id.nrg_business_oam_dev}:table/Broker*"
    ]
  }

  statement {
    sid     = "DynamoDBWriteRoles"
    effect  = "Allow"
    actions = local.dynamodb_write_actions
    resources = [
      "arn:aws:dynamodb:${local.aws_region}:${local.aws_account_id.nrg_business_oam_dev}:table/Broker*"
    ]
  }

  statement {
    sid     = "DynamoDBManageRoles"
    effect  = "Allow"
    actions = local.dynamodb_manage_actions
    resources = [
      "arn:aws:dynamodb:${local.aws_region}:${local.aws_account_id.nrg_business_oam_dev}:table/Broker*"
    ]
  }
}

####################
# Create Project specific IAM Policy for Parameter Store
####################
data "aws_iam_policy_document" "nrg_dev_business_oam_ssm_parameter_store_roles_policy" {
  version = "2012-10-17"

  statement {
    sid     = "SSMParameterStoreReadRoles"
    effect  = "Allow"
    actions = local.ssm_parameterstore_read_actions
    resources = [
      "arn:aws:ssm:${local.aws_region}:${local.aws_account_id.nrg_business_oam_dev}:parameter/nrg-business-oam-dev/${data.terraform_remote_state.nrg_business_oam_workspace_dev.outputs.project_name}/*"
    ]
  }

  statement {
    sid     = "SSMParameterStoreManageRoles"
    effect  = "Allow"
    actions = local.ssm_parameterstore_manage_actions
    resources = [
      "arn:aws:ssm:${local.aws_region}:${local.aws_account_id.nrg_business_oam_dev}:parameter/nrg-business-oam-dev/${data.terraform_remote_state.nrg_business_oam_workspace_dev.outputs.project_name}/*"
    ]
  }
}

####################
# Create Project specific IAM Policy for Setting WAFACL on API Gateway
####################
data "aws_iam_policy_document" "nrg_dev_business_oam_waf_deploy_policy" {
  version = "2012-10-17"

  statement {
    sid     = "ListWebACLs"
    effect  = "Allow"
    actions = local.waf_webacl_list_actions
    resources = [
      "arn:aws:wafv2:${local.aws_region}:${local.aws_account_id.nrg_business_oam_dev}:regional/webacl/*"
    ]
  }

  statement {
    sid     = "ManageWAFWebACL"
    effect  = "Allow"
    actions = local.waf_webacl_manage_actions
    resources = [
      data.terraform_remote_state.nrg_business_oam_workspace_dev.outputs.waf_acl_arn_api_gw
    ]
  }
}

data "aws_iam_policy_document" "nrg_dev_business_oam_cloudfront_roles_policy" {
  version = "2012-10-17"

  statement {
    sid     = "CloudFrontReadRoles"
    effect  = "Allow"
    actions = local.cloudfront_read_actions
    resources = [
      "arn:aws:cloudfront::${local.aws_account_id.nrg_business_oam_dev}:distribution/*"
    ]
  }

  statement {
    sid     = "CloudFrontWriteRoles"
    effect  = "Allow"
    actions = local.cloudfront_write_actions
    resources = [
      "arn:aws:cloudfront::${local.aws_account_id.nrg_business_oam_dev}:distribution/*"
    ]
  }
}

####################
# Create Project specific IAM Policy for assuming Renew home role
####################
data "aws_iam_policy_document" "renew_home_assume_role" {
  version = "2012-10-17"

  statement {
    effect = "Allow"

    actions = [
      "sts:AssumeRole"
    ]

    resources = [
      "arn:aws:iam::851725655140:role/nrg-enrollment-data-bucket-writer-preprod-5ff15a"
    ]
  }
}

####################
# Setup ADO Service Account for prod Environment
####################
resource "aws_iam_user" "azure_devops_user_nrg_business_oam_dev" {
  name = "svc-azure-devops-cloud-nrg-business-oam-dev"
}

module "terraform_cloud_nrg_business_oam_dev_role" {
  source = "./modules/cross-account-role"
  providers = {
    aws = aws.nrg_business_oam_dev
  }

  role_name        = "svc-ado-nrg-business-oam-deploy-dev"
  role_description = "Cross-account Role for Azure DevOps for NRG prod Environment"

  trusted_arns         = [aws_iam_user.azure_devops_user_nrg_business_oam_dev.arn]
  policy_type          = local.policy_type
  managed_policy_names = local.environment_account_managed_policies
  inline_policies = {
    NRG_business_oam_dev_DynamoDB_Deploy               = data.aws_iam_policy_document.nrg_dev_business_oam_dynamodb_roles_policy.json
    NRG_business_oam_dev_APIGateway_Deploy             = data.aws_iam_policy_document.apigateway_manage_base_policy.json
    NRG_business_oam_dev_S3_Deploy                     = data.aws_iam_policy_document.s3_deploy_base_policy_business_oam.json
    NRG_business_oam_dev_WAF_Deploy                    = data.aws_iam_policy_document.nrg_dev_business_oam_waf_deploy_policy.json
    NRG_business_oam_dev_CloudFront_Deploy             = data.aws_iam_policy_document.nrg_dev_business_oam_cloudfront_roles_policy.json
    NRG_business_oam_dev_SSMParameterStore_Deploy      = data.aws_iam_policy_document.nrg_dev_business_oam_ssm_parameter_store_roles_policy.json
    NRG_business_oam_dev_CloudFormation_Deploy         = data.aws_iam_policy_document.cloudformation_manage_base_policy.json
    NRG_business_oam_dev_CloudWatch_Events_Deploy      = data.aws_iam_policy_document.cloudwatch_events_manage_base_policy.json
    NRG_business_oam_dev_ec2_Deploy                    = data.aws_iam_policy_document.ec2_read_base_policy.json
    NRG_business_oam_dev_IamRoles_Read_Deploy          = data.aws_iam_policy_document.iam_roles_read_base_policy.json
    NRG_business_oam_dev_Lambda_Deploy                 = data.aws_iam_policy_document.lambda_manage_base_policy.json
    NRG_business_oam_dev_SNS_Deploy                    = data.aws_iam_policy_document.sns_manage_base_policy.json
    NRG_business_oam_dev_SQS_Deploy                    = data.aws_iam_policy_document.sqs_manage_base_policy.json
    NRG_business_oam_dev_CloudWatch_Alarms_Deploy      = data.aws_iam_policy_document.cloudwatch_alarms_manage_base_policy.json
    NRG_business_oam_dev_CloudWatchQueries_Deploy      = data.aws_iam_policy_document.cloudwatch_queries_manage_base_policy.json
    NRG_business_oam_dev_CloudWatchLogs_Filters_Deploy = data.aws_iam_policy_document.cloudwatch_logs_filters_manage_base_policy.json
    NRG_business_oam_dev_Renew_home_Assume_role        = data.aws_iam_policy_document.renew_home_assume_role.json
  }
}

resource "aws_iam_user_policy" "ado_api_dev_business_oam_assume_role_policy" {
  user = aws_iam_user.azure_devops_user_nrg_business_oam_dev.id
  name = "CrossAccountRoles"

  policy = <<-POLICY
    {
      "Version": "2012-10-17",
      "Statement": {
        "Effect": "Allow",
        "Action": "sts:AssumeRole",
        "Resource": [
          "${module.terraform_cloud_nrg_business_oam_dev_role.role_arn}",
          "arn:aws:iam::851725655140:role/nrg-enrollment-data-bucket-writer-preprod-5ff15a"
        ]
      }
    }
  POLICY
}