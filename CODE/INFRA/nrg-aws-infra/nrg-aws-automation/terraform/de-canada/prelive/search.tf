####################
# Create Service Link Role for Open Search
####################
resource "aws_iam_service_linked_role" "oe_aos" {
  aws_service_name = "es.amazonaws.com"
}

####################
# Create Open Search Domain
####################
resource "aws_opensearch_domain" "oe_aos" {
  domain_name    = "${local.company}-${local.brand}-${local.project}-oe-aos-domain"
  engine_version = local.open_search.engine_version

  vpc_options {
    subnet_ids         = slice(values(data.terraform_remote_state.infrastructure_de_canada_prelive.outputs.cache_subnets), 0, local.open_search.availability_zone_count)
    security_group_ids = [aws_security_group.oe_os_sg.id]
  }

  advanced_options = {
    "rest.action.multi.allow_explicit_index" = "true"
  }

  advanced_security_options {
    enabled                        = local.open_search.advanced_security_options_enabled
    internal_user_database_enabled = local.open_search.advanced_security_options_internal_user_database_enabled
    master_user_options {
      master_user_name     = "${local.project}_aos_master"
      master_user_password = aws_secretsmanager_secret_version.oe_aos_creds_secret_version.secret_string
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
    cloudwatch_log_group_arn = aws_cloudwatch_log_group.de_canada_prelive_aos.arn
    enabled                  = local.open_search.logging.index
    log_type                 = "INDEX_SLOW_LOGS"
  }

  log_publishing_options {
    cloudwatch_log_group_arn = aws_cloudwatch_log_group.de_canada_prelive_aos.arn
    enabled                  = local.open_search.logging.search
    log_type                 = "SEARCH_SLOW_LOGS"
  }

  log_publishing_options {
    cloudwatch_log_group_arn = aws_cloudwatch_log_group.de_canada_prelive_aos.arn
    enabled                  = local.open_search.logging.application
    log_type                 = "ES_APPLICATION_LOGS"
  }

  log_publishing_options {
    cloudwatch_log_group_arn = aws_cloudwatch_log_group.de_canada_prelive_aos.arn
    enabled                  = local.open_search.logging.audit
    log_type                 = "AUDIT_LOGS"
  }

  tags = merge(
    local.common_tags,
    {
      Name           = "${local.common_name_prefix}-oe-aos-domain"
      OWResourceName = "${local.ccoe_naming_standards.cloud_provider}-${local.common_name_prefix}-oe-aos-domain"
    }
  )

  depends_on = [aws_iam_service_linked_role.oe_aos]
}

####################
# Create OpenSearch Domain Access Policy
####################
resource "aws_opensearch_domain_policy" "oe_aos_policy" {
  domain_name     = aws_opensearch_domain.oe_aos.domain_name
  access_policies = data.aws_iam_policy_document.de_canada_prelive_opensearch_policy_doc.json
}

####################
# Create CloudWatch Log Group for OpenSearch
####################
resource "aws_cloudwatch_log_group" "de_canada_prelive_aos" {
  name              = "${local.brand}-${local.environment}-aos-group"
  retention_in_days = local.log_group.default_retention

  tags = merge(
    local.common_tags,
    {
      Name           = "${local.common_name_prefix}-aos-logs"
      OWResourceName = "${local.ccoe_naming_standards.cloud_provider}-${local.common_name_prefix}-aos-logs"
    }
  )
}

####################
# Create CloudWatch Log Resource Policy for OpenSearch
####################
resource "aws_cloudwatch_log_resource_policy" "de_canada_prelive_oe_aos_log_policy" {
  policy_document = data.aws_iam_policy_document.de_canada_prelive_aos_cloudwatch_access.json
  policy_name     = "${local.common_name_prefix}-log-policy"
}

#######################
# Creating s3 buckets for Opensearch Packages to Upload Synonyms files
########################
module "de_canada_open_search_s3" {
  source = "app.terraform.io/nrg-digital/digital-create-private-bucket/aws"
  
  bucket_id = "${local.ccoe_naming_standards.site}-s3-${local.environment}-${local.brand}-${local.project}-open-search-assets"
  versioning_configuration_status = "Enabled"
  tags =  merge(
    local.common_tags,
    {
    Name           = "${local.common_name_prefix}-s3-open-search-assets"
    OWResourceName = "${local.ccoe_naming_standards.cloud_provider}-${local.common_name_prefix}-s3-open-search-assets"
  })
}

resource "aws_s3_object" "upload_opensearch_package_config" {
  bucket = module.de_canada_open_search_s3.bucket_id
  key    = "${local.opensearch_config.s3_package_folder}/${local.opensearch_config.package_filename}"
  source = "${local.opensearch_config.source_path}/${local.opensearch_config.package_filename}"
  etag   = filemd5("${local.opensearch_config.source_path}/${local.opensearch_config.package_filename}")

}
##########################
resource "aws_opensearch_package" "de_canada_opensearch_abbreviations" {
  package_name = local.opensearch_config.package_name
  package_source {
    s3_bucket_name = module.de_canada_open_search_s3.bucket_id
    s3_key         = aws_s3_object.upload_opensearch_package_config.key
  }
  package_type = "TXT-DICTIONARY"
}

resource "aws_opensearch_package_association" "opensearch_domain_association" {
  package_id  = aws_opensearch_package.de_canada_opensearch_abbreviations.id
  domain_name = aws_opensearch_domain.oe_aos.domain_name
}