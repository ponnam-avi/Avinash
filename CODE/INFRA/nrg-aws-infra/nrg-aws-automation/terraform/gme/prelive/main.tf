####################
# Get Terraform state from infrastructure-gme-prelive workspace
####################
data "terraform_remote_state" "infrastructure_gme" {
  backend = "remote"
  config = {
    organization = "nrg-digital"
    workspaces = {
      name = "infrastructure-gme-prelive"
    }
  }
}

####################
# Get Terraform State from infrastructure-nrg-shared-network Workspace
####################
data "terraform_remote_state" "nrg_shared_network_infrastructure_workspace" {
  backend = "remote"
  config = {
    organization = "nrg-digital"
    workspaces = {
      name = "infrastructure-nrg-shared-network-prelive"
    }
  }
}

module gme_application{
  source = "../../nrg-digital-commons/modules/nrg-digital-brand-oe-oam-app"

  # Environment & Tags
  app_display_name = "GME"
  company_name = local.company
  brand_name = local.brand
  zone_prefix = local.zone_prefix
  aws_account_id = local.aws_account_id.gme
  environment = local.environment
  ccoe_naming_standards = local.ccoe_naming_standards
  common_tags = local.common_tags
  common_name_prefix = local.common_name_prefix
  aws_region = local.aws_region
  cross_acct_role_policy_type = local.policy_type
  private_zone_id = data.terraform_remote_state.nrg_shared_network_infrastructure_workspace.outputs.gme_prelive_private_zone_id

  # Create folders under SAM Bucket
  sam_bucket_folder_paths = local.sam_bucket_folder_paths
  
  # OE API Gateway
  create_api_gateways = ["${local.oe_api_gw_domain_name}", "${local.oam_api_gw_domain_name}", "${local.account_api_gw_domain_name}"]

  create_static_assets_cloudfronts = [{
    cloudfront_app_name = "shop" 
    site_domain_name = local.shop_site_domain_name
    s3_ops_config_folder = local.s3_gme_shop_ops_config_folder
    website_config_index_suffix = "index.html"
    cf_s3_origin_default_cache_policy_id = aws_cloudfront_cache_policy.gme-cf-s3-origin-cache-policy.id
    cf_s3_origin_robots_cache_policy_id = aws_cloudfront_cache_policy.gme-cf-s3-origin-cache-policy.id
    cf_s3_origin_favicon_cache_policy_id = aws_cloudfront_cache_policy.gme-cf-s3-origin-cache-policy.id
    cf_custom_error_response = [{
        error_caching_min_ttl = "10"
        error_code            = "404"
        response_code         = "200"
        response_page_path    = "/index.html"
    }]
  },{
    cloudfront_app_name = "signup"
    site_domain_name = local.signup_site_domain_name
    s3_ops_config_folder = local.s3_gme_signup_ops_config_folder
    website_config_index_suffix = "index.html"
    cf_s3_origin_default_cache_policy_id = aws_cloudfront_cache_policy.gme-cf-s3-origin-cache-policy.id
    cf_s3_origin_robots_cache_policy_id = aws_cloudfront_cache_policy.gme-cf-s3-origin-cache-policy.id
    cf_s3_origin_favicon_cache_policy_id = aws_cloudfront_cache_policy.gme-cf-s3-origin-cache-policy.id
    cf_custom_error_response = [{
        error_caching_min_ttl = "10"
        error_code            = "404"
        response_code         = "200"
        response_page_path    = "/index.html"
    }]
  },{
    cloudfront_app_name = "oam"
    site_domain_name = local.oam_site_domain_name
    s3_ops_config_folder = local.s3_gme_oam_ops_config_folder
    website_config_index_suffix = "index.html"
    cf_s3_origin_default_cache_policy_id = aws_cloudfront_cache_policy.gme-cf-s3-origin-cache-policy.id
    cf_s3_origin_robots_cache_policy_id = aws_cloudfront_cache_policy.gme-cf-s3-origin-cache-policy.id
    cf_s3_origin_favicon_cache_policy_id = aws_cloudfront_cache_policy.gme-cf-s3-origin-cache-policy.id
    cf_custom_error_response = [{
        error_caching_min_ttl = "10"
        error_code            = "404"
        response_code         = "200"
        response_page_path    = "/index.html"
    }]
    },{
    cloudfront_app_name = "signup-east"
    lae_maintenance_and_redirects_function_name = "${local.common_name_prefix}-signup-east-lae-maintenance-and-redirects-fn"
    site_domain_name = local.signup_east_site_domain_name
    s3_ops_config_folder = local.s3_gme_signup_east_ops_config_folder
    s3_static_assets_bucket_name = "${local.ccoe_naming_standards.site}-s3-${local.environment}-${local.brand}-signup-east-sa"
    website_config_index_suffix = "index.html"
    cf_s3_origin_default_cache_policy_id = aws_cloudfront_cache_policy.gme-cf-s3-origin-cache-policy.id
    cf_s3_origin_robots_cache_policy_id = aws_cloudfront_cache_policy.gme-cf-s3-origin-cache-policy.id
    cf_s3_origin_favicon_cache_policy_id = aws_cloudfront_cache_policy.gme-cf-s3-origin-cache-policy.id
    cf_custom_error_response = [{
        error_caching_min_ttl = "10"
        error_code            = "404"
        response_code         = "200"
        response_page_path    = "/index.html"
    }]
  },{
    cloudfront_app_name = "account"
    site_domain_name = local.account_site_domain_name
    s3_ops_config_folder = local.s3_gme_account_ops_config_folder
    website_config_index_suffix = "index.html"
    cf_s3_origin_default_cache_policy_id = aws_cloudfront_cache_policy.gme-cf-s3-origin-cache-policy.id
    cf_s3_origin_robots_cache_policy_id = aws_cloudfront_cache_policy.gme-cf-s3-origin-cache-policy.id
    cf_s3_origin_favicon_cache_policy_id = aws_cloudfront_cache_policy.gme-cf-s3-origin-cache-policy.id
    cf_custom_error_response = [{
        error_caching_min_ttl = "10"
        error_code            = "404"
        response_code         = "200"
        response_page_path    = "/index.html"
    }]
}]

