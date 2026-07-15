locals {
  create_logs_bucket = var.create_logs_bucket || length(var.create_static_assets_cloudfronts) > 0 ? true : false
  create_sam_artifacts_bucket = var.create_sam_artifacts_bucket || length(var.sam_bucket_folder_paths) > 0 ? true : false

  s3_read_actions = ["s3:Get*"]
  s3_getobject_actions = ["s3:GetObject"]
  s3_listbucket_actions = ["s3:ListBucket"]
  s3_write_actions = [
    "s3:DeleteObject*",
    "s3:PutObject*"
  ]
  api_gateway_actions = [
    "apigateway:*"
  ]
  cloudwatch_log_write_actions = [
    "logs:CreateLogGroup",
    "logs:CreateLogStream",
    "logs:PutLogEvents",
    "logs:DescribeLogStreams"
  ]
  lambda_actions = [
    "lambda:DeleteFunction",
    "lambda:InvokeFunction",
    "lambda:ListVersionsByFunction"
  ]
  secrets_manager_read_actions = [
    "secretsmanager:DescribeSecret",
    "secretsmanager:GetRandomPassword",
    "secretsmanager:GetSecretValue",
    "secretsmanager:ListSecrets"
  ]

  # Settings used to define custom IAM policies for application specific service accounts
  environment_account_managed_policies = [
    "service-role/AWSLambdaBasicExecutionRole",
    "service-role/AWSLambdaVPCAccessExecutionRole"
  ]
  ssm_read_actions = [
    "ssm:GetParameters",
    "ssm:GetParameter",
    "ssm:GetParametersByPath",
    "ssm:DescribeParameters"
  ]
  iam_pass_role_actions = [
    "iam:PassRole"
  ]
  app_security_group_map = {
    http = {
      port        = 80
      protocol    = "tcp"
      description = "Allow HTTP traffic"
    },
    https = {
      port        = 443
      protocol    = "tcp"
      description = "Allow HTTPS traffic"
    }
  }
  nrg_network_cidr = "10.0.0.0/8"
  param_store_access_inline_policy = length(var.resources_for_parameter_store_access_policy) > 0 ? {"${title(var.brand_name)}_ParameterStore_Access"         = data.aws_iam_policy_document.app_parameter_store_access_policy_doc[0].json} : {}
  secret_manager_access_inline_policy = length(var.resources_for_secrets_manager_access_policy) > 0 ? {"${title(var.brand_name)}_SecretsManager_Access"         = data.aws_iam_policy_document.app_secrets_manager_access_policy_doc[0].json} : {}
}

####################
# Get Terraform State from infrastructure-nrg-shared-network Workspaceapp_secrets_manager_access_policy_doc

####################
data "terraform_remote_state" "nrg_shared_network_infrastructure_workspace_core" {
  backend = "remote"
  config = {
    organization = "nrg-digital"
    workspaces = {
      name = "infrastructure-nrg-shared-network-core"
    }
  }
}

module "sam-artifacts-s3" {
    count = local.create_sam_artifacts_bucket ? 1 : 0
    source = "../nrg-digital-private-bucket"
    bucket_id = "${var.ccoe_naming_standards.site}-s3-${var.environment}-${var.brand_name}-sam-artifacts"
    lifecycle_rule_id = "${var.brand_name}-sam-artifacts"
    lifecycle_rule_status = "Enabled"
    lifecycle_rule_noncurrent_version_expiration_days = 30
    tags =  merge(var.common_tags, {
        Name = "${var.common_name_prefix}-s3-sam-artifacts"
        OWResourceName = "${var.ccoe_naming_standards.cloud_provider}-${var.common_name_prefix}-s3-sam-artifacts"
    }) 
}

resource "aws_s3_object" "app_sam_artifacts_folders" {
  for_each = var.sam_bucket_folder_paths
  bucket       = module.sam-artifacts-s3[0].bucket_id
  acl          = "private"
  key          = "${each.value}"
  content_type = "application/x-directory"
}

module "logs_s3" {
    count = local.create_logs_bucket ? 1 : 0
    source = "../nrg-digital-private-bucket"
    bucket_id = "${var.ccoe_naming_standards.site}-s3-${var.environment}-${var.brand_name}-logs"
    versioning_configuration_status = "Suspended"
    lifecycle_rule_id = "${var.brand_name}-logs"
    lifecycle_rule_status = "Enabled"
    lifecycle_rule_noncurrent_version_expiration_days = 21
    tags =  merge(var.common_tags,{
      Name           = "${var.common_name_prefix}-s3-logs"
      OWResourceName = "${var.ccoe_naming_standards.cloud_provider}-${var.common_name_prefix}-s3-logs"
    })
}

module "digital_ops_assets_s3" {
    count = length(var.create_static_assets_cloudfronts) > 0 ? 1 : 0
    source = "../nrg-digital-private-bucket"
    bucket_id = "${var.ccoe_naming_standards.site}-s3-${var.environment}-${var.brand_name}-digital-ops-assets"
    versioning_configuration_status = "Enabled"
    lifecycle_rule_id = "${var.brand_name}-ops-assets"
    lifecycle_rule_status = "Enabled"
    lifecycle_rule_noncurrent_version_expiration_days = 21
    tags =  merge(var.common_tags,{
      Name           = "${var.common_name_prefix}-s3-ops-assets"
      OWResourceName = "${var.ccoe_naming_standards.cloud_provider}-${var.common_name_prefix}-s3-ops-assets"
    })
}

