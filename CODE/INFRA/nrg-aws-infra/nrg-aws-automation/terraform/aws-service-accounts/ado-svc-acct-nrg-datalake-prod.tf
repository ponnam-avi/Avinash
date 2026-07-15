####################
# NOTE:
#       The ADO service account has a dependency on the NRG Datalake Prod Terraform project. The AWS resources must be
#       created before we can reference those AWS resources via Terraform state and build AWS IAM policies.
####################

####################
# Get Terraform State from nrg-datalake-prod Workspace
####################
data "terraform_remote_state" "nrg_datalake_prod" {
  backend = "remote"
  config = {
    organization = "nrg-digital"
    workspaces = {
      name = "nrg-datalake-prod"
    }
  }
}

####################
# Get Terraform State from infrastructure-nrg-datalake-prod Workspace
####################
data "terraform_remote_state" "infrastructure_nrg_datalake_prod" {
  backend = "remote"
  config = {
    organization = "nrg-digital"
    workspaces = {
      name = "infrastructure-nrg-datalake-prod"
    }
  }
}

####################
# Create IAM Policy Document for s3 bucket access
####################
data "aws_iam_policy_document" "nrg_datalake_prod_s3_deploy_policy" {
  source_json = data.aws_iam_policy_document.s3_deploy_base_policy.json
  version     = "2012-10-17"

  statement {
    sid       = "S3ReadObject"
    effect    = "Allow"
    actions   = local.s3_read_object_actions
    resources = formatlist("%s/*", local.svc_acct_prod_all_buckets)
  }

  statement {
    sid       = "S3WriteObject"
    effect    = "Allow"
    actions   = local.s3_write_object_actions
    resources = formatlist("%s/*", local.svc_acct_prod_all_buckets)
  }

  statement {
    sid       = "S3ListBucket"
    effect    = "Allow"
    actions   = ["s3:ListBucket"]
    resources = local.svc_acct_prod_all_buckets
  }
}



data "aws_iam_policy_document" "nrg_datalake_prod_airflow_deploy_policy" {
  version = "2012-10-17"

  statement {
    sid    = "AirflowEC2S3Access"
    effect = "Allow"
    actions = [
      "airflow:*",
      "s3:ListBucketVersions",
      "s3:GetEncryptionConfiguration",
      "kms:Get*",
      "kms:Describe*",
      "kms:List*"
    ]
    resources = ["*"]

  }

  statement {
    sid    = "AirflowPassRole"
    effect = "Allow"
    actions = [
      "iam:GetRole",
      "iam:ListRoles",
      "iam:PassRole"
    ]
    resources = ["arn:aws:iam::558224281434:role/svc-nrg-datalake-eda-airflow-iam-role-prod"]
  }

  statement {
    sid       = "VE01"
    effect    = "Allow"
    actions   = ["iam:CreateServiceLinkedRole"]
    resources = ["arn:aws:iam::*:role/aws-service-role/airflow.amazonaws.com/AWSServiceRoleForAmazonMWAA"]
  }

  statement {
    sid    = "VE02"
    effect = "Allow"
    actions = ["ec2:AuthorizeSecurityGroupIngress",
    "ec2:CreateSecurityGroup"]
    resources = ["arn:aws:ec2:*:*:security-group/airflow-security-group-*"]
  }

  statement {
    sid    = "VE03"
    effect = "Allow"
    actions = ["iam:AttachRolePolicy",
    "iam:CreateRole"]
    resources = ["arn:aws:iam::558224281434:role/service-role/AmazonMWAA*"]
  }

  statement {
    sid     = "VE04"
    effect  = "Allow"
    actions = ["ec2:CreateNetworkInterface"]
    resources = ["arn:aws:ec2:*:*:subnet/*",
    "arn:aws:ec2:*:*:network-interface/*"]
  }

  statement {
    sid     = "VE05"
    effect  = "Allow"
    actions = ["ec2:CreateVpcEndpoint"]
    resources = ["arn:aws:ec2:*:*:vpc-endpoint/*",
      "arn:aws:ec2:*:*:vpc/*",
      "arn:aws:ec2:*:*:subnet/*",
    "arn:aws:ec2:*:*:security-group/*"]
  }

  statement {
    sid       = "VE06"
    effect    = "Allow"
    actions   = ["iam:PassRole"]
    resources = ["*"]
    condition {
      test     = "StringLike"
      variable = "iam:PassedToService"
      values = [
        "airflow.amazonaws.com"
      ]
    }
  }
}

