####################
# Create Service Link Role for Elastic Search
####################
resource "aws_iam_service_linked_role" "data_marketplace_es" {
  aws_service_name = "es.amazonaws.com"
}

####################
# Create Elastic Search Domain
####################
resource "aws_elasticsearch_domain" "data_marketplace_es" {
  domain_name           = "${local.company}-${local.project}"
  elasticsearch_version = local.elastic_search.elasticsearch_version

  vpc_options {
    subnet_ids         = slice(values(data.terraform_remote_state.nrg_datalake_stage_infrastructure_workspace.outputs.data_marketplace_search_subnets), 0, local.elastic_search.availability_zone_count)
    security_group_ids = [aws_security_group.data_marketplace_stage_es_sg.id]
  }

  advanced_options = {
    "rest.action.multi.allow_explicit_index" = "true"
  }

  advanced_security_options {
    enabled                        = local.elastic_search.advanced_security_options_enabled
    internal_user_database_enabled = local.elastic_search.advanced_security_options_internal_user_database_enabled
    master_user_options {
      master_user_name     = "${local.project}_es_master"
      master_user_password = aws_secretsmanager_secret_version.data_marketplace_es_creds_secret_version.secret_string
    }
  }

  snapshot_options {
    automated_snapshot_start_hour = tonumber(local.elastic_search.automated_snapshot_start_hour)
  }

  ebs_options {
    ebs_enabled = true
    volume_size = local.elastic_search.ebs_volume_size
  }

  node_to_node_encryption {
    enabled = local.elastic_search.node_to_node_encryption_enabled
  }

  encrypt_at_rest {
    enabled = local.elastic_search.encrypt_at_rest_enabled
  }

  domain_endpoint_options {
    enforce_https       = true
    tls_security_policy = "Policy-Min-TLS-1-2-2019-07"
  }

  cluster_config {
    instance_type            = local.elastic_search.instance_type
    instance_count           = 2
    dedicated_master_enabled = true
    dedicated_master_type    = local.elastic_search.instance_type
    dedicated_master_count   = 3
    zone_awareness_enabled   = true

    zone_awareness_config {
      availability_zone_count = local.elastic_search.availability_zone_count
    }
  }

  log_publishing_options {
    cloudwatch_log_group_arn = aws_cloudwatch_log_group.nrg_datalake_stage_es.arn
    enabled                  = local.elastic_search.logging.index
    log_type                 = "INDEX_SLOW_LOGS"
  }

  log_publishing_options {
    cloudwatch_log_group_arn = aws_cloudwatch_log_group.nrg_datalake_stage_es.arn
    enabled                  = local.elastic_search.logging.search
    log_type                 = "SEARCH_SLOW_LOGS"
  }

  log_publishing_options {
    cloudwatch_log_group_arn = aws_cloudwatch_log_group.nrg_datalake_stage_es.arn
    enabled                  = local.elastic_search.logging.application
    log_type                 = "ES_APPLICATION_LOGS"
  }

  log_publishing_options {
    cloudwatch_log_group_arn = aws_cloudwatch_log_group.nrg_datalake_stage_es.arn
    enabled                  = local.elastic_search.logging.audit
    log_type                 = "AUDIT_LOGS"
  }

  tags = merge(
    local.common_tags,
    {
      Name           = "${local.common_name_prefix}-es-domain"
      OWResourceName = "${local.ccoe_naming_standards.cloud_provider}-${local.common_name_prefix}-es-domain"
    }
  )

  depends_on = [aws_iam_service_linked_role.data_marketplace_es]
}

####################
# Create ElasticSearch Domain Access Policy
####################
resource "aws_elasticsearch_domain_policy" "data_marketplace_es" {
  domain_name     = aws_elasticsearch_domain.data_marketplace_es.domain_name
  access_policies = data.aws_iam_policy_document.nrg_datalake_stage_elastic_search_policy_doc.json
}

####################
# Create CloudWatch Log Group for ElasticSearch
####################
resource "aws_cloudwatch_log_group" "nrg_datalake_stage_es" {
  name              = "${local.brand}-${local.environment}-es-group"
  retention_in_days = local.log_group.default_retention

  tags = merge(
    local.common_tags,
    {
      Name = "${local.common_name_prefix}-es-logs"
    },
    {
      OWResourceName = "${local.ccoe_naming_standards.cloud_provider}-${local.common_name_prefix}-es-logs"
    }
  )
}

####################
# Create CloudWatch Log Resource Policy for ElasticSearch
####################
resource "aws_cloudwatch_log_resource_policy" "nrg_datalake_stage_data_marketplace_es_log_policy" {
  policy_document = data.aws_iam_policy_document.nrg_datalake_stage_es_cloudwatch_access.json
  policy_name     = "${local.common_name_prefix}-log-policy"
}
