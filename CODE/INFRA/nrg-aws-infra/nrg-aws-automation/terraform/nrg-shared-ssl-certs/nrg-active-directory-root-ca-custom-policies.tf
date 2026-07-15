####################
# Custom Policy Documenst for allowing access to read NRG Active Directory RootCA
#
# Adding access for NRG AEM Dev/Stage/Prod
#
####################
data "aws_iam_policy_document" "nrg_ad_root_ca_secret_policy" {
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
        "arn:aws:sts::${local.aws_account_id.nrg_stage}:assumed-role/${data.terraform_remote_state.terraform_cloud_user_workspace.outputs.terraform_cloud_user_role_name}/${data.terraform_remote_state.terraform_cloud_user_workspace.outputs.terraform_cloud_user_name}",
        "arn:aws:sts::${local.aws_account_id.nrg_prod}:assumed-role/${data.terraform_remote_state.terraform_cloud_user_workspace.outputs.terraform_cloud_user_role_name}/${data.terraform_remote_state.terraform_cloud_user_workspace.outputs.terraform_cloud_user_name}",
        "arn:aws:sts::${local.aws_account_id.nrg_shared_tooling_dev}:assumed-role/${data.terraform_remote_state.terraform_cloud_user_workspace.outputs.terraform_TFC_dev_role_name}/${data.terraform_remote_state.terraform_cloud_user_workspace.outputs.terraform_cloud_user_name}",
        "arn:aws:sts::${local.aws_account_id.nrg_shared_tooling_prod}:assumed-role/${data.terraform_remote_state.terraform_cloud_user_workspace.outputs.terraform_TFC_prod_role_name}/${data.terraform_remote_state.terraform_cloud_user_workspace.outputs.terraform_cloud_user_name}"
      ]
    }
  }
}

####################
# Create IAM Policy Document for AWS KMS policy to allow access to decrypt RootCA secret
#
# Adding access for NRG AEM Dev/Stage/Prod
#
####################
data "aws_iam_policy_document" "nrg_ad_root_ca_kms_main_policy" {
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
    sid     = "NRGAEMAccess"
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
        "arn:aws:sts::${local.aws_account_id.nrg_sandbox}:assumed-role/${data.terraform_remote_state.terraform_cloud_user_workspace.outputs.terraform_cloud_user_role_name}/${data.terraform_remote_state.terraform_cloud_user_workspace.outputs.terraform_cloud_user_name}",
        "arn:aws:sts::${local.aws_account_id.nrg_dev}:assumed-role/${data.terraform_remote_state.terraform_cloud_user_workspace.outputs.terraform_cloud_user_role_name}/${data.terraform_remote_state.terraform_cloud_user_workspace.outputs.terraform_cloud_user_name}",
        "arn:aws:sts::${local.aws_account_id.nrg_stage}:assumed-role/${data.terraform_remote_state.terraform_cloud_user_workspace.outputs.terraform_cloud_user_role_name}/${data.terraform_remote_state.terraform_cloud_user_workspace.outputs.terraform_cloud_user_name}",
        "arn:aws:sts::${local.aws_account_id.nrg_prod}:assumed-role/${data.terraform_remote_state.terraform_cloud_user_workspace.outputs.terraform_cloud_user_role_name}/${data.terraform_remote_state.terraform_cloud_user_workspace.outputs.terraform_cloud_user_name}",
        "arn:aws:sts::${local.aws_account_id.nrg_shared_tooling_dev}:assumed-role/${data.terraform_remote_state.terraform_cloud_user_workspace.outputs.terraform_TFC_dev_role_name}/${data.terraform_remote_state.terraform_cloud_user_workspace.outputs.terraform_cloud_user_name}",
        "arn:aws:sts::${local.aws_account_id.nrg_shared_tooling_prod}:assumed-role/${data.terraform_remote_state.terraform_cloud_user_workspace.outputs.terraform_TFC_prod_role_name}/${data.terraform_remote_state.terraform_cloud_user_workspace.outputs.terraform_cloud_user_name}"
      ]
    }
  }
}