module "oe_artifacts_s3" {
    count = var.create_oe_artifacts_bucket ? 1 : 0
    source = "../nrg-digital-private-bucket"
    bucket_id = "${var.ccoe_naming_standards.site}-s3-${var.environment}-${var.brand_name}-enrollment-artifacts"
    versioning_configuration_status = "Suspended"
    tags =  merge(var.common_tags,{
      Name           = "${var.common_name_prefix}-s3-enrollment-artifacts"
      OWResourceName = "${var.ccoe_naming_standards.cloud_provider}-${var.common_name_prefix}-s3-enrollment-artifacts"
    })
}

module "app_static_assets_s3s" {
    source = "../nrg-digital-private-bucket"
    for_each = { for sa_cloudfront in var.create_static_assets_cloudfronts : sa_cloudfront.cloudfront_app_name => sa_cloudfront }

    bucket_id = "${each.value.s3_static_assets_bucket_name}" != "" ?  "${each.value.s3_static_assets_bucket_name}" : "${var.ccoe_naming_standards.site}-s3-${var.environment}-${var.brand_name}-${each.key}-static-assets"
    
    versioning_configuration_status = "Enabled"
    lifecycle_rule_id = "${var.brand_name}-${each.key}-static-assets"
    lifecycle_rule_status = "Enabled"
    lifecycle_rule_noncurrent_version_expiration_days = 21
    tags = merge(var.common_tags, {
        Name = "${var.common_name_prefix}-s3-${each.key}-static-assets"
        OWResourceName = "${var.ccoe_naming_standards.cloud_provider}-${var.common_name_prefix}-s3-${each.key}-static-assets"
    })
    website_config_index_suffix = "${each.value.website_config_index_suffix}"
}

####################
# Invoke Module to create WAF for API Gateways
####################
module "api_gw_waf" {
  count = length(var.create_api_gateways) > 0 ? 1 : 0
  source = "../../../modules/waf"

  common_name_prefix = "${var.common_name_prefix}-apigw"
  common_tags        = var.common_tags
  description        = "API Gateway WAF ACL for ${var.app_display_name} APIs"
  scope              = "REGIONAL"
  ip_address_version = "IPV4"
  ip_addresses = concat(
    data.terraform_remote_state.nrg_shared_network_infrastructure_workspace_core.outputs.waf_nrg_ip_list, var.additional_waf_nrg_ip_list
  )
}

module "app_api_gateways" {
    source = "../nrg-digital-rest-api-gateway"
    for_each = var.create_api_gateways
    api_gw_name = "${var.common_name_prefix}-${each.value}-apigw"
    api_gw_external_domain_name = var.create_api_gw_external_custom_domains != null && var.create_api_gw_external_custom_domains[each.value] != null ? var.create_api_gw_external_custom_domains[each.value].api_gw_external_domain_name : ""
    api_gw_external_cert_arn    = var.create_api_gw_external_custom_domains != null && var.create_api_gw_external_custom_domains[each.value] != null ? var.create_api_gw_external_custom_domains[each.value].api_gw_external_cert_arn : ""
    api_gw_tags = merge(var.common_tags,{
        Name           = "${var.common_name_prefix}-${each.value}-apigw"
        OWResourceName = "${var.ccoe_naming_standards.cloud_provider}-${var.common_name_prefix}-${each.value}-apigw"
    })
    api_gw_domain_name = "${each.value}.${var.zone_prefix}.${var.root_domain}"
    api_gw_domain_tags = merge(var.common_tags, {
        Name           = "${var.common_name_prefix}-${each.value}-apigw-custom-domain"
        OWResourceName = "${var.ccoe_naming_standards.cloud_provider}-${var.common_name_prefix}-${each.value}-apigw-custom-domain"
    })
    zone_id = "${var.private_zone_id}"
    cert_domain_name = "${each.value}.${var.zone_prefix}.${var.root_domain}"
    api_gw_cert_tags = merge(var.common_tags,{
        Name           = "${var.common_name_prefix}-${each.value}-apigw-cert"
        OWResourceName = "${var.ccoe_naming_standards.cloud_provider}-${var.common_name_prefix}-${each.value}-apigw-cert"
    })
}

resource "aws_s3_object" "app_ops_config_folders" {
  for_each = { for sa_cloudfront in var.create_static_assets_cloudfronts : sa_cloudfront.cloudfront_app_name => sa_cloudfront }
  bucket       = module.digital_ops_assets_s3[0].bucket_id
  acl          = "private"
  key          = "${each.value.s3_ops_config_folder}/"
  content_type = "application/x-directory"
}

module "lambda_at_edge_execution_role" {
  source = "../cross-account-role"
  count = var.create_lambda_at_edge_execution_role ? 1 : 0  // Making sure duplicate lae execution role is not created if arn is passed.
  role_name        = "svc-${var.company_name}-${var.brand_name}-lambda-at-edge-execution-role-${var.environment}"
  role_description = "${var.app_display_name} Lambda@Edge Execution Role"

  trusted_arns = [
    "lambda.amazonaws.com",
    "edgelambda.amazonaws.com"
  ]

  policy_type = var.cross_acct_role_policy_type
  inline_policies = merge({        
    "${title(var.brand_name)}_LAE_CloudWatch_Logs_Access"        = data.aws_iam_policy_document.lae_cloudwatch_logs_access_policy_doc.json    
   }, var.app_lambda_at_edge_execution_role_inline_policies_additional)
}

