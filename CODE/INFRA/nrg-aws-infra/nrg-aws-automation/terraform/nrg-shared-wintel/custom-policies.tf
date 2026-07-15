####################
# Create IAM Policy Document for ec2 Instances to Write Logs to CloudWatch
####################
data "aws_iam_policy_document" "nrg_shared_wintel_ec2_cloudwatch_access" {
  version = "2012-10-17"

  statement {
    sid     = "ec2CloudWatchAccess"
    effect  = "Allow"
    actions = local.cloudwatch_log_write_actions
    resources = [
      "*"
    ]
  }
}

####################
# Create IAM Policy Document for Secrets Manager Resource Policy
#
# Note: Accounts that need access to read the AWS AD Service Account and AWS AD FSx Service Account Secrets are added here
#
####################
data "aws_iam_policy_document" "nrg_shared_wintel_shared_secret_policy" {
  version = "2012-10-17"

  statement {
    sid     = "SharedSecretAccess"
    effect  = "Allow"
    actions = ["secretsmanager:GetSecretValue"]
    resources = [
      "*"
    ]
    principals {
      type = "AWS"
      identifiers = [
        module.nrg_shared_wintel_ec2_iam_role_prod.role_arn
        //data.terraform_remote_state.nrg_sitecore_dev_workspace.outputs.ec2_iam_role,
        //data.terraform_remote_state.nrg_sitecore_prod_workspace.outputs.ec2_iam_role
        //data.terraform_remote_state.nrg_sitecore_stage_workspace.outputs.ec2_iam_role
      ]
    }
  }

  statement {
    sid    = "TerraformCloudUserAccess"
    effect = "Allow"
    actions = [
      "secretsmanager:DescribeSecret",
      "secretsmanager:GetResourcePolicy",
      "secretsmanager:GetSecretValue"
    ]
    resources = [
      "*"
    ]
    principals {
      type = "AWS"
      identifiers = [
        "arn:aws:sts::${local.aws_account_id.nrg_ccoe_govenance}:assumed-role/${data.terraform_remote_state.terraform_cloud_user_workspace.outputs.terraform_TFC_role_name}/${data.terraform_remote_state.terraform_cloud_user_workspace.outputs.terraform_cloud_user_name}",
        "arn:aws:sts::${local.aws_account_id.nrg_sandbox}:assumed-role/${data.terraform_remote_state.terraform_cloud_user_workspace.outputs.terraform_cloud_user_role_name}/${data.terraform_remote_state.terraform_cloud_user_workspace.outputs.terraform_cloud_user_name}",
        "arn:aws:sts::${local.aws_account_id.nrg_dev}:assumed-role/${data.terraform_remote_state.terraform_cloud_user_workspace.outputs.terraform_cloud_user_role_name}/${data.terraform_remote_state.terraform_cloud_user_workspace.outputs.terraform_cloud_user_name}",
        "arn:aws:sts::${local.aws_account_id.nrg_prod}:assumed-role/${data.terraform_remote_state.terraform_cloud_user_workspace.outputs.terraform_cloud_user_role_name}/${data.terraform_remote_state.terraform_cloud_user_workspace.outputs.terraform_cloud_user_name}",
        "arn:aws:sts::${local.aws_account_id.nrg_stage}:assumed-role/${data.terraform_remote_state.terraform_cloud_user_workspace.outputs.terraform_cloud_user_role_name}/${data.terraform_remote_state.terraform_cloud_user_workspace.outputs.terraform_cloud_user_name}",
        "arn:aws:sts::${local.aws_account_id.nrg_shared_tooling_dev}:assumed-role/${data.terraform_remote_state.terraform_cloud_user_workspace.outputs.terraform_TFC_dev_role_name}/${data.terraform_remote_state.terraform_cloud_user_workspace.outputs.terraform_cloud_user_name}",
        "arn:aws:sts::${local.aws_account_id.nrg_shared_tooling_prod}:assumed-role/${data.terraform_remote_state.terraform_cloud_user_workspace.outputs.terraform_TFC_prod_role_name}/${data.terraform_remote_state.terraform_cloud_user_workspace.outputs.terraform_cloud_user_name}"
      ]
    }
  }
}

