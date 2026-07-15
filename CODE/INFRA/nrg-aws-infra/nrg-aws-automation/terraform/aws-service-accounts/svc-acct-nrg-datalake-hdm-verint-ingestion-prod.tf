data "aws_iam_policy_document" "nrg_datalake_prod_hdm_verint_ingestion_s3_access" {
  version = "2012-10-17"

  statement {
    sid     = "S3BasePolicyGlobalRead"
    effect  = "Allow"
    actions = local.s3_filebased_ingestion_read_actions
    resources = [
      "*"
    ]
  }

  statement {
    sid     = "S3ReadWriteAccess"
    effect  = "Allow"
    actions = local.s3_read_write_actions
    resources = [
      "${data.terraform_remote_state.nrg_datalake_prod.outputs.eda_ingest_s3_bucket_arn}/hdm_verint/*",
      "arn:aws:s3:::awu1-s3-prod-eda-ingest/salesforce_email_marketing/*"
      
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
      "${data.terraform_remote_state.nrg_datalake_prod.outputs.eda_ingest_s3_bucket_arn}"
    ]
  }

}

resource "aws_iam_user" "nrg_datalake_hdm_verint_ingestion_user_prod" {
  name = "svc-nrg-datalake-hdm-verint-ingestion-prod"
}

module "nrg_datalake_hdm_verint_ingestion_role_prod" {
  source = "./modules/cross-account-role"
  providers = {
    aws = aws.nrg_datalake_prod
  }

  role_name        = "svc-nrg-datalake-hdm-verint-ingestion-prod"
  role_description = "Cross-account Role for hdm-verint Ingestion for NRG Datalake Prod"

  trusted_arns = [aws_iam_user.nrg_datalake_hdm_verint_ingestion_user_prod.arn]
  policy_type  = local.policy_type
  inline_policies = {
    FILE_BASED_INGESTION_S3 = data.aws_iam_policy_document.nrg_datalake_prod_hdm_verint_ingestion_s3_access.json
  }
}

resource "aws_iam_user_policy" "nrg_datalake_prod_hdm_verint_ingestion_assume_role_policy" {
  user = aws_iam_user.nrg_datalake_hdm_verint_ingestion_user_prod.id
  name = "CrossAccountRoles"

  policy = <<-POLICY
    {
      "Version": "2012-10-17",
      "Statement": {
        "Effect": "Allow",
        "Action": "sts:AssumeRole",
        "Resource": [
          "${module.nrg_datalake_hdm_verint_ingestion_role_prod.role_arn}"
        ]
      }
    }
  POLICY
}