module "app_lae_maintenance_and_redirects" {
    source = "../nrg-digital-lae-ops"    
       
    for_each = { for sa_cloudfront in var.create_static_assets_cloudfronts : sa_cloudfront.cloudfront_app_name => sa_cloudfront }        
    template_filename = "lae-maintenance-and-redirects"
    template_file_map = {
        TTLInMilliSecs      = 5000,
        OpsBucketPath       = "${module.digital_ops_assets_s3[0].bucket_id}",
        MaintenanceJsonFile = "${each.value.s3_ops_config_folder}/maintenance.conf",
        MaintenanceHtmlFile = "${each.value.s3_ops_config_folder}/maintenance.html",
        RedirectsJsonFile   = "${each.value.s3_ops_config_folder}/redirects.conf",
        VanitiesJsonFile    = "${each.value.s3_ops_config_folder}/vanities.conf"
    }
    function_name = "${each.value.lae_maintenance_and_redirects_function_name}" != "" ? "${each.value.lae_maintenance_and_redirects_function_name}" : "${var.common_name_prefix}-${each.key}-lae-maintenance-and-redirects-function"
    lae_execution_role_arn = var.lambda_at_edge_execution_role_arn != "" ? var.lambda_at_edge_execution_role_arn : module.lambda_at_edge_execution_role[0].role_arn
    function_handler_name = "${var.zone_prefix}-${each.key}-lae-maintenance-and-redirects"
    function_tags = merge(var.common_tags,{
      Name           = "${var.common_name_prefix}-${each.key}-lae-maintenance-and-redirects-function"
      OWResourceName = "${var.ccoe_naming_standards.cloud_provider}-${var.common_name_prefix}-${each.key}-lae-maintenance-and-redirects-function"
    })
}

module "app_lae_add_security_headers" {
    source = "../nrg-digital-lae-ops"
    for_each = { for sa_cloudfront in var.create_static_assets_cloudfronts : sa_cloudfront.cloudfront_app_name => sa_cloudfront }
    template_filename = "lae-add-security-headers"
    template_file_map = {
        TTLInMilliSecs     = 5000,
        OpsBucketPath      = "${module.digital_ops_assets_s3[0].bucket_id}",
        HttpHeaderJsonFile = "${each.value.s3_ops_config_folder}/http_headers.conf"
    }
    function_name = "${each.value.lae_add_security_headers_function_name}" != "" ? "${each.value.lae_add_security_headers_function_name}" : "${var.common_name_prefix}-${each.key}-lae-add-security-headers-function"
    lae_execution_role_arn = var.lambda_at_edge_execution_role_arn != "" ? var.lambda_at_edge_execution_role_arn : module.lambda_at_edge_execution_role[0].role_arn
    function_handler_name = "${var.zone_prefix}-${each.key}-lae-add-security-headers"
    function_tags = merge(var.common_tags,{
      Name           = "${var.common_name_prefix}-${each.key}-lae-add-security-headers-function"
      OWResourceName = "${var.ccoe_naming_standards.cloud_provider}-${var.common_name_prefix}-${each.key}-lae-add-security-headers-function"
    })
}

module "app_lae_index_rewrite" {
    source = "../nrg-digital-lae-ops"
    for_each = { for sa_cloudfront in var.create_static_assets_cloudfronts : sa_cloudfront.cloudfront_app_name => sa_cloudfront }
    template_filename = "lae-index-rewrite"
    template_file_map = {}
    function_name = "${each.value.lae_index_rewrite_function_name}" != "" ? "${each.value.lae_index_rewrite_function_name}" : "${var.common_name_prefix}-${each.key}-lae-index-rewrite-function"
    lae_execution_role_arn = var.lambda_at_edge_execution_role_arn != "" ? var.lambda_at_edge_execution_role_arn : module.lambda_at_edge_execution_role[0].role_arn
    function_handler_name = "${var.zone_prefix}-${each.key}-lae-index-rewrite"
    function_tags = merge(var.common_tags,{
      Name           = "${var.common_name_prefix}-${each.key}-lae-index-rewrite-function"
      OWResourceName = "${var.ccoe_naming_standards.cloud_provider}-${var.common_name_prefix}-${each.key}-lae-index-rewrite-function"
    })
}

module "cloudfront_waf" {
  source = "../../../modules/waf"

  common_name_prefix = "${var.common_name_prefix}-cloudfront"
  common_tags        = var.common_tags
  scope              = "CLOUDFRONT"
  ip_address_version = "IPV4"
  ip_addresses = concat(
    data.terraform_remote_state.nrg_shared_network_infrastructure_workspace_core.outputs.waf_nrg_ip_list, var.additional_waf_nrg_ip_list
  )
}

module "sns_topics" {
  source  = "terraform-aws-modules/sns/aws"
  #version = "5.0.1"

  for_each = var.create_sns_topics
  name    = "${var.common_name_prefix}-${each.key}-sns-topic"

    tags = merge(var.common_tags,{
      Name           = "${var.common_name_prefix}-${each.key}-sns-topic-name"
      OWResourceName = "${var.ccoe_naming_standards.cloud_provider}-${var.common_name_prefix}-${each.key}-sns-topic-name"
    }) 
}

