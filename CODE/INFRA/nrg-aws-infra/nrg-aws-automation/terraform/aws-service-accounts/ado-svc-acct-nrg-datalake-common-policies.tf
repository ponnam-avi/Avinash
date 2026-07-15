data "aws_iam_policy_document" "nrg_datalake_common_other_svcs_full_access" {
  version = "2012-10-17"

  statement {
    sid    = "FullAccessPolicy"
    effect = "Allow"
    actions = concat(
      local.athena_full_access,
      local.cloudwatch_logs_full_access,
      local.cloudwatch_full_access,
      local.cloudformation_full_access,
      local.comprehend_full_access,
      local.database_migration_service_full_access,
      local.dynamodb_full_access,
      local.elasticache_full_access,
      local.elastic_map_reduce_full_access,
      local.events_full_access,
      local.glue_full_access,
      local.health_full_access,
      local.imagebuilder_full_access,
      local.lakeformation_full_access,
      local.lambda_full_access,
      local.rds_full_access,
      local.sagemaker_full_access,
      local.secretsmanager_full_access,
      local.service_catalog_full_access,
      local.service_quotas_full_access,
      local.sns_full_access,
      local.ssm_full_access,
      local.states_full_access,
      local.support_full_access,
      local.sqs_full_access,
      local.ecr_full_access,
      local.cost_explorer_full_access
    )
    resources = [
      "*"
    ]
  }
}

data "aws_iam_policy_document" "nrg_datalake_common_other_svcs_limited_access" {
  version = "2012-10-17"

  source_policy_documents = [
    data.aws_iam_policy_document.cloudtrail_read_base_policy.json,
    data.aws_iam_policy_document.ec2_read_base_policy.json,
    data.aws_iam_policy_document.ec2_manage_base_policy.json,
    data.aws_iam_policy_document.iam_read_base_policy.json
  ]
}
