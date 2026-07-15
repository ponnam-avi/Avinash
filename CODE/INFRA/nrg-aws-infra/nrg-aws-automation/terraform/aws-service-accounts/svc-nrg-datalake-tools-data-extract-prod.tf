data "aws_iam_policy_document" "nrg_datalake_tools_data_extract_prod" {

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
      "arn:aws:s3:::awu1-s3-prod-tools-tooling/data_transfer/*"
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
      "arn:aws:s3:::awu1-s3-prod-tools-tooling"
    ]
  }

}

resource "aws_iam_user" "nrg_datalake_tools_data_extract_prod" {
  name = "svc-nrg-datalake-tools-data-extract-prod"
  
}

module "nrg_datalake_tools_data_extract_prod" {
  source = "./modules/cross-account-role"
  providers = {
    aws = aws.nrg_datalake_tools_prod
  }

  role_name        = "svc-nrg-datalake-tools-data-extract-prod"
  role_description = "Cross-account Role for edi Ingestion for NRG Datalake Prod"

  trusted_arns = [aws_iam_user.nrg_datalake_tools_data_extract_prod.arn]
  policy_type  = local.policy_type
  inline_policies = {
  DATA_EXTRACT_S3 = data.aws_iam_policy_document.nrg_datalake_tools_data_extract_prod.json
  }
}

resource "aws_iam_user_policy" "nrg_datalake_tools_data_extract_prod_assume_role_policy" {
  user = aws_iam_user.nrg_datalake_tools_data_extract_prod.id
  name = "CrossAccountRoles"

  policy = <<-POLICY
    {
      "Version": "2012-10-17",
      "Statement": {
        "Effect": "Allow",
        "Action": "sts:AssumeRole",
        "Resource": [
          "${module.nrg_datalake_tools_data_extract_prod.role_arn}"
        ]
      }
    }
  POLICY
}
