# data "aws_iam_policy_document" "nrg_datalake_dev_filebased_ingestion_classified_s3_access" {
#   version = "2012-10-17"

#   statement {
#     sid     = "S3BasePolicyGlobalRead"
#     effect  = "Allow"
#     actions = local.s3_filebased_ingestion_read_actions
#     resources = [
#       "*"
#     ]
#   }

#   statement {
#     sid     = "S3ReadWriteAccess"
#     effect  = "Allow"
#     actions = local.s3_read_write_actions
#     resources = [
#       "${data.terraform_remote_state.nrg_datalake_dev.outputs.eda_ads_classified_s3_bucket_arn}/*",
#       "${data.terraform_remote_state.nrg_datalake_dev.outputs.eda_ingest_classified_s3_bucket_arn}/*",
#       "${data.terraform_remote_state.nrg_datalake_dev.outputs.eda_logs_classified_s3_bucket_arn}/*"
#     ]
#   }

#   statement {
#     sid    = "S3GetBucketInfo"
#     effect = "Allow"
#     actions = concat(
#       local.s3_get_info,
#       local.s3_list_bucket
#     )
#     resources = [
#       "${data.terraform_remote_state.nrg_datalake_dev.outputs.eda_ads_classified_s3_bucket_arn}",
#       "${data.terraform_remote_state.nrg_datalake_dev.outputs.eda_ingest_classified_s3_bucket_arn}",
#       "${data.terraform_remote_state.nrg_datalake_dev.outputs.eda_logs_classified_s3_bucket_arn}"
#     ]
#   }

# }

# resource "aws_iam_user" "nrg_datalake_filebased_ingestion_classified_user_dev" {
#   name = "svc-nrg-datalake-filebased-ingestion-classified-dev"
# }

# module "nrg_datalake_filebased_ingestion_classified_role_dev" {
#   source = "./modules/cross-account-role"
#   providers = {
#     aws = aws.nrg_datalake_dev
#   }

#   role_name        = "svc-nrg-datalake-filebased-ingestion-classified-stage"
#   role_description = "Cross-account Role for Filebased classified Ingestion for NRG Datalake Stage"

#   trusted_arns = [aws_iam_user.nrg_datalake_filebased_ingestion_classified_user_dev.arn]
#   policy_type  = local.policy_type
#   inline_policies = {
#     FILE_BASED_INGESTION_S3 = data.aws_iam_policy_document.nrg_datalake_dev_filebased_ingestion_classified_s3_access.json
#   }
# }

# resource "aws_iam_user_policy" "nrg_datalake_dev_filebased_ingestion_classified_assume_role_policy" {
#   user = aws_iam_user.nrg_datalake_filebased_ingestion_classified_user_dev.id
#   name = "CrossAccountRoles"

#   policy = <<-POLICY
#     {
#       "Version": "2012-10-17",
#       "Statement": {
#         "Effect": "Allow",
#         "Action": "sts:AssumeRole",
#         "Resource": [
#           "${module.nrg_datalake_filebased_ingestion_classified_role_dev.role_arn}"
#         ]
#       }
#     }
#   POLICY
# }
