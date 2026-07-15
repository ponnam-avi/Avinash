####################
# Create Service Link Role for Open Search
####################
resource "aws_iam_service_linked_role" "oe_opensearch" {
  aws_service_name = "es.amazonaws.com"
}

####################
# Create Open Search Domain
####################
resource "aws_elasticsearch_domain" "oe_opensearch" {
  domain_name           = "${local.company}-${local.project}-os-domain"
  elasticsearch_version = local.open_search.version

  vpc_options {
    subnet_ids         = slice(values(data.terraform_remote_state.nrg_infrastructure_workspace.outputs.api_cache_subnets), 0, local.open_search.availability_zone_count)
    security_group_ids = [aws_security_group.app_os_sg.id]
  }

  advanced_options = {
    "rest.action.multi.allow_explicit_index" = "true"
  }

  advanced_security_options {
    enabled                        = local.open_search.advanced_security_options_enabled
    internal_user_database_enabled = local.open_search.advanced_security_options_internal_user_database_enabled
    master_user_options {
      master_user_name     = local.oe_admin_secrets.open_search_master_username
      master_user_password = local.oe_admin_secrets.open_search_master_password
    }
  }

  snapshot_options {
    automated_snapshot_start_hour = tonumber(local.open_search.automated_snapshot_start_hour)
  }

  ebs_options {
    ebs_enabled = true
    volume_size = local.open_search.ebs_volume_size
  }

  node_to_node_encryption {
    enabled = local.open_search.node_to_node_encryption_enabled
  }

  encrypt_at_rest {
    enabled = local.open_search.encrypt_at_rest_enabled
  }

  domain_endpoint_options {
    enforce_https       = true
    tls_security_policy = "Policy-Min-TLS-1-2-2019-07"
  }

  cluster_config {
    instance_type            = local.open_search.instance_type
    instance_count           = 3
    dedicated_master_enabled = true
    dedicated_master_type    = local.open_search.instance_type
    dedicated_master_count   = 3
    zone_awareness_enabled   = true

    zone_awareness_config {
      availability_zone_count = local.open_search.availability_zone_count
    }
  }

  log_publishing_options {
    cloudwatch_log_group_arn = aws_cloudwatch_log_group.oe_api_os.arn
    enabled                  = local.open_search.logging.index
    log_type                 = "INDEX_SLOW_LOGS"
  }

  log_publishing_options {
    cloudwatch_log_group_arn = aws_cloudwatch_log_group.oe_api_os.arn
    enabled                  = local.open_search.logging.search
    log_type                 = "SEARCH_SLOW_LOGS"
  }

  log_publishing_options {
    cloudwatch_log_group_arn = aws_cloudwatch_log_group.oe_api_os.arn
    enabled                  = local.open_search.logging.application
    log_type                 = "ES_APPLICATION_LOGS"
  }

  log_publishing_options {
    cloudwatch_log_group_arn = aws_cloudwatch_log_group.oe_api_os.arn
    enabled                  = local.open_search.logging.audit
    log_type                 = "AUDIT_LOGS"
  }

  tags = merge(
    local.common_tags,
    {
      Name           = "${local.common_name_prefix}-os-domain"
      OWResourceName = "${local.ccoe_naming_standards.cloud_provider}-${local.common_name_prefix}-os-domain"
    }
  )

  depends_on = [aws_iam_service_linked_role.oe_opensearch]
}

####################
# Create OpenSearch Domain Access Policy
####################
resource "aws_elasticsearch_domain_policy" "oe_opensearch" {
  domain_name     = aws_elasticsearch_domain.oe_opensearch.domain_name
  access_policies = data.aws_iam_policy_document.oe_os_policy_doc.json
}

####################
# Create CloudWatch Log Group for OpenSearch
####################
resource "aws_cloudwatch_log_group" "oe_api_os" {
  name              = "${local.brand}-${local.environment}-os-group"
  retention_in_days = local.log_group.default_retention

  tags = merge(
    local.common_tags,
    {
      Name           = "${local.common_name_prefix}-os-logs"
      OWResourceName = "${local.ccoe_naming_standards.cloud_provider}-${local.common_name_prefix}-os-logs"
    }
  )
}

####################
# Create CloudWatch Log Resource Policy for OpenSearch
####################
resource "aws_cloudwatch_log_resource_policy" "oe_os_log_policy" {
  policy_document = data.aws_iam_policy_document.oe_os_cloudwatch_access.json
  policy_name     = "${local.common_name_prefix}-log-policy"
}
