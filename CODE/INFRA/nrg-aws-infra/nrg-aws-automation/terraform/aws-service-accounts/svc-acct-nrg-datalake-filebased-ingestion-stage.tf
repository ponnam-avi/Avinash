data "aws_iam_policy_document" "nrg_datalake_stage_filebased_ingestion_s3_access" {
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
      "${data.terraform_remote_state.nrg_datalake_stage.outputs.eda_ingest_s3_bucket_arn}/filebased/*",
      "${data.terraform_remote_state.nrg_datalake_stage.outputs.eda_ingest_s3_bucket_arn}/filebased-smt/*",
      "${data.terraform_remote_state.nrg_datalake_stage.outputs.eda_ingest_classified_s3_bucket_arn}/filebased/*"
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
      "${data.terraform_remote_state.nrg_datalake_stage.outputs.eda_ingest_s3_bucket_arn}",
      "${data.terraform_remote_state.nrg_datalake_stage.outputs.eda_ingest_classified_s3_bucket_arn}"
    ]
  }

}

data "aws_iam_policy_document" "nrg_datalake_load_forecasting_stage_lambda_invoke" {
  version = "2012-10-17"

  statement {
  sid = "InvokeLambdaPermission"
	effect = "Allow"
	actions = ["lambda:InvokeFunction"]
	resources = [
    "arn:aws:lambda:us-east-1:330491591159:function:trigger-airflow-dag-lambda-TriggerAirflowDAG*"
    ]
  }

}

resource "aws_iam_user" "nrg_datalake_filebased_ingestion_user_stage" {
  name = "svc-nrg-datalake-filebased-ingestion-stage"
}

module "nrg_datalake_filebased_ingestion_role_stage" {
  source  = "app.terraform.io/nrg-digital/cloudops-crossaccount-role/aws"
  version = "0.0.2"
  providers = {
    aws = aws.nrg_datalake_stage
  }

  role_name        = "svc-nrg-datalake-filebased-ingestion-stage"
  role_description = "Cross-account Role for Filebased Ingestion for NRG Datalake Stage"

  trusted_arns = [aws_iam_user.nrg_datalake_filebased_ingestion_user_stage.arn]
  policy_type  = local.policy_type
  inline_policies = {
    FILE_BASED_INGESTION_S3 = data.aws_iam_policy_document.nrg_datalake_stage_filebased_ingestion_s3_access.json
    lambda-trigger = data.aws_iam_policy_document.nrg_datalake_load_forecasting_stage_lambda_invoke.json
  }
}

resource "aws_iam_user_policy" "nrg_datalake_stage_filebased_ingestion_assume_role_policy" {
  user = aws_iam_user.nrg_datalake_filebased_ingestion_user_stage.id
  name = "CrossAccountRoles"

  policy = <<-POLICY
    {
      "Version": "2012-10-17",
      "Statement": {
        "Effect": "Allow",
        "Action": "sts:AssumeRole",
        "Resource": [
          "${module.nrg_datalake_filebased_ingestion_role_stage.role_arn}"
        ]
      }
    }
  POLICY
}