####################
# Create IAM Policy Document for Secrets Manager Resource Policy for ADO PAT Token
#
# Note: Accounts that need access to read the NRG DItital IT ADO PAT Token Secrets are added here
#
####################
data "aws_iam_policy_document" "nrg_shared_wintel_ado_pat_token_shared_secret_policy" {
  version = "2012-10-17"

  statement {
    sid    = "TerraformCloudUserAccess"
    effect = "Allow"
    actions = [
      "secretsmanager:DescribeSecret",
      "secretsmanager:GetResourcePolicy",
      "secretsmanager:GetSecretValue"
    ]
    resources = [
      "*"
    ]
    principals {
      type = "AWS"
      identifiers = [
        "arn:aws:sts::${local.aws_account_id.nrg_sandbox}:assumed-role/${data.terraform_remote_state.terraform_cloud_user_workspace.outputs.terraform_cloud_user_role_name}/${data.terraform_remote_state.terraform_cloud_user_workspace.outputs.terraform_cloud_user_name}",
        "arn:aws:sts::${local.aws_account_id.nrg_dev}:assumed-role/${data.terraform_remote_state.terraform_cloud_user_workspace.outputs.terraform_cloud_user_role_name}/${data.terraform_remote_state.terraform_cloud_user_workspace.outputs.terraform_cloud_user_name}",
        "arn:aws:sts::${local.aws_account_id.nrg_prod}:assumed-role/${data.terraform_remote_state.terraform_cloud_user_workspace.outputs.terraform_cloud_user_role_name}/${data.terraform_remote_state.terraform_cloud_user_workspace.outputs.terraform_cloud_user_name}",
        "arn:aws:sts::${local.aws_account_id.nrg_stage}:assumed-role/${data.terraform_remote_state.terraform_cloud_user_workspace.outputs.terraform_cloud_user_role_name}/${data.terraform_remote_state.terraform_cloud_user_workspace.outputs.terraform_cloud_user_name}",
        "arn:aws:sts::${local.aws_account_id.nrg_shared_tooling_dev}:assumed-role/${data.terraform_remote_state.terraform_cloud_user_workspace.outputs.terraform_TFC_dev_role_name}/${data.terraform_remote_state.terraform_cloud_user_workspace.outputs.terraform_cloud_user_name}",
        "arn:aws:sts::${local.aws_account_id.nrg_shared_tooling_prod}:assumed-role/${data.terraform_remote_state.terraform_cloud_user_workspace.outputs.terraform_TFC_prod_role_name}/${data.terraform_remote_state.terraform_cloud_user_workspace.outputs.terraform_cloud_user_name}"
      ]
    }
  }
}

####################
# Create IAM Policy Document for Secrets Manager Resource Policy for ADO PAT Token
#
# Note: Accounts that need access to read the AWS AD LDAP Service Account are added here
#
####################
data "aws_iam_policy_document" "nrg_shared_wintel_ad_ldap_svc_accout_shared_secret_policy" {
  version = "2012-10-17"

  statement {
    sid    = "TerraformCloudUserAccess"
    effect = "Allow"
    actions = [
      "secretsmanager:DescribeSecret",
      "secretsmanager:GetResourcePolicy",
      "secretsmanager:GetSecretValue"
    ]
    resources = [
      "*"
    ]
    principals {
      type = "AWS"
      identifiers = [
        "arn:aws:sts::${local.aws_account_id.nrg_sandbox}:assumed-role/${data.terraform_remote_state.terraform_cloud_user_workspace.outputs.terraform_cloud_user_role_name}/${data.terraform_remote_state.terraform_cloud_user_workspace.outputs.terraform_cloud_user_name}",
        "arn:aws:sts::${local.aws_account_id.nrg_dev}:assumed-role/${data.terraform_remote_state.terraform_cloud_user_workspace.outputs.terraform_cloud_user_role_name}/${data.terraform_remote_state.terraform_cloud_user_workspace.outputs.terraform_cloud_user_name}",
        "arn:aws:sts::${local.aws_account_id.nrg_prod}:assumed-role/${data.terraform_remote_state.terraform_cloud_user_workspace.outputs.terraform_cloud_user_role_name}/${data.terraform_remote_state.terraform_cloud_user_workspace.outputs.terraform_cloud_user_name}",
        "arn:aws:sts::${local.aws_account_id.nrg_stage}:assumed-role/${data.terraform_remote_state.terraform_cloud_user_workspace.outputs.terraform_cloud_user_role_name}/${data.terraform_remote_state.terraform_cloud_user_workspace.outputs.terraform_cloud_user_name}",
        "arn:aws:sts::${local.aws_account_id.nrg_shared_tooling_dev}:assumed-role/${data.terraform_remote_state.terraform_cloud_user_workspace.outputs.terraform_TFC_dev_role_name}/${data.terraform_remote_state.terraform_cloud_user_workspace.outputs.terraform_cloud_user_name}",
        "arn:aws:sts::${local.aws_account_id.nrg_shared_tooling_prod}:assumed-role/${data.terraform_remote_state.terraform_cloud_user_workspace.outputs.terraform_TFC_prod_role_name}/${data.terraform_remote_state.terraform_cloud_user_workspace.outputs.terraform_cloud_user_name}"
      ]
    }
  }
}