  create_gateway_vpc_endpoints = {
    vpc_id = data.terraform_remote_state.infrastructure_gme.outputs.vpc_id
    route_table_ids = [data.terraform_remote_state.infrastructure_gme.outputs.vpc_default_route_table_id]
    service_names = ["s3"]
  }

  create_interface_vpc_endpoints = {
    vpc_id = data.terraform_remote_state.infrastructure_gme.outputs.vpc_id
    private_dns_enabled = true
    subnet_ids = values(data.terraform_remote_state.infrastructure_gme.outputs.vpc_endpoint_subnets)
    service_names = ["ssm","secretsmanager", "logs", "execute-api" ] //e.g. ssm, secretsmanager, logs
  }

  resources_for_parameter_store_access_policy = ["arn:aws:ssm:${local.aws_region}:${local.aws_account_id.gme}:parameter/app/*"]
  //resources_for_secrets_manager_access_policy = ["arn:aws:secretsmanager:${local.aws_region}:${local.aws_account_id.gme}:secret:secrets/kv/spec/*"]
  resources_for_secrets_manager_access_policy = ["arn:aws:secretsmanager:${local.aws_region}:${local.aws_account_id.gme}:secret:secrets/kv/gme/*"]

  app_lambda_execution_role_inline_policies_additional = {
    "Lambda_SES_Access" = data.aws_iam_policy_document.lambda_execution_role_ses_access.json
  }
}

data "aws_iam_policy_document" "lambda_execution_role_ses_access" {
    version = "2012-10-17"

    statement {
      sid     = "sesSendMailRoles"
      effect  = "Allow"
      actions = ["SES:SendRawEmail","SES:SendEmail"]
      resources = ["arn:aws:ses:us-east-1:627895539472:identity/*"]
    }
  }

####################
# Cache policy to be used with CloudFront for S3 Origin
####################
resource "aws_cloudfront_cache_policy" "gme-cf-s3-origin-cache-policy" {
  name        = "${local.common_name_prefix}-gme-cf-s3-origin-cache-policy"
  comment     = "GME Cloudfront cache policy for S3 Ops Assets and Static Assets origins"
  default_ttl = 1800
  max_ttl     = 1800
  min_ttl     = 1800
  parameters_in_cache_key_and_forwarded_to_origin {
    enable_accept_encoding_brotli = true
    enable_accept_encoding_gzip	= true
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
