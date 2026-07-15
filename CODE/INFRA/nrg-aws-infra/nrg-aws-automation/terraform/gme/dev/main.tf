####################
# Get Terraform state from infrastructure-gme-dev workspace
####################
data "terraform_remote_state" "infrastructure_gme" {
  backend = "remote"
  config = {
    organization = "nrg-digital"
    workspaces = {
      name = "infrastructure-gme-dev"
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
      name = "infrastructure-nrg-shared-network-dev"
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
  private_zone_id = data.terraform_remote_state.nrg_shared_network_infrastructure_workspace.outputs.gme_dev_private_zone_id

  # Create folders under SAM Bucket
  sam_bucket_folder_paths = local.sam_bucket_folder_paths
  
  # OE API Gateway
  create_api_gateways = local.api_gw_domain_name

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

    #additional origin for API gateway
    additional_origins_map = {
      api = {
        domain_name = "${data.aws_api_gateway_rest_api.gme_oam_api.id}.execute-api.${local.aws_region}.amazonaws.com"
        custom_origin_config = {
          http_port                = 80
          https_port               = 443
          origin_protocol_policy   = "https-only"
          origin_ssl_protocols     = ["TLSv1.2"]
        }
      }
    }

    #cache behavior for additional API Gateway origin
    additional_ordered_cache_behaviors = [{
      path_pattern = "/api/*"
      target_origin_id = "api"
      viewer_protocol_policy = "redirect-to-https"
      allowed_methods = ["GET", "HEAD", "OPTIONS", "PUT", "PATCH", "POST", "DELETE"]
      cached_methods = ["GET", "HEAD"]
      compress = true
      use_forwarded_values = false
      cache_policy_id = aws_cloudfront_cache_policy.gme-cf-api-gw-cache-policy.id
      origin_request_policy_id = aws_cloudfront_origin_request_policy.gme-cf-api-gw-origin-request-policy.id
    }]
  },{
    cloudfront_app_name = "signup-east"
    site_domain_name = local.signup_east_site_domain_name
    s3_ops_config_folder = local.s3_gme_signup_east_ops_config_folder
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
  },{
    cloudfront_app_name = "signup-ga"
    site_domain_name = local.signup_ga_site_domain_name
    s3_ops_config_folder = local.s3_gme_signup_ga_ops_config_folder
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
    service_names = ["ssm","secretsmanager", "logs", "execute-api"] //e.g. ssm, secretsmanager, logs
  }

  resources_for_parameter_store_access_policy = ["arn:aws:ssm:${local.aws_region}:${local.aws_account_id.gme}:parameter/app/*"]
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
      resources = ["arn:aws:ses:us-east-1:265357431303:identity/*"]
    }
  }

####################
# Cache policy for API Gateway origin - NO caching
####################
resource "aws_cloudfront_cache_policy" "gme-cf-api-gw-cache-policy" {
  name        = "${local.common_name_prefix}-gme-cf-api-gw-cache-policy"
  comment     = "GME Cache policy for API GW origin - Authorization forwarding only"
  min_ttl     = 0
  default_ttl = 0
  max_ttl     = 1
  parameters_in_cache_key_and_forwarded_to_origin {
    enable_accept_encoding_brotli = true
    enable_accept_encoding_gzip = true
    cookies_config {
      cookie_behavior = "none"
    }
    headers_config {
      header_behavior = "whitelist"
      headers {
        items = ["Authorization"]
      }
    }
    query_strings_config {
      query_string_behavior = "none"
    }
  }
}

#### API Gateway Data Source for CloudFront Origin
data "aws_api_gateway_rest_api" "gme_oam_api" {
  name = "nrg-gme-dev-gme-oam-public-api-apigw"
}
####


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

####################
# Origin Request policy for API GW Origin
####################
resource "aws_cloudfront_origin_request_policy" "gme-cf-api-gw-origin-request-policy" {
  name    = "${local.common_name_prefix}-gme-cf-api-gw-origin-request-policy"
  comment = "GME Origin Request policy for API GW origin"
  
  cookies_config {
    cookie_behavior = "whitelist"
    cookies {
      items = ["app.at", "app.rt", "fusionauth.trust"]
    }
  }
  headers_config {
    header_behavior = "whitelist"
    headers {
      items = ["Accept", "channel", "Common-Authorization", "Content-Type", "Origin", "Referer", "X-Api-Key", "reg-token"]
    }
  }
  query_strings_config {
    query_string_behavior = "all"
  }
}


/*resource "local_file" "gme_test_lae_add_security_headers" {
  content = templatefile("../../nrg-digital-commons/lambdas/source/lae-add-security-headers.js.tftpl",
    {
      TTLInMilliSecs     = 5000,
      OpsBucketPath      = "/",
      HttpHeaderJsonFile = "http_headers.conf"
  })
  filename = "../../nrg-digital-commons/lambda/source/gme-test-lae-add-security-headers.js"
}

data "archive_file" "gme_test_lae_add_security_headers_zip" {
  type        = "zip"
  output_path = "../../nrg-digital-commons/lambdas/archive/gme-test-lae-add-security-headers.zip"
  source_file = "../../nrg-digital-commons/lambda/source/gme-test-lae-add-security-headers.js"

  depends_on = [
    local_file.gme_test_lae_add_security_headers
  ]
}

resource "aws_lambda_function" "gme_test_lae_add_security_headers_function" {
  filename         = "../../nrg-digital-commons/lambdas/archive/gme-test-lae-add-security-headers.zip"
  function_name    = "${local.common_name_prefix}-gme-test-lae-add-security-headers-function"
  role             = module.gme_application.app_lambda_execution_role_arn
  handler          = "gme-test-lae-add-security-headers.handler"
  runtime          = "nodejs20.x"
  provider         = aws
  publish          = "true"
  source_code_hash = data.archive_file.gme_test_lae_add_security_headers_zip.output_base64sha256
  timeout          = 15

  depends_on = [
    data.archive_file.gme_test_lae_add_security_headers_zip
  ]

  tags = merge(
    local.common_tags,
    {
      Name           = "${local.common_name_prefix}-gme-test-lae-add-security-headers-function"
      OWResourceName = "${local.ccoe_naming_standards.cloud_provider}-${local.common_name_prefix}-gme-test-lae-add-security-headers-function"
    }
  )
}
*/