####################
# Create IAM Policy Document for AWS KMS policy to allow KMS IAM policies
#
# Note: Accounts that need access to read the AWS AD Service Account and AWS FSx AD Service Account Secrets are added here in order to decrypt the secret with the shared CMK
#
####################
data "aws_iam_policy_document" "nrg_shared_wintel_kms_main_policy" {
  version = "2012-10-17"

  statement {
    sid     = "KMSRoot"
    effect  = "Allow"
    actions = local.kms_full_access
    resources = [
      "*"
    ]
    principals {
      type = "AWS"
      identifiers = [
        "arn:aws:iam::${local.aws_account_id.shared_network}:root"
      ]
    }
  }

  statement {
    sid     = "AllowSharedAccountAccess"
    effect  = "Allow"
    actions = ["kms:Decrypt"]
    resources = [
      "*"
    ]
    condition {
      test     = "StringEquals"
      variable = "kms:ViaService"
      values = [
        "secretsmanager.${local.aws_region}.amazonaws.com"
      ]
    }
    principals {
      type = "AWS"
      identifiers = [
        "arn:aws:sts::${local.aws_account_id.nrg_ccoe_govenance}:assumed-role/${data.terraform_remote_state.terraform_cloud_user_workspace.outputs.terraform_TFC_role_name}/${data.terraform_remote_state.terraform_cloud_user_workspace.outputs.terraform_cloud_user_name}",
        "arn:aws:sts::${local.aws_account_id.nrg_sandbox}:assumed-role/${data.terraform_remote_state.terraform_cloud_user_workspace.outputs.terraform_cloud_user_role_name}/${data.terraform_remote_state.terraform_cloud_user_workspace.outputs.terraform_cloud_user_name}",
        "arn:aws:sts::${local.aws_account_id.nrg_dev}:assumed-role/${data.terraform_remote_state.terraform_cloud_user_workspace.outputs.terraform_cloud_user_role_name}/${data.terraform_remote_state.terraform_cloud_user_workspace.outputs.terraform_cloud_user_name}",
        "arn:aws:sts::${local.aws_account_id.nrg_prod}:assumed-role/${data.terraform_remote_state.terraform_cloud_user_workspace.outputs.terraform_cloud_user_role_name}/${data.terraform_remote_state.terraform_cloud_user_workspace.outputs.terraform_cloud_user_name}",
        "arn:aws:sts::${local.aws_account_id.nrg_stage}:assumed-role/${data.terraform_remote_state.terraform_cloud_user_workspace.outputs.terraform_cloud_user_role_name}/${data.terraform_remote_state.terraform_cloud_user_workspace.outputs.terraform_cloud_user_name}",
        "arn:aws:sts::${local.aws_account_id.nrg_shared_tooling_dev}:assumed-role/${data.terraform_remote_state.terraform_cloud_user_workspace.outputs.terraform_TFC_dev_role_name}/${data.terraform_remote_state.terraform_cloud_user_workspace.outputs.terraform_cloud_user_name}",
        "arn:aws:sts::${local.aws_account_id.nrg_shared_tooling_prod}:assumed-role/${data.terraform_remote_state.terraform_cloud_user_workspace.outputs.terraform_TFC_prod_role_name}/${data.terraform_remote_state.terraform_cloud_user_workspace.outputs.terraform_cloud_user_name}",
        module.nrg_shared_wintel_ec2_iam_role_prod.role_arn
        //data.terraform_remote_state.nrg_sitecore_dev_workspace.outputs.ec2_iam_role,
        //data.terraform_remote_state.nrg_sitecore_prod_workspace.outputs.ec2_iam_role
        //data.terraform_remote_state.nrg_sitecore_stage_workspace.outputs.ec2_iam_role
      ]
    }
  }
}

####################
# Create IAM Policy Document for Accessing Secrets Manager
####################
data "aws_iam_policy_document" "nrg_shared_wintel_shared_secret_access" {
  version = "2012-10-17"

  statement {
    sid     = "AllowGetSecret"
    effect  = "Allow"
    actions = ["secretsmanager:GetSecretValue"]
    resources = [
      aws_secretsmanager_secret.aws_ad_svc_acct_secret.arn
    ]
  }
}

####################
# Create IAM Policy Document for Accessing AWS KMS Key
####################
data "aws_iam_policy_document" "nrg_shared_wintel_kms_main_access" {
  version = "2012-10-17"

  statement {
    sid     = "AllowKMSDecrypt"
    effect  = "Allow"
    actions = ["kms:Decrypt"]
    resources = [
      aws_kms_key.nrg_wintel_kms_key.arn
    ]
  }
}

####################
# Create IAM Policy Document for Accessing ec2
####################
data "aws_iam_policy_document" "nrg_shared_wintel_ec2_access" {
  version = "2012-10-17"

  statement {
    sid     = "AllowEC2Read"
    effect  = "Allow"
    actions = local.ec2_read_actions
    resources = [
      "*"
    ]
  }
}
