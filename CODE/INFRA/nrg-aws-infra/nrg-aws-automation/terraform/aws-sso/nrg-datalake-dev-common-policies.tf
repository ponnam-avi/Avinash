##
# NOTE:
#       The ADO service account has a dependency on the NRG AWS Datalake Dev Terraform project. The AWS resources must be
#       created before we can reference those AWS resources via Terraform state and build AWS SSO policies.
##

####################
# Common policies for NRG Datalake Dev policies used in AWS SSO for Permission Sets
####################


####################
# Get Terraform State from nrg-datalake-dev Workspace
####################
data "terraform_remote_state" "nrg_datalake_dev" {
  backend = "remote"
  config = {
    organization = "nrg-digital"
    workspaces = {
      name = "nrg-datalake-dev"
    }
  }
}

data "aws_iam_policy_document" "nrg_datalake_dev_ec2_read_access" {
  version = "2012-10-17"

  statement {
    sid    = "EC2ReadAccess"
    effect = "Allow"
    actions = [
      "ec2:Describe*"
    ]
    resources = [
      "arn:aws:ec2:*:${local.aws_account_id.nrg_datalake_dev}:*"
    ]
  }
}

data "aws_iam_policy_document" "nrg_datalake_dev_ec2_manage_access" {
  version = "2012-10-17"

  statement {
    sid     = "EC2WriteAccess"
    effect  = "Allow"
    actions = local.ec2_manage_access
    resources = [
      "arn:aws:ec2:*:${local.aws_account_id.nrg_datalake_dev}:*"
    ]
  }
}

data "aws_iam_policy_document" "nrg_datalake_dev_iam_read_access" {
  version = "2012-10-17"

  statement {
    sid     = "IAMReadAccess"
    effect  = "Allow"
    actions = local.iam_read_access
    resources = [
      "arn:aws:iam:*:${local.aws_account_id.nrg_datalake_dev}:*"
    ]
  }
}

data "aws_iam_policy_document" "nrg_datalake_dev_s3_read_access" {
  version = "2012-10-17"

  statement {
    sid     = "S3ReadAccess"
    effect  = "Allow"
    actions = local.s3_read_access
    resources = [
      "arn:aws:s3:*:${local.aws_account_id.nrg_datalake_dev}:*"
    ]
  }
}

data "aws_iam_policy_document" "nrg_datalake_dev_s3_write_access" {
  version = "2012-10-17"

  statement {
    sid     = "S3WriteAccess"
    effect  = "Allow"
    actions = local.s3_write_access
    resources = [
      "arn:aws:s3:*:${local.aws_account_id.nrg_datalake_dev}:*"
    ]
  }
}

data "aws_iam_policy_document" "nrg_datalake_dev_logs_read_access" {
  version = "2012-10-17"

  statement {
    sid    = "LogsReadAccess"
    effect = "Allow"
    actions = concat(
      local.cloudwatch_full_access,
      local.cloudwatch_logs_full_access,
      local.cloudtrail_read_access
    )
    resources = [
      "arn:aws:cloudwatch:*:${local.aws_account_id.nrg_datalake_dev}:*",
      "arn:aws:logs:*:${local.aws_account_id.nrg_datalake_dev}:*",
      "arn:aws:cloudtrail:*:${local.aws_account_id.nrg_datalake_dev}:*"
    ]
  }
}

data "aws_iam_policy_document" "nrg_datalake_dev_secrets_read_access" {
  version = "2012-10-17"

  statement {
    sid     = "SecretsReadAccess"
    effect  = "Allow"
    actions = local.secretsmanager_read_access
    resources = [
      "arn:aws:secretsmanager:*:${local.aws_account_id.nrg_datalake_dev}:*"
    ]
  }
}

data "aws_iam_policy_document" "nrg_datalake_dev_cloudformation_read_access" {
  version = "2012-10-17"

  statement {
    sid     = "CloudFormationReadAccess"
    effect  = "Allow"
    actions = local.cloudformation_read_access
    resources = [
      "arn:aws:*:*:${local.aws_account_id.nrg_datalake_dev}:*"
    ]
  }
}

data "aws_iam_policy_document" "nrg_datalake_dev_aws_portal_read_access" {
  version = "2012-10-17"

  statement {
    sid     = "AWSPortalReadAccess"
    effect  = "Allow"
    actions = local.aws_portal_read_access
    resources = [
      "arn:aws:aws-portal:*:${local.aws_account_id.nrg_datalake_dev}:*"
    ]
  }
}

