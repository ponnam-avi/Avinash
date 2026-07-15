####################
# Custom Policy Documents for allowing access from EE Prod
####################

####################
# Create IAM Policy Document for Secrets Manager Resource Policy to allow EE Prod - ComparePlans access
####################
data "aws_iam_policy_document" "ee_prod_compareplans_secret_policy" {
  version = "2012-10-17"

  statement {
    sid     = "EEProdComparePlansAccess"
    effect  = "Allow"
    actions = ["secretsmanager:GetSecretValue"]
    resources = [
      "*"
    ]
    principals {
      type = "AWS"
      identifiers = [
        data.terraform_remote_state.ee_prod_compareplans_workspace.outputs.lambda_runtime_execution_role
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
        "arn:aws:sts::${local.aws_account_id.ee_prod}:assumed-role/${data.terraform_remote_state.terraform_cloud_user_workspace.outputs.terraform_cloud_user_role_name}/${data.terraform_remote_state.terraform_cloud_user_workspace.outputs.terraform_cloud_user_name}"
      ]
    }
  }
}

####################
# Create IAM Policy Document for AWS KMS policy to allow EE Prod - ComparePlans access
####################
data "aws_iam_policy_document" "ee_prod_compareplans_kms_main_policy" {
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
    sid     = "EEProdComparePlansAccess"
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
        "arn:aws:sts::${local.aws_account_id.ee_prod}:assumed-role/${data.terraform_remote_state.terraform_cloud_user_workspace.outputs.terraform_cloud_user_role_name}/${data.terraform_remote_state.terraform_cloud_user_workspace.outputs.terraform_cloud_user_name}",
        data.terraform_remote_state.ee_prod_compareplans_workspace.outputs.lambda_runtime_execution_role
      ]
    }
  }
}