module "sqs_queue" {
  source           = "terraform-aws-modules/sqs/aws"
  #version          = "4.2.1"

  for_each         = {for sa_sqs in var.create_sqs_queues : sa_sqs.sqs_name => sa_sqs}
  
  name                       = "${var.common_name_prefix}-${each.key}-queue"
  delay_seconds              = "${each.value.queue_delay_seconds}"
  max_message_size           = "${each.value.max_message_size}"
  message_retention_seconds  = "${each.value.message_retention_seconds}"
  visibility_timeout_seconds = "${each.value.visibility_timeout_seconds}"
  sqs_managed_sse_enabled    = "${each.value.sqs_managed_sse_enabled}"
  receive_wait_time_seconds  = "${each.value.receive_wait_time_seconds}"

  create_dlq                     = "${each.value.create_dlq}"
  dlq_name                       = "${var.common_name_prefix}-${each.key}-dl-queue"
  dlq_delay_seconds              = "${each.value.dlq_delay_seconds}"
  dlq_message_retention_seconds  = "${each.value.dlq_message_retention_seconds}"
  dlq_visibility_timeout_seconds = "${each.value.dlq_visibility_timeout_seconds}"
  dlq_receive_wait_time_seconds  = "${each.value.dlq_receive_wait_time_seconds}"
  dlq_sqs_managed_sse_enabled    = "${each.value.dlq_sqs_managed_sse_enabled}"


  redrive_policy = {
    maxReceiveCount = "${each.value.redrive_policy_max_receive_count}"
  }

  tags = merge(var.common_tags,{
      Name           = "${var.common_name_prefix}-${each.key}-queue"
      OWResourceName = "${var.ccoe_naming_standards.cloud_provider}-${var.common_name_prefix}-${each.key}-queue"
    })

  dlq_tags = merge(var.common_tags,
    {
      Name           = "${var.common_name_prefix}-${each.key}-dlq-queue"
      OWResourceName = "${var.ccoe_naming_standards.cloud_provider}-${var.common_name_prefix}-${each.key}-dlq-queue"
    }
  )
}

####################
# Cache policy to be used with CloudFront for S3 Origin
####################
resource "aws_cloudfront_cache_policy" "cf-s3-origin-cache-policy" {
  name        = "${var.common_name_prefix}-cf-s3-origin-cache-policy"
  comment     = "Default cache policy for ${var.app_display_name} Cloudfront behaviors"
  default_ttl = 1800
  max_ttl     = 1800
  min_ttl     = 1800
  parameters_in_cache_key_and_forwarded_to_origin {
    cookies_config {
      cookie_behavior = "none"
    }
    headers_config {
      header_behavior = "none"
    }
    query_strings_config {
      query_string_behavior = "none"
    }
  }
}

module "app_cloudfronts" {
  source = "../nrg-digital-static-assets-cloudfront/"
  for_each = { for sa_cloudfront in var.create_static_assets_cloudfronts : sa_cloudfront.cloudfront_app_name => sa_cloudfront }
  aliases = [each.value.site_domain_name]
  comment = "CloudFront distribution for ${var.app_display_name} ${title(each.key)}"
  waf_acl_arn = var.cf_waf_acl_arn != "" ? var.cf_waf_acl_arn : module.cloudfront_waf.waf_acl_arn
  app_bucket_origin_access_control_id = aws_cloudfront_origin_access_control.app_cloudfront_oacs[each.key].id
  app_bucket_domain_name = module.app_static_assets_s3s[each.key].bucket_regional_domain_name
  ops_bucket_origin_access_control_id = aws_cloudfront_origin_access_control.ops_cf_oac[0].id
  ops_bucket_domain_name = module.digital_ops_assets_s3[0].bucket_regional_domain_name
  ops_bucket_config_folder = "${each.value.s3_ops_config_folder}"
  cf_s3_origin_default_cache_policy_id = each.value.cf_s3_origin_default_cache_policy_id == "" ? aws_cloudfront_cache_policy.cf-s3-origin-cache-policy.id : each.value.cf_s3_origin_default_cache_policy_id
  cf_s3_origin_robots_cache_policy_id = each.value.cf_s3_origin_robots_cache_policy_id == "" ? aws_cloudfront_cache_policy.cf-s3-origin-cache-policy.id : each.value.cf_s3_origin_robots_cache_policy_id
  cf_s3_origin_favicon_cache_policy_id = each.value.cf_s3_origin_favicon_cache_policy_id == "" ? aws_cloudfront_cache_policy.cf-s3-origin-cache-policy.id : each.value.cf_s3_origin_favicon_cache_policy_id
  lae_maintenance_and_redirects_fn_arn = module.app_lae_maintenance_and_redirects[each.key].qualified_arn
  lae_index_rewrite_fn_arn = module.app_lae_index_rewrite[each.key].qualified_arn
  lae_add_security_headers_fn_arn = module.app_lae_add_security_headers[each.key].qualified_arn
  logging_bucket_domain_name = length(module.logs_s3) > 0 ? module.logs_s3[0].bucket_domain_name : ""   
  logs_prefix = "${each.key}-cloudfront"
  custom_error_response = each.value.cf_custom_error_response
  cloudfront_tags = merge(var.common_tags, {
    Name           = "${var.common_name_prefix}-${each.key}-cloudfront"
    OWResourceName = "${var.ccoe_naming_standards.cloud_provider}-${var.common_name_prefix}-${each.key}-cloudfront"
  })
  site_domain_name = each.value.site_domain_name
  external_acm_cert_arn = each.value.external_acm_cert_arn != "" ? each.value.external_acm_cert_arn : ""
  certificate_tags = merge(var.common_tags,{
    Name           = "${var.common_name_prefix}-${each.key}-cert"
    OWResourceName = "${var.ccoe_naming_standards.cloud_provider}-${var.common_name_prefix}-${each.key}-cert"
  })
  private_zone_id = "${var.private_zone_id}"
  default_root = "${each.value.website_config_index_suffix}"
  additional_origins_map = "${each.value.additional_origins_map}"
  additional_ordered_cache_behaviors = "${each.value.additional_ordered_cache_behaviors}"
}