data "aws_iam_policy_document" "nrg_datalake_prod_airflow_deploy_api_policy" {
  version = "2012-10-17"

  statement {
    sid    = "APIGW"
    effect = "Allow"
    actions = concat(
      local.apigateway_put_access, 
      local.apigateway_manage_webacl_actions
      )
    resources = ["*"]

  }

  statement {
    sid     = "WAF"
    effect  = "Allow"
    actions = local.waf_webacl_manage_actions
    resources = ["*"]
  }

}



data "aws_iam_policy_document" "nrg_datalake_prod_emr_pass_role_deploy_policy" {
  version = "2012-10-17"

  statement {
    sid    = "EMRPassRole"
    effect = "Allow"
    actions = [
      "iam:PassRole",
      "iam:GetRole",
      "iam:ListRoles"
    ]
    resources = [
      data.terraform_remote_state.nrg_datalake_prod.outputs.role_arn_eda_step_function_iam_role,
      data.terraform_remote_state.nrg_datalake_prod.outputs.role_arn_eda_sc_emr_iam_role,
      data.terraform_remote_state.nrg_datalake_prod.outputs.role_arn_eda_sagemaker_iam_role,
      data.terraform_remote_state.nrg_datalake_prod.outputs.role_arn_eda_lambda_iam_role,
      data.terraform_remote_state.nrg_datalake_prod.outputs.role_arn_eda_glue_iam_role,
      data.terraform_remote_state.nrg_datalake_prod.outputs.role_arn_eda_cloudwatch_events_triggers_iam_role,
      data.terraform_remote_state.nrg_datalake_prod.outputs.role_arn_eda_dms_s3_endpoint_iam_role,
      data.terraform_remote_state.nrg_datalake_prod.outputs.role_arn_eda_firehose_iam_role
    ]
  }
}

####################
# Setup ADO Service Account for Prod Environment
####################
resource "aws_iam_user" "azure_devops_user_nrg_datalake_prod" {
  name = "svc-azure-devops-cloud-nrg-datalake-prod"
}

module "terraform_cloud_nrg_datalake_prod_role" {
  source = "./modules/cross-account-role"
  providers = {
    aws = aws.nrg_datalake_prod
  }

  role_name        = "svc-ado-nrg-datalake-deploy-prod"
  role_description = "Cross-account Role for Azure DevOps for NRG Datalake Prod Environment"

  trusted_arns         = [aws_iam_user.azure_devops_user_nrg_datalake_prod.arn]
  policy_type          = local.policy_type
  managed_policy_names = ["AmazonKinesisFirehoseFullAccess", "AmazonKinesisFullAccess"]
  inline_policies = {
    NRG_Datalake_Prod_S3_Deploy                       = data.aws_iam_policy_document.nrg_datalake_prod_s3_deploy_policy.json
    NRG_Datalake_Prod_Airflow_Deploy                  = data.aws_iam_policy_document.nrg_datalake_prod_airflow_deploy_policy.json
    NRG_Datalake_Prod_EMRPassRole_Deploy              = data.aws_iam_policy_document.nrg_datalake_prod_emr_pass_role_deploy_policy.json
    NRG_Datalake_Prod_Other_Svcs_FullAccess_Deploy    = data.aws_iam_policy_document.nrg_datalake_common_other_svcs_full_access.json
    NRG_Datalake_Prod_Other_Svcs_LimitedAccess_Deploy = data.aws_iam_policy_document.nrg_datalake_common_other_svcs_limited_access.json
    NRG_Datalake_Prod_API_Access_Deploy               = data.aws_iam_policy_document.nrg_datalake_prod_airflow_deploy_api_policy.json
  }
}

resource "aws_iam_user_policy" "ado_nrg_datalake_prod_assume_role_policy" {
  user = aws_iam_user.azure_devops_user_nrg_datalake_prod.id
  name = "CrossAccountRoles"

  policy = <<-POLICY
    {
      "Version": "2012-10-17",
      "Statement": {
        "Effect": "Allow",
        "Action": "sts:AssumeRole",
        "Resource": [
          "${module.terraform_cloud_nrg_datalake_prod_role.role_arn}"
        ]
      }
    }
  POLICY
}
