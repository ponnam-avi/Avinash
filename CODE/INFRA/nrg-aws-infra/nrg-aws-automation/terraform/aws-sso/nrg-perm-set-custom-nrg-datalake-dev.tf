####################
# Custom policies for NRG Power User Role used in AWS SSO for Permission Sets
####################

module "nrg_datalake_dev_perm_sets" {
  source = "./modules/permission-sets"

  permission_sets = [
    {
      name               = "nrg-datalake-dataengineer-dev",
      description        = "Permission-set for DataEngr in nrg_datalake_dev",
      relay_state        = "",
      session_duration   = "PT4H",
      tags               = local.common_tags,
      inline_policy      = data.aws_iam_policy_document.nrg_datalake_dev_combo_dataengr_policy.json,
      policy_attachments = []
    },
    {
      name               = "nrg-datalake-dataengr-fin-dev",
      description        = "Permission-set for DataEngr in nrg_datalake_dev",
      relay_state        = "",
      session_duration   = "PT4H",
      tags               = local.common_tags,
      inline_policy      = data.aws_iam_policy_document.nrg_datalake_dev_combo_dataengr_finance_policy.json,
      policy_attachments = []
    }
  ]
}


data "aws_iam_policy_document" "nrg_datalake_dataengr_dev_policy" {

  statement {
    sid       = "EMRPassRole"
    actions   = local.iam_passroles_access
    resources = formatlist("arn:aws:iam::%s", local.pass_service_roles_dev)
  }
  statement {
    sid       = "AthenaWgrp"
    actions   = local.athena_workgroup_access
    resources = ["arn:aws:athena:us-east-1:${local.aws_account_id.nrg_datalake_dev}:workgroup/Data-Engineering-Wgrp"]
  }
  statement {
    sid       = "AirflowWebToken"
    actions   = ["airflow:CreateWebLoginToken"]
    resources = ["arn:aws:airflow:us-east-1:${local.aws_account_id.nrg_datalake_dev}:role/nrg-datalake-airflow/Viewer"]
  }
}
data "aws_iam_policy_document" "nrg_datalake_dev_combo_dataengr_policy" {
  version = "2012-10-17"

  source_policy_documents = [
    data.aws_iam_policy_document.nrg_datalake_dataengr_policy.json,
    data.aws_iam_policy_document.nrg_datalake_dataengr_dev_policy.json,
    data.aws_iam_policy_document.s3_base_policy.json,
    data.aws_iam_policy_document.nrg_datalake_dev_s3_bucket_write_policy.json,
    data.aws_iam_policy_document.nrg_datalake_stage_s3_bucket_read_policy.json,
    data.aws_iam_policy_document.nrg_datalake_prod_s3_bucket_read_policy.json,
    data.aws_iam_policy_document.nah_bucket_read_policy.json
  ]
}

data "aws_iam_policy_document" "nrg_datalake_dev_combo_dataengr_finance_policy" {
  version = "2012-10-17"

  source_policy_documents = [
    replace(data.aws_iam_policy_document.nrg_datalake_dev_combo_dataengr_policy.json, ":workgroup/Data-Engineering-Wgrp", ":workgroup/Data-Engineering-Finance-Wgrp"),
    data.aws_iam_policy_document.nrg_datalake_classified_dev_s3_bucket_write_policy.json,
    data.aws_iam_policy_document.nrg_datalake_classified_stage_s3_bucket_read_policy.json,
    data.aws_iam_policy_document.nrg_datalake_classified_prod_s3_bucket_read_policy.json

  ]
}