resource "aws_cloudfront_origin_access_control" "app_cloudfront_oacs" {
  for_each = { for sa_cloudfront in var.create_static_assets_cloudfronts : sa_cloudfront.cloudfront_app_name => sa_cloudfront }
  name                              = "${module.app_static_assets_s3s[each.key].bucket_id}-s3-${var.aws_region}-amznws"
  description                       = "OAC for Static assets bucket to be used at ${var.app_display_name} ${title(each.key)} Cloudfront"
  origin_access_control_origin_type = "s3"
  signing_behavior                  = "always"
  signing_protocol                  = "sigv4"
}

####################
# Origin Access Control to be used at CloudFront to serve OPS files from S3 bucket. 
####################
resource "aws_cloudfront_origin_access_control" "ops_cf_oac" {
  count = length(var.create_static_assets_cloudfronts) > 0 ? 1 : 0
  name                              = "${module.digital_ops_assets_s3[0].bucket_id}-s3-${var.aws_region}-amznws"
  description                       = "OAC for Digital Ops assets bucket to be used at ${var.app_display_name} Cloudfront"
  origin_access_control_origin_type = "s3"
  signing_behavior                  = "always"
  signing_protocol                  = "sigv4"
}

resource "aws_vpc_endpoint" "app_vpc_gateway_endpoints" {
  # for_each   = var.create_gateway_vpc_endpoints.service_names
  for_each =  try(var.create_gateway_vpc_endpoints.service_names, {})
  vpc_id            = var.create_gateway_vpc_endpoints.vpc_id
  service_name      = "com.amazonaws.${var.aws_region}.${each.key}"
  vpc_endpoint_type = "Gateway"
  route_table_ids   = var.create_gateway_vpc_endpoints.route_table_ids

  tags = merge(var.common_tags,{
      Name           = "${var.common_name_prefix}-vpc-endpoint-${each.key}"
      OWResourceName = "${var.ccoe_naming_standards.cloud_provider}-${var.common_name_prefix}-vpc-endpoint-${each.key}"
  }) 
}

resource "aws_vpc_endpoint" "app_vpc_interface_endpoints" {
  # for_each   = var.create_interface_vpc_endpoints.service_names
  for_each =  try(var.create_interface_vpc_endpoints.service_names, {})
  vpc_id            = var.create_interface_vpc_endpoints.vpc_id
  service_name      = "com.amazonaws.${var.aws_region}.${each.key}"
  vpc_endpoint_type = "Interface"
  private_dns_enabled = var.create_interface_vpc_endpoints.private_dns_enabled
  security_group_ids  = var.create_interface_vpc_endpoints.security_group_ids != null ? var.create_interface_vpc_endpoints.security_group_ids : [aws_security_group.app_sg[0].id]
  subnet_ids          = var.create_interface_vpc_endpoints.subnet_ids

  tags = merge(var.common_tags,{
      Name           = "${var.common_name_prefix}-vpc-endpoint-${each.key}"
      OWResourceName = "${var.ccoe_naming_standards.cloud_provider}-${var.common_name_prefix}-vpc-endpoint-${each.key}"
  }) 
}


#########################################################
############# CUSTOM POLICIES : START ###################
#########################################################
data "aws_iam_policy_document" "ops_assets_policy_doc" {
  count = length(var.create_static_assets_cloudfronts) > 0 ? 1 : 0
  statement {
    sid = "s3OpsAssetsReadAccess"
    actions = local.s3_read_actions
    resources = [
      "${module.digital_ops_assets_s3[0].arn}/*",
    ]
    principals {
      type        = "AWS"
      identifiers = [var.lambda_at_edge_execution_role_arn != "" ? var.lambda_at_edge_execution_role_arn : module.lambda_at_edge_execution_role[0].role_arn]
    }
  }
  statement {
    sid = "AllowCloudFrontServicePrincipal"
    actions = local.s3_getobject_actions
    resources = [
      for s3_ops_config_folder in var.create_static_assets_cloudfronts[*].s3_ops_config_folder :
      "${module.digital_ops_assets_s3[0].arn}/${s3_ops_config_folder}/*"
    ]
    principals {
      type        = "Service"
      identifiers = ["cloudfront.amazonaws.com"]
    }
    condition {
      test      = "ForAnyValue:StringEquals"
      variable  = "aws:sourcearn"
      values    = values(module.app_cloudfronts)[*]["cloudfront_distribution_arn"]
    }
  }
}

resource "aws_s3_bucket_policy" "digital_ops_assets_s3_policy" {
  count = length(var.create_static_assets_cloudfronts) > 0 ? 1 : 0
  bucket = module.digital_ops_assets_s3[0].bucket_id
  policy = data.aws_iam_policy_document.ops_assets_policy_doc[0].json
}

