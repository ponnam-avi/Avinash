data "aws_iam_policy_document" "nrg_datalake_tools_data_extract_dev" {
  version = "2012-10-17"

  statement {
    sid     = "S3BasePolicyGlobalRead"
    effect  = "Allow"
    actions = local.s3_file_edi
    resources = [
      "*"
    ]
  }

  statement {
    sid     = "S3ReadWriteAccess"
    effect  = "Allow"
    actions = local.s3_read_write_actions
    resources = [
      "arn:aws:s3:::awu1-s3-dev-tools-tooling/data_transfer/*"
    ]
  }

  statement {
    sid    = "S3GetBucketInfo"
    effect = "Allow"
    actions = concat(
      local.s3_get_info,
      local.s3_list_bucket
    )
    resources = [
      "arn:aws:s3:::awu1-s3-dev-tools-tooling"
    ]
  }

}

resource "aws_iam_user" "nrg_datalake_tools_data_extract_dev" {
  name = "svc-nrg-datalake-tools-data-extract-dev"
}

module "nrg_datalake_tools_data_extract_dev" {
  source = "./modules/cross-account-role"
  providers = {
    aws = aws.nrg_datalake_tools_dev
  }

  role_name        = "svc-nrg-datalake-tools-data-extract-dev"
  role_description = "Cross-account Role for edi Ingestion for NRG Datalake Dev"

  trusted_arns = [aws_iam_user.nrg_datalake_tools_data_extract_dev.arn]
  policy_type  = local.policy_type
  inline_policies = {
  DATA_EXTRACT_S3 = data.aws_iam_policy_document.nrg_datalake_tools_data_extract_dev.json
  }
}

resource "aws_iam_user_policy" "nrg_datalake_tools_data_extract_dev_assume_role_policy" {
  user = aws_iam_user.nrg_datalake_tools_data_extract_dev.id
  name = "CrossAccountRoles"

  policy = <<-POLICY
    {
      "Version": "2012-10-17",
      "Statement": {
        "Effect": "Allow",
        "Action": "sts:AssumeRole",
        "Resource": [
          "${module.nrg_datalake_tools_data_extract_dev.role_arn}"
        ]
      }
    }
  POLICY
}