data "aws_iam_policy_document" "nrg_datalake_dev_cost_explorer_read_access" {
  version = "2012-10-17"

  statement {
    sid     = "CostExplorerReadAccess"
    effect  = "Allow"
    actions = local.cost_explorer_read_access
    resources = [
      "arn:aws:*:*:${local.aws_account_id.nrg_datalake_dev}:*"
    ]
  }
}


data "aws_iam_policy_document" "nrg_datalake_dev_lakeformation_read_access" {
  version = "2012-10-17"

  statement {
    sid     = "LakeFormationReadAccess"
    effect  = "Allow"
    actions = local.lakeformation_read_access
    resources = [
      "arn:aws:lakeformation:*:${local.aws_account_id.nrg_datalake_dev}:*"
    ]
  }
}

data "aws_iam_policy_document" "nrg_datalake_dev_parameter_store_read_access" {
  version = "2012-10-17"

  statement {
    sid     = "ParameterStoreReadAccess"
    effect  = "Allow"
    actions = local.ssm_read_access
    resources = [
      "arn:aws:ssm:*:${local.aws_account_id.nrg_datalake_dev}:*"
    ]
  }
}


data "aws_iam_policy_document" "nrg_datalake_dev_parameter_store_write_access" {
  version = "2012-10-17"

  statement {
    sid     = "ParameterStoreWriteAccess"
    effect  = "Allow"
    actions = local.ssm_write_access
    resources = [
      "arn:aws:ssm:*:${local.aws_account_id.nrg_datalake_dev}:*"
    ]
  }
}

data "aws_iam_policy_document" "nrg_datalake_dev_sns_read_access" {
  version = "2012-10-17"

  statement {
    sid     = "SNSReadAccess"
    effect  = "Allow"
    actions = local.sns_read_access
    resources = [
      "arn:aws:sns:*:${local.aws_account_id.nrg_datalake_dev}:*"
    ]
  }
}


data "aws_iam_policy_document" "nrg_datalake_dev_emr_read_access" {
  version = "2012-10-17"

  statement {
    sid     = "EMRReadAccess"
    effect  = "Allow"
    actions = local.elastic_map_reduce_read_access
    resources = [
      "arn:aws:elasticmapreduce:*:${local.aws_account_id.nrg_datalake_dev}:*"
    ]
  }
}

data "aws_iam_policy_document" "nrg_datalake_dev_service_catalog_read_access" {
  version = "2012-10-17"

  statement {
    sid     = "ServiceCatalogReadAccess"
    effect  = "Allow"
    actions = local.service_catalog_read_access
    resources = [
      "arn:aws:catalog:*:${local.aws_account_id.nrg_datalake_dev}:*",
      "arn:aws:servicecatalog:*:${local.aws_account_id.nrg_datalake_dev}:*"
    ]
  }
}


data "aws_iam_policy_document" "nrg_datalake_dev_service_catalog_manage_access" {
  version = "2012-10-17"

  statement {
    sid     = "ServiceCatalogManageAccess"
    effect  = "Allow"
    actions = local.service_catalog_manage_access
    resources = [
      "arn:aws:catalog:*:${local.aws_account_id.nrg_datalake_dev}:*",
      "arn:aws:servicecatalog:*:${local.aws_account_id.nrg_datalake_dev}:*"
    ]
  }
}

data "aws_iam_policy_document" "nrg_datalake_dev_emr_passrole_access" {
  version = "2012-10-17"

  statement {
    sid     = "EMRPassRole"
    effect  = "Allow"
    actions = local.iam_passroles_access
    resources = [
      data.terraform_remote_state.nrg_datalake_dev.outputs.role_arn_eda_emr_autoscaling_iam_role,
      data.terraform_remote_state.nrg_datalake_dev.outputs.role_arn_eda_emr_iam_role,
      data.terraform_remote_state.nrg_datalake_dev.outputs.role_arn_eda_emr_notebook_iam_role,
      data.terraform_remote_state.nrg_datalake_dev.outputs.role_arn_eda_step_function_iam_role,
      data.terraform_remote_state.nrg_datalake_dev.outputs.role_arn_eda_sc_emr_iam_role,
      data.terraform_remote_state.nrg_datalake_dev.outputs.role_arn_eda_sagemaker_iam_role,
      data.terraform_remote_state.nrg_datalake_dev.outputs.role_arn_eda_lambda_iam_role,
      data.terraform_remote_state.nrg_datalake_dev.outputs.role_arn_eda_glue_iam_role,
      data.terraform_remote_state.nrg_datalake_dev.outputs.role_arn_eda_ecs_iam_role,
      "arn:aws:iam::${local.aws_account_id.nrg_datalake_dev}:role/aws-service-role/elasticmapreduce.amazonaws.com/AWSServiceRoleForEMRCleanup"
    ]
  }
}
