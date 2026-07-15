####################
# Defining locals common to nrg-datalake project used across multiple terraform files.
# The file locals.tf should be reserved for global variables scoped to all resources only.
####################
locals {
  svc_acct_dev_all_buckets = [
    data.terraform_remote_state.nrg_datalake_dev.outputs.eda_ads_s3_bucket_arn,
    data.terraform_remote_state.nrg_datalake_dev.outputs.eda_logs_s3_bucket_arn,
    data.terraform_remote_state.nrg_datalake_dev.outputs.eda_ingest_s3_bucket_arn,
    data.terraform_remote_state.nrg_datalake_dev.outputs.eda_tooling_s3_bucket_arn,
    data.terraform_remote_state.nrg_datalake_dev.outputs.eda_experimental_s3_bucket_arn,
    data.terraform_remote_state.nrg_datalake_dev.outputs.eda_databricks_s3_bucket_arn

  ]

  svc_acct_prod_all_buckets = [
    data.terraform_remote_state.nrg_datalake_prod.outputs.eda_ads_s3_bucket_arn,
    data.terraform_remote_state.nrg_datalake_prod.outputs.eda_logs_s3_bucket_arn,
    data.terraform_remote_state.nrg_datalake_prod.outputs.eda_ingest_s3_bucket_arn,
    data.terraform_remote_state.nrg_datalake_prod.outputs.eda_tooling_s3_bucket_arn,
    data.terraform_remote_state.nrg_datalake_prod.outputs.eda_experimental_s3_bucket_arn,
    data.terraform_remote_state.nrg_datalake_prod.outputs.eda_databricks_s3_bucket_arn
  ]

  svc_acct_sandbox_all_buckets = [
    data.terraform_remote_state.nrg_datalake_sandbox.outputs.eda_ads_s3_bucket_arn,
    data.terraform_remote_state.nrg_datalake_sandbox.outputs.eda_logs_s3_bucket_arn,
    data.terraform_remote_state.nrg_datalake_sandbox.outputs.eda_ingest_s3_bucket_arn,
    data.terraform_remote_state.nrg_datalake_sandbox.outputs.eda_tooling_s3_bucket_arn,
    data.terraform_remote_state.nrg_datalake_sandbox.outputs.eda_experimental_s3_bucket_arn,
    data.terraform_remote_state.nrg_datalake_sandbox.outputs.eda_databricks_s3_bucket_arn
  ]

  svc_acct_stage_all_buckets = [
    data.terraform_remote_state.nrg_datalake_stage.outputs.eda_ads_s3_bucket_arn,
    data.terraform_remote_state.nrg_datalake_stage.outputs.eda_logs_s3_bucket_arn,
    data.terraform_remote_state.nrg_datalake_stage.outputs.eda_ingest_s3_bucket_arn,
    data.terraform_remote_state.nrg_datalake_stage.outputs.eda_tooling_s3_bucket_arn,
    data.terraform_remote_state.nrg_datalake_stage.outputs.eda_experimental_s3_bucket_arn,
    data.terraform_remote_state.nrg_datalake_stage.outputs.eda_databricks_s3_bucket_arn
  ]

  svc_acct_dev_read_access_buckets = [
    "arn:aws:s3:::eda-dev-logs-20210324142658507300000001",
    "arn:aws:s3:::eda-dev-ingest-20210519020817546400000001",
    "arn:aws:s3:::eda-dev-ads-20210324142658627700000006",
    data.terraform_remote_state.nrg_datalake_dev.outputs.eda_ads_s3_bucket_arn,
    data.terraform_remote_state.nrg_datalake_dev.outputs.eda_logs_s3_bucket_arn,
    data.terraform_remote_state.nrg_datalake_dev.outputs.eda_ingest_s3_bucket_arn
  ]

  svc_acct_stage_read_access_buckets = [
    data.terraform_remote_state.nrg_datalake_stage.outputs.eda_ads_s3_bucket_arn,
    data.terraform_remote_state.nrg_datalake_stage.outputs.eda_logs_s3_bucket_arn,
    data.terraform_remote_state.nrg_datalake_stage.outputs.eda_ingest_s3_bucket_arn
  ]

  svc_acct_prod_read_access_buckets = [
    data.terraform_remote_state.nrg_datalake_prod.outputs.eda_ads_s3_bucket_arn,
    data.terraform_remote_state.nrg_datalake_prod.outputs.eda_logs_s3_bucket_arn,
    data.terraform_remote_state.nrg_datalake_prod.outputs.eda_ingest_s3_bucket_arn
  ]

  svc_acct_sandbox_read_access_buckets = [
    data.terraform_remote_state.nrg_datalake_sandbox.outputs.eda_ads_s3_bucket_arn,
    data.terraform_remote_state.nrg_datalake_sandbox.outputs.eda_logs_s3_bucket_arn,
    data.terraform_remote_state.nrg_datalake_sandbox.outputs.eda_ingest_s3_bucket_arn
  ]

  svc_acct_dev_write_access_buckets = [
    "arn:aws:s3:::eda-dev-logs-20210324142658507300000001",
    data.terraform_remote_state.nrg_datalake_dev.outputs.eda_logs_s3_bucket_arn
  ]

  svc_acct_stage_write_access_buckets = [
    data.terraform_remote_state.nrg_datalake_stage.outputs.eda_logs_s3_bucket_arn
  ]

  svc_acct_prod_write_access_buckets = [
    data.terraform_remote_state.nrg_datalake_prod.outputs.eda_logs_s3_bucket_arn
  ]

  svc_acct_sandbox_write_access_buckets = [
    data.terraform_remote_state.nrg_datalake_sandbox.outputs.eda_logs_s3_bucket_arn
  ]
}