data "aws_iam_policy_document" "s3_static_assets_policy_docs" {
  for_each = { for sa_cloudfront in var.create_static_assets_cloudfronts : sa_cloudfront.cloudfront_app_name => sa_cloudfront }
  //count = length(var.create_static_assets_cloudfronts)
  statement {
    sid = "${var.app_display_name}${title(each.key)}S3WWWPolicy"
    actions = local.s3_getobject_actions
    effect = "Allow"
    resources = ["${module.app_static_assets_s3s[each.key].arn}/*"]
    principals {
      type        = "*"
      identifiers = ["*"]
    }
    condition {
      test     = "StringEquals"
      variable = "aws:sourceVpce"
      values   = [aws_vpc_endpoint.app_vpc_gateway_endpoints["s3"].id]
    }
  }
  statement {
    sid = "CloudFrontAccessGet"
    actions = local.s3_getobject_actions
    effect = "Allow"
    resources = [
      "${module.app_static_assets_s3s[each.key].arn}/*"
    ]
    principals {
      type        = "Service"
      identifiers = ["cloudfront.amazonaws.com"]
    }
    condition {
      test      = "ForAnyValue:StringEquals"
      variable  = "aws:sourcearn"
      values    = [module.app_cloudfronts[each.key].cloudfront_distribution_arn]  
    }
  }
  statement {
    sid = "CloudFrontAccessGetandList"
    actions = local.s3_listbucket_actions
    effect = "Allow"
    resources = [
      "${module.app_static_assets_s3s[each.key].arn}"
    ]
    principals {
      type        = "Service"
      identifiers = ["cloudfront.amazonaws.com"]
    }
    condition {
      test      = "ForAnyValue:StringEquals"
      variable  = "aws:sourcearn"
      values    = [module.app_cloudfronts[each.key].cloudfront_distribution_arn]  
    }
  }
}

####################
# Create s3 Bucket Policy for Static assets
####################
resource "aws_s3_bucket_policy" "s3_static_assets_policy" {
  for_each = { for sa_cloudfront in var.create_static_assets_cloudfronts : sa_cloudfront.cloudfront_app_name => sa_cloudfront }
  bucket = module.app_static_assets_s3s[each.key].bucket_id
  policy = data.aws_iam_policy_document.s3_static_assets_policy_docs[each.key].json
}

data "aws_iam_policy_document" "s3_oe_artifacts_policy_doc" {
  count = var.create_oe_artifacts_bucket ? 1 : 0
  statement {
    sid = "Access-to-specific-VPCE-only"

    actions = concat(
      local.s3_read_actions,
      local.s3_write_actions
    )

    resources = ["${module.oe_artifacts_s3[count.index].arn}/*"]

    principals {
      type        = "*"
      identifiers = ["*"]
    }

    condition {
      test     = "StringEquals"
      variable = "aws:sourceVpce"
      values   = [aws_vpc_endpoint.app_vpc_gateway_endpoints["s3"].id]
    }
  }
}

resource "aws_s3_bucket_policy" "oe_artifacts_policy" {
  count = var.create_oe_artifacts_bucket ? 1 : 0
  bucket = module.oe_artifacts_s3[count.index].bucket_id
  policy = data.aws_iam_policy_document.s3_oe_artifacts_policy_doc[count.index].json
}

data "aws_iam_policy_document" "api_gateway_access_policy_docs" {
  version = "2012-10-17"

  statement {
    sid     = "APIGatewayRoles"
    effect  = "Allow"
    actions = local.api_gateway_actions
    resources = concat([
      "arn:aws:apigateway:${var.aws_region}::/apikeys",
      "arn:aws:apigateway:${var.aws_region}::/apikeys/*",
    ],[
      for app_api_gateway_id in values(module.app_api_gateways)[*]["id"] :
      "arn:aws:apigateway:${var.aws_region}::/restapis/${app_api_gateway_id}"
    ],[
      for app_api_gateway_id in values(module.app_api_gateways)[*]["id"] :
      "arn:aws:apigateway:${var.aws_region}::/restapis/${app_api_gateway_id}/*"
    ])
  }
}

data "aws_iam_policy_document" "app_cloudwatch_logs_access_policy_doc" {
  version = "2012-10-17"

  statement {
    sid     = "CloudWatchAccess"
    effect  = "Allow"
    actions = local.cloudwatch_log_write_actions
    resources = [
      aws_cloudwatch_log_group.app_cloudwatch_log_group.arn
    ]
  }
}

data "aws_iam_policy_document" "lae_cloudwatch_logs_access_policy_doc" {
  version = "2012-10-17"

  statement {
    sid     = "CloudWatchAccess"
    effect  = "Allow"
    actions = local.cloudwatch_log_write_actions
    resources = [
      "arn:aws:logs:*:*:*"
    ]
  }
}

####################
# Create CloudWatch log group for apps
####################
resource "aws_cloudwatch_log_group" "app_cloudwatch_log_group" {
  name              = "${var.brand_name}-${var.environment}-log-group"
  retention_in_days = 90

  tags = merge(var.common_tags, {
    Name = "${var.common_name_prefix}-log-group"
  })
}

