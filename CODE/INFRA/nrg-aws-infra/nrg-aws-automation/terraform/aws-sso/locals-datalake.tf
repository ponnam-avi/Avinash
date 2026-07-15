locals {
  datalake_buckets = [
    "${local.site}-s3-$env$-eda-ads",
    "${local.site}-s3-$env$-eda-experimental",
    "${local.site}-s3-$env$-eda-ingest",
    "${local.site}-s3-$env$-eda-logs",
    "${local.site}-s3-$env$-eda-tooling"
  ]

  datalake_buckets_classified = [
    "${local.site}-s3-$env$-eda-ads-classified",
    "${local.site}-s3-$env$-eda-ingest-classified",
    "${local.site}-s3-$env$-eda-logs-classified"
  ]

  nah_buckets = [
    "awue-s3-prod-nahdatalakeods-001",
    "awue-s3-p-001-datalakeods-001"
  ]

  pass_service_roles = [
    "$AcctNo$:role/svc-nrg-datalake-eda-emr*",
    "$AcctNo$:role/aws-service-role/elasticmapreduce.amazonaws.com/AWSServiceRoleForEMRCleanup",
    "$AcctNo$:role/svc-nrg-datalake-eda-step-function-iam-role-$env$",
    "$AcctNo$:role/svc-nrg-datalake-eda-sc-emr-iam-role-$env$",
    "$AcctNo$:role/svc-nrg-datalake-eda-sagemaker-iam-role-$env$",
    "$AcctNo$:role/svc-nrg-datalake-eda-lambda-iam-role-$env$",
    "$AcctNo$:role/svc-nrg-datalake-eda-glue-iam-role-$env$",
    "$AcctNo$:role/svc-nrg-datalake-eda-ecs-iam-role-$env$",
    "$AcctNo$:role/svc-nrg-datalake-eda-ec2-iam-role-user-$env$"
  ]
  pass_service_roles_dev     = [for item in local.pass_service_roles : replace(replace(item, "$env$", "dev"), "$AcctNo$", local.aws_account_id.nrg_datalake_dev)]
  pass_service_roles_stage   = [for item in local.pass_service_roles : replace(replace(item, "$env$", "stage"), "$AcctNo$", local.aws_account_id.nrg_datalake_stage)]
  pass_service_roles_prod    = [for item in local.pass_service_roles : replace(replace(item, "$env$", "prod"), "$AcctNo$", local.aws_account_id.nrg_datalake_prod)]
  pass_service_roles_sandbox = [for item in local.pass_service_roles : replace(replace(item, "$env$", "sandbox"), "$AcctNo$", local.aws_account_id.nrg_datalake_sandbox)]

}