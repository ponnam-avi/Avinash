####################
# Custom Policy Documenst for allowing access from Datalake DataMarketplace Prod
####################

####################
# Create IAM Policy Document for Secrets Manager Resource Policy to allow Datalake DataMarketplace Prod access
####################
data "aws_iam_policy_document" "nrg_datalake_prod_data_marketplace_secret_policy" {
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
        "arn:aws:sts::${local.aws_account_id.nrg_datalake_prod}:assumed-role/${data.terraform_remote_state.terraform_cloud_user_workspace.outputs.terraform_TFC_role_name}/${data.terraform_remote_state.terraform_cloud_user_workspace.outputs.terraform_cloud_user_name}"
      ]
    }
  }
}

####################
# Create IAM Policy Document for AWS KMS policy to allow Datalake DataMarketplace Prod access
####################
data "aws_iam_policy_document" "nrg_datalake_prod_data_marketplace_kms_main_policy" {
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
    sid     = "NRGDatalakeProdDataMarketplaceAccess"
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
        "arn:aws:sts::${local.aws_account_id.nrg_datalake_prod}:assumed-role/${data.terraform_remote_state.terraform_cloud_user_workspace.outputs.terraform_TFC_role_name}/${data.terraform_remote_state.terraform_cloud_user_workspace.outputs.terraform_cloud_user_name}"
      ]
    }
  }
}