data "aws_iam_policy_document" "app_lambda_execution_access_policy_doc" {
  version = "2012-10-17"

  statement {
    sid     = "LambdaRoles"
    effect  = "Allow"
    actions = local.lambda_actions
    resources = [
      "arn:aws:lambda:${var.aws_region}:${var.aws_account_id}:function:*"
    ]
  }
}

####################
# Invoke Module to create CloudWatch log role for API Gateway
####################
module "app_api_gw_cloudwatch_role" {
  source           = "../cross-account-role"
  role_name        = "${var.company_name}-${var.brand_name}-api-gw-cloudwatch-log-role-${var.environment}"
  role_description = "${var.app_display_name} Account CloudWatch Log Role"

  trusted_arns = [
    "apigateway.amazonaws.com"
  ]
  policy_type          = var.cross_acct_role_policy_type
  managed_policy_names = ["service-role/AmazonAPIGatewayPushToCloudWatchLogs"]
  inline_policies      = {}
}


####################
# Setup Cloudwatch Logging for API Gateway
#
# Note: This only needs to be done once per AWS account as it is an account level setting. First project that uses API Gateway should setup.
####################
resource "aws_api_gateway_account" "cloudwatch_logs" {
  count = length(var.create_api_gateways) > 0 ? 1 : 0
  cloudwatch_role_arn = module.app_api_gw_cloudwatch_role.role_arn
}

data "aws_iam_policy_document" "app_lambda_cloudwatch_access_policy_doc" {
  statement {
    actions = [
      "logs:DescribeLogGroups",
      "logs:PutRetentionPolicy"
    ]
    resources = ["arn:aws:logs:${var.aws_region}:${var.aws_account_id}:log-group/aws/lambda/*"]
  }
}

data "aws_iam_policy_document" "app_parameter_store_access_policy_doc" {
  count = length(var.resources_for_parameter_store_access_policy) > 0 ? 1 : 0
  version = "2012-10-17"

  statement {
    sid     = "SSMRead"
    effect  = "Allow"
    actions = local.ssm_read_actions
    resources = var.resources_for_parameter_store_access_policy
    /*[
      "arn:aws:ssm:${var.aws_region}:${var.aws_account_id}:parameter/${var.company_name}-${var.brand_name}-${var.environment}/oe/*",
      "arn:aws:ssm:${var.aws_region}:${var.aws_account_id}:parameter/app/*"
    ]*/
  }
}

data "aws_iam_policy_document" "app_secrets_manager_access_policy_doc" {
  count = length(var.resources_for_secrets_manager_access_policy) > 0 ? 1 : 0
  version = "2012-10-17"

  statement {
    sid     = "SecretManagerRead"
    effect  = "Allow"
    actions = local.secrets_manager_read_actions
    resources = var.resources_for_secrets_manager_access_policy
    /*[
      "arn:aws:secretsmanager:${var.aws_region}:${var.aws_account_id}:secret:secrets/kv/spec/*"
    ]*/
  }
}



####################
# Invoke Module to create Lambda Deploy Role
####################
module "app_lambda_deploy_role" {
  source           = "../cross-account-role"
  role_name        = "svc-${var.brand_name}-lambda-deploy-role-${var.environment}"
  role_description = "${var.app_display_name} Lambda Deploy Role"

  trusted_arns = [
    "lambda.amazonaws.com",
    "edgelambda.amazonaws.com",
    "apigateway.amazonaws.com"
  ]

  policy_type          = var.cross_acct_role_policy_type
  managed_policy_names = local.environment_account_managed_policies
  inline_policies = merge({
    "${title(var.brand_name)}_AccountAPIGateway_Access" = data.aws_iam_policy_document.api_gateway_access_policy_docs.json
    "${title(var.brand_name)}_Lambda_Access"            = data.aws_iam_policy_document.app_lambda_execution_access_policy_doc.json
    "${title(var.brand_name)}_IAMPassRole_Access"       = data.aws_iam_policy_document.app_iam_passrole_access_policy_doc.json   
  }, {
     
  },local.param_store_access_inline_policy, var.app_lambda_deploy_role_inline_policies_additional)
}

####################
# Invoke Module to create Lambda Execution Role
####################
module "app_lambda_execution_role" {
  source           = "../cross-account-role"
  role_name        = "svc-${var.brand_name}-lambda-execution-role-${var.environment}"
  role_description = "${var.app_display_name} Lambda Execution Role"

  trusted_arns = [
    "lambda.amazonaws.com",
    "edgelambda.amazonaws.com",
    "apigateway.amazonaws.com"
    ]

  policy_type          = var.cross_acct_role_policy_type
  managed_policy_names = local.environment_account_managed_policies
  inline_policies = merge({
    "${title(var.brand_name)}_APIGateway_Access"             = data.aws_iam_policy_document.api_gateway_access_policy_docs.json
    "${title(var.brand_name)}_Lambda_Access"                 = data.aws_iam_policy_document.app_lambda_execution_access_policy_doc.json
    "${title(var.brand_name)}_CloudWatch_Logs_Access"        = data.aws_iam_policy_document.app_cloudwatch_logs_access_policy_doc.json
    "${title(var.brand_name)}_Lambda_CloudWatch_Logs_Access" = data.aws_iam_policy_document.app_lambda_cloudwatch_access_policy_doc.json
   }, local.param_store_access_inline_policy, local.secret_manager_access_inline_policy, var.app_lambda_execution_role_inline_policies_additional)
}

