####################
# S3 Bucket policies for SSO permission sets
####################
data "aws_iam_policy_document" "nrg_datalake_s3_bucket_read_policy" {
  statement {
    actions   = local.s3_get_info
    resources = formatlist("arn:aws:s3:::%s", local.datalake_buckets)
  }
  statement {
    actions   = local.s3_read_access
    resources = formatlist("arn:aws:s3:::%s/*", local.datalake_buckets)
  }
}
data "aws_iam_policy_document" "nrg_datalake_dev_s3_bucket_read_policy" {
  source_policy_documents = [replace(data.aws_iam_policy_document.nrg_datalake_s3_bucket_read_policy.json, "$env$", "dev")]
}
data "aws_iam_policy_document" "nrg_datalake_stage_s3_bucket_read_policy" {
  source_policy_documents = [replace(data.aws_iam_policy_document.nrg_datalake_s3_bucket_read_policy.json, "$env$", "stage")]
}
data "aws_iam_policy_document" "nrg_datalake_prod_s3_bucket_read_policy" {
  source_policy_documents = [replace(data.aws_iam_policy_document.nrg_datalake_s3_bucket_read_policy.json, "$env$", "prod")]
}
data "aws_iam_policy_document" "nrg_datalake_sandbox_s3_bucket_read_policy" {
  source_policy_documents = [replace(data.aws_iam_policy_document.nrg_datalake_s3_bucket_read_policy.json, "$env$", "sandbox")]
}
data "aws_iam_policy_document" "nrg_datalake_s3_bucket_write_policy" {
  statement {
    actions   = local.s3_get_info
    resources = formatlist("arn:aws:s3:::%s", local.datalake_buckets)
  }
  statement {
    actions   = concat(local.s3_read_access, local.s3_write_access)
    resources = formatlist("arn:aws:s3:::%s/*", local.datalake_buckets)
  }
}
data "aws_iam_policy_document" "nrg_datalake_dev_s3_bucket_write_policy" {
  source_policy_documents = [replace(data.aws_iam_policy_document.nrg_datalake_s3_bucket_write_policy.json, "$env$", "dev")]
}
data "aws_iam_policy_document" "nrg_datalake_stage_s3_bucket_write_policy" {
  source_policy_documents = [replace(data.aws_iam_policy_document.nrg_datalake_s3_bucket_write_policy.json, "$env$", "stage")]
}
data "aws_iam_policy_document" "nrg_datalake_prod_s3_bucket_write_policy" {
  source_policy_documents = [replace(data.aws_iam_policy_document.nrg_datalake_s3_bucket_write_policy.json, "$env$", "prod")]
}
data "aws_iam_policy_document" "nrg_datalake_sandbox_s3_bucket_write_policy" {
  source_policy_documents = [replace(data.aws_iam_policy_document.nrg_datalake_s3_bucket_write_policy.json, "$env$", "sandbox")]
}

data "aws_iam_policy_document" "nrg_datalake_classified_s3_bucket_write_policy" {
  statement {
    actions   = local.s3_get_info
    resources = formatlist("arn:aws:s3:::%s", local.datalake_buckets_classified)
  }
  statement {
    actions   = concat(local.s3_read_access, local.s3_write_access)
    resources = formatlist("arn:aws:s3:::%s/*", local.datalake_buckets_classified)
  }
}
data "aws_iam_policy_document" "nrg_datalake_classified_dev_s3_bucket_write_policy" {
  source_policy_documents = [replace(data.aws_iam_policy_document.nrg_datalake_classified_s3_bucket_write_policy.json, "$env$", "dev")]
}
data "aws_iam_policy_document" "nrg_datalake_classified_stage_s3_bucket_write_policy" {
  source_policy_documents = [replace(data.aws_iam_policy_document.nrg_datalake_classified_s3_bucket_write_policy.json, "$env$", "stage")]
}
data "aws_iam_policy_document" "nrg_datalake_classified_prod_s3_bucket_write_policy" {
  source_policy_documents = [replace(data.aws_iam_policy_document.nrg_datalake_classified_s3_bucket_write_policy.json, "$env$", "prod")]
}

data "aws_iam_policy_document" "nrg_datalake_classified_s3_bucket_read_policy" {
  statement {
    actions   = local.s3_get_info
    resources = formatlist("arn:aws:s3:::%s", local.datalake_buckets_classified)
  }
  statement {
    actions   = local.s3_read_access
    resources = formatlist("arn:aws:s3:::%s/*", local.datalake_buckets_classified)
  }
}
data "aws_iam_policy_document" "nrg_datalake_classified_dev_s3_bucket_read_policy" {
  source_policy_documents = [replace(data.aws_iam_policy_document.nrg_datalake_classified_s3_bucket_read_policy.json, "$env$", "dev")]
}
data "aws_iam_policy_document" "nrg_datalake_classified_stage_s3_bucket_read_policy" {
  source_policy_documents = [replace(data.aws_iam_policy_document.nrg_datalake_classified_s3_bucket_read_policy.json, "$env$", "stage")]
}
data "aws_iam_policy_document" "nrg_datalake_classified_prod_s3_bucket_read_policy" {
  source_policy_documents = [replace(data.aws_iam_policy_document.nrg_datalake_classified_s3_bucket_read_policy.json, "$env$", "prod")]
}
data "aws_iam_policy_document" "nah_bucket_read_policy" {
  statement {
    sid       = "ListObjectsNAH"
    actions   = local.s3_get_info
    resources = formatlist("arn:aws:s3:::%s", local.nah_buckets)
  }
  statement {
    sid       = "S3AccessNAH"
    actions   = local.s3_read_access
    resources = formatlist("arn:aws:s3:::%s/*", local.nah_buckets)
  }
}
####################
# nrg_datalake policies
####################
data "aws_iam_policy_document" "nrg_datalake_dataengr_policy" {
  statement {
    actions = concat(local.iam_read_access,
      local.ec2_read_access,
      local.ec2_key_access,
      local.elastic_map_reduce_read_access,
      local.elastic_map_reduce_editor_access,
      local.service_catalog_manage_access,
      local.service_catalog_read_access,
      local.service_catalog_manage_access,
      local.cloudtrail_read_access,
      local.cloudwatch_full_access,
      local.cloudwatch_logs_full_access,
      local.lakeformation_read_access,
      local.athena_read_access,
      local.airflow_read_access,
      local.secretsmanager_read_access,
      local.ssm_developer_access,
      local.cloudformation_read_access,
      local.aws_portal_read_access,
      local.cost_explorer_read_access,
      local.glue_full_access,
      local.lambda_full_access,
      local.service_quotas_full_access,
      local.health_full_access,
      local.sns_developer_access,
      local.sns_read_access,
      local.elasticache_full_access,
      local.support_full_access,
      local.states_full_access,
      local.dynamodb_full_access,
      local.events_full_access,
      local.elastic_container_registry_full_access
    )
    resources = ["*"]
  }
  statement {
    actions   = local.athena_read_access
    resources = ["*"]
  }

}