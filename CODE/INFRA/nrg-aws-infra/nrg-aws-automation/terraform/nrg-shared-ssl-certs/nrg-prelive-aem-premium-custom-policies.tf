####################
# Custom Policy Documents for allowing access from NRG Prelive account for AEM Premuim Brands Project
####################

####################
# Create IAM Policy Document for Secrets Manager Resource Policy to allow NRG Prelive AEM Premium access
####################
data "aws_iam_policy_document" "nrg_prelive_aem_premium_secret_policy" {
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
        "arn:aws:sts::${local.aws_account_id.nrg_prod}:assumed-role/${data.terraform_remote_state.terraform_cloud_user_workspace.outputs.terraform_cloud_user_role_name}/${data.terraform_remote_state.terraform_cloud_user_workspace.outputs.terraform_cloud_user_name}"        
      ]
    }
  }
}

####################
# Create IAM Policy Document for AWS KMS policy to allow NRG Prelive AEM Premium access 
####################
data "aws_iam_policy_document" "nrg_prelive_aem_premium_kms_main_policy" {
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
    sid     = "NRGPreliveAEMPremiumAccess"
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
        "arn:aws:sts::${local.aws_account_id.nrg_prod}:assumed-role/${data.terraform_remote_state.terraform_cloud_user_workspace.outputs.terraform_cloud_user_role_name}/${data.terraform_remote_state.terraform_cloud_user_workspace.outputs.terraform_cloud_user_name}"
      ]
    }
  }
}