data "aws_iam_policy_document" "app_iam_passrole_access_policy_doc" {
  version = "2012-10-17"

  statement {
    sid     = "PassRoleAccess"
    effect  = "Allow"
    actions = local.iam_pass_role_actions
    resources = [
      module.app_lambda_deploy_role.role_arn,
      module.app_lambda_execution_role.role_arn
    ]
  }
}

####################
# Create App Security Group 
####################
resource "aws_security_group" "app_sg" {
  count = var.create_interface_vpc_endpoints != null ? 1 : 0
  name   = "${var.brand_name}-app-${var.environment}-sg"
  vpc_id = var.create_interface_vpc_endpoints.vpc_id


  dynamic "ingress" {
    for_each = local.app_security_group_map

    content {
      description = ingress.key
      from_port   = ingress.value.port
      to_port     = ingress.value.port
      protocol    = ingress.value.protocol
      cidr_blocks = [
        local.nrg_network_cidr
      ]
    }
  }
  egress {
    protocol    = "-1"
    cidr_blocks = ["0.0.0.0/0"]
    from_port   = 0
    to_port     = 0
  }

  tags = merge(var.common_tags, {
    Name           = "${var.common_name_prefix}-app-sg"
    OWResourceName = "${var.ccoe_naming_standards.cloud_provider}-${var.common_name_prefix}-app-sg"
  })
}

##
# This allows creation of a set of cognito pools needed for OAM
## 
module "app_cognito_pools" {
  source                   = "../nrg-digital-cognito/"
  for_each                 = { for cognito in var.create_cognito_pools : cognito.app_module => cognito }
  common_name_prefix       = var.common_name_prefix
  app_module               = each.value.app_module
  auto_verified_attributes = each.value.auto_verified_attributes
  email_sending_account    = each.value.email_sending_account
  source_email_arn         = each.value.source_email_arn
  from_email_address       = each.value.from_email_address
  reply_to_email_address   = each.value.reply_to_email_address
  email_subject            = each.value.email_subject
  email_message            = each.value.email_message
  invitation_email_subject = each.value.invitation_email_subject
  invitation_email_message = each.value.invitation_email_message
  invitation_sms_message   = each.value.invitation_sms_message
  lambda_config            = each.value.lambda_config
  string_schemas           = each.value.string_schemas
  recovery_mechanisms      = each.value.recovery_mechanisms
  cognito_tags             = merge(var.common_tags, {
    Name           = "${var.common_name_prefix}-${each.key}-cognito-pool"
    OWResourceName = "${var.ccoe_naming_standards.cloud_provider}-${var.common_name_prefix}-${each.key}-cognito-pool"
  })
}

####################
# Create Secret for Application's JWT Token
####################
resource "aws_secretsmanager_secret" "app_jwt_creds" {
  count = var.create_jwt_creds ? 1 : 0
  name                    = "secrets/kv/app/jwt-creds"
  description             = "App JWT User Creds"
  recovery_window_in_days = 10

  tags = merge(
    var.common_tags,
    {
      Name           = "${var.common_name_prefix}-app-jwt-creds"
      OWResourceName = "${var.ccoe_naming_standards.cloud_provider}-${var.common_name_prefix}-app-jwt-creds"
    }
  )
}

resource "aws_secretsmanager_secret_version" "app_jwt_creds_version" {
  count = var.create_jwt_creds ? 1 : 0
  secret_id     = aws_secretsmanager_secret.app_jwt_creds[count.index].id
  secret_string = random_password.app_jwt_password[count.index].result
}

resource "random_password" "app_jwt_password" {
  count = var.create_jwt_creds ? 1 : 0
  length  = 16
  special = true

  # Ensure /, @, ", and ' ' are not used, as they are invalid DB passwords
  override_special = "!#$%&*()-_=+[]{}<>:?"
}

####################
# Create Common Secrets for various Application needs
####################
resource "aws_secretsmanager_secret" "app_common_creds" {
  count = var.create_common_creds ? 1 : 0
  name                    = "secrets/kv/app/common-creds"
  description             = "Common Secrets for various Application needs"  
  recovery_window_in_days = 30

  tags = merge(
    var.common_tags,
    {
      Name = "${var.common_name_prefix}-common-creds"
    },
    {
      OWResourceName = "${var.ccoe_naming_standards.cloud_provider}-${var.common_name_prefix}-common-creds"
    }
  )
}

resource "aws_secretsmanager_secret_version" "app_common_creds_version" {
  count = var.create_common_creds ? 1 : 0
  secret_id     = aws_secretsmanager_secret.app_common_creds[count.index].id
  secret_string = "replace-with-custom-header-details-in-AWS-Console"
}

####################
# Create Common Admin Secrets. These are NOT for Application access
####################
resource "aws_secretsmanager_secret" "admin_creds" {
  name                    = "secrets/kv/admin-creds"
  description             = "Common Admin Secrets. Not meant for application use"  
  recovery_window_in_days = 30

  tags = merge(
    var.common_tags,
    {
      Name = "${var.common_name_prefix}-admin-creds"
    },
    {
      OWResourceName = "${var.ccoe_naming_standards.cloud_provider}-${var.common_name_prefix}-admin-creds"
    }
  )
}

resource "aws_secretsmanager_secret_version" "admin_creds_creds_version" {
  secret_id     = aws_secretsmanager_secret.admin_creds.id
  secret_string = "replace-with-custom-header-details-in-AWS-Console"
}
