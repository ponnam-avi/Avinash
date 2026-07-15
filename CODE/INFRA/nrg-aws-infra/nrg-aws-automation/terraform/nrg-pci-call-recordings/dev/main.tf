####################
# Get Terraform State from infrastructure Workspace
####################
data "terraform_remote_state" "infrastructure_workspace" {
  backend = "remote"
  config = {
    organization = "nrg-digital"
    workspaces = {
      name = "infrastructure-nrg-pci-dev"
    }
  }
}

####################
# Get Terraform State from terraform-cloud-user Workspace
####################
data "terraform_remote_state" "terraform_cloud_user_workspace" {
  backend = "remote"
  config = {
    organization = "nrg-digital"
    workspaces = {
      name = "terraform-cloud-user"
    }
  }
}

#####################
# Get Terraform State from infrastructure-nrg-shared-network Workspace
#####################
data "terraform_remote_state" "nrg_shared_network_infrastructure_core_workspace" {
  backend = "remote"
  config = {
    organization = "nrg-digital"
    workspaces = {
      name = "infrastructure-nrg-shared-network-core"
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

####################
# Get Terraform State from nrg-pci-payapps-dev Workspace
####################
data "terraform_remote_state" "nrg_pci_dev_workspace" {
  backend = "remote"
  config = {
    organization = "nrg-digital"
    workspaces = {
      name = "nrg-pci-payapps-dev"
    }
  }
}

####################
# Get reference to VPC from Terraform Cloud state
#
# Note: vpc_id is used throughout project
####################
data "aws_vpc" "nrg_pci_vpc" {
  id = data.terraform_remote_state.infrastructure_workspace.outputs.vpc_id
}


##
# Creating s3 buckets for storing archived call recordings. One s3 bucket per vendor.
##
module "call_recordings_archival_s3s" {
  source                                 = "app.terraform.io/nrg-digital/digital-create-archival-s3-bucket/aws"
  for_each                               = local.vendors
  bucket_id                              = "${local.ccoe_naming_standards.site}-s3-${local.environment}-${local.brand}-call-recordings-${each.key}"
  restrict_public_buckets                = false
  versioning_configuration_status        = "Enabled"
  lifecycle_rule_id                      = "${each.key}-${each.value.lifecycle_rule}"
  lifecycle_rule_status                  = "Enabled"
  lifecycle_rule_glacier_transition_days = 90
  inventory                              = each.value.inventory
  inventory_bucket_arn                   = module.inventory_bucket_s3.arn
  filter_prefix                          = each.value.prefix
  tags = merge(local.common_tags, {
    Name           = "${local.common_name_prefix}-s3-${each.key}-call-recordings"
    OWResourceName = "${local.ccoe_naming_standards.cloud_provider}-${local.common_name_prefix}-s3-${each.key}-call-recordings"
  })

  depends_on = [aws_s3_object.inventory_directory]
}

##
# Creating s3 buckets for logs.
##
module "logs_s3" {
  source                                            = "app.terraform.io/nrg-digital/digital-create-private-bucket/aws"
  bucket_id                                         = "${local.ccoe_naming_standards.site}-s3-${local.environment}-${local.brand}-logs"
  versioning_configuration_status                   = "Suspended"
  lifecycle_rule_id                                 = "${local.brand}-logs"
  lifecycle_rule_status                             = "Enabled"
  lifecycle_rule_noncurrent_version_expiration_days = 21
  tags = merge(local.common_tags, {
    Name           = "${local.common_name_prefix}-s3-logs"
    OWResourceName = "${local.ccoe_naming_standards.cloud_provider}-${local.common_name_prefix}-s3-logs"
  })
}

##
# Creating s3 buckets for inventory configuration.
##
module "inventory_bucket_s3" {
  source                                            = "app.terraform.io/nrg-digital/digital-create-private-bucket/aws"
  bucket_id                                         = "${local.ccoe_naming_standards.site}-s3-${local.environment}-${local.brand}-call-recordings-inventory"
  versioning_configuration_status                   = "Suspended"
  lifecycle_rule_id                                 = "${local.brand}-inventory"
  lifecycle_rule_status                             = "Enabled"
  lifecycle_rule_noncurrent_version_expiration_days = 21
  tags = merge(local.common_tags, {
    Name           = "${local.common_name_prefix}-s3-inventory"
    OWResourceName = "${local.ccoe_naming_standards.cloud_provider}-${local.common_name_prefix}-s3-inventory"
  })
}

####################
# S3 Inventory Directory
####################
resource "aws_s3_object" "inventory_directory" {
  for_each     = local.vendors
  bucket       = module.inventory_bucket_s3.bucket_id
  acl          = "private"
  key          = "${local.ccoe_naming_standards.site}-s3-${local.environment}-${local.brand}-call-recordings-${each.key}-inventory/"
  content_type = "application/x-directory"

  depends_on = [module.inventory_bucket_s3]
}


####################
# Assign s3 Bucket Policy for each vendor
####################
resource "aws_s3_bucket_policy" "s3_voxai_policy" {
  bucket = module.call_recordings_archival_s3s["voxai"].bucket_id
  policy = data.aws_iam_policy_document.nrg_pci_call_voxai_recording_s3_policy_doc.json
}

resource "aws_s3_bucket_policy" "s3_tpv_policy" {
  bucket = module.call_recordings_archival_s3s["tpv"].bucket_id
  policy = data.aws_iam_policy_document.nrg_pci_call_tpv_recording_s3_policy_doc.json
}

resource "aws_s3_bucket_policy" "s3_verint_policy" {
  bucket = module.call_recordings_archival_s3s["verint"].bucket_id
  policy = data.aws_iam_policy_document.nrg_pci_call_verint_recording_s3_policy_doc.json
}

resource "aws_s3_bucket_policy" "s3_calabrio_policy" {
  bucket = module.call_recordings_archival_s3s["calabrio"].bucket_id
  policy = data.aws_iam_policy_document.nrg_pci_call_calabrio_recording_s3_policy_doc.json
}

resource "aws_s3_bucket_policy" "s3_agr_policy" {
  bucket = module.call_recordings_archival_s3s["agr"].bucket_id
  policy = data.aws_iam_policy_document.nrg_pci_call_agr_recording_s3_policy_doc.json
}

####################
# Create Instance Profile
####################
resource "aws_iam_instance_profile" "aws_datasync_agent_instance_profile" {
  name = "${local.common_name_prefix}-aws-datasync-agent-instance-profile"
  role = module.aws_datasync_agent_ec2_iam_role.role_name
}

####################
# Create CloudWatch log group for apps
####################
resource "aws_cloudwatch_log_group" "nrg_pci_cloudwatch_log_group" {
  name              = "${local.brand}-${local.project}-${local.environment}-log-group"
  retention_in_days = 90

  tags = merge(local.common_tags, {
    Name = "${local.common_name_prefix}-log-group"
  })
}

####################
# Create CloudWatch Log Resource Policy for AWS Datasync service
####################
resource "aws_cloudwatch_log_resource_policy" "nrg_pci_aws_datasync_cloudwatch_log_policy" {
  policy_document = data.aws_iam_policy_document.nrg_pci_aws_datasync_cloudwatch_logs_access.json
  policy_name     = "${local.common_name_prefix}-aws-datasync-log-policy"
}


### Resources for Retrieval App ###


####################
# Set Resource Policy on AWS Private API Gateway. 
####################
resource "aws_api_gateway_rest_api_policy" "call_retrieval_private_api_gateways" {
  for_each    = local.private_api_gateways
  rest_api_id = aws_api_gateway_rest_api.call_retrieval_private_api_gateways[each.value].id
  policy      = data.aws_iam_policy_document.call_retrieval_private_api_gw_policy_doc.json
}

resource "aws_api_gateway_rest_api" "call_retrieval_private_api_gateways" {
  for_each = local.private_api_gateways
  name     = "${local.common_name_prefix}-${each.value}-apigw"

  endpoint_configuration {
    types            = ["PRIVATE"]
    vpc_endpoint_ids = [aws_vpc_endpoint.nrg_pci_dev_private_api_gw_vpc_endpoint.id]
  }

  tags = merge(local.common_tags, {
    Name           = "${local.common_name_prefix}-${each.value}-apigw"
    OWResourceName = "${local.ccoe_naming_standards.cloud_provider}-${local.common_name_prefix}-${each.value}-apigw"
  })
}

####################
# Setup Cloudwatch Logging for API Gateway
#
# Note: This only needs to be done once per AWS account as it is an account level setting. First project that uses API Gateway should setup.
####################
resource "aws_api_gateway_account" "cloudwatch_logs" {
  cloudwatch_role_arn = module.app_api_gw_cloudwatch_role.role_arn
}

##
# This allows creation of of cognito pools needed for OAM
## 
module "app_cognito_pools" {
  source                    = "../../nrg-digital-commons/modules/nrg-digital-cognito/"
  common_name_prefix        = local.common_name_prefix
  app_module                = local.app_display_name
  auto_verified_attributes  = ["email"]
  email_sending_account     = "DEVELOPER"
  source_email_arn          = aws_ses_email_identity.call_recording_cognito_from_email.arn
  from_email_address        = local.call_recording_cognito_messaging_config.cognito_from_email
  reply_to_email_address    = local.call_recording_cognito_messaging_config.reply_to_email_address
  create_default_app_client = false

  string_schemas = [{
    attribute_data_type      = "String"
    developer_only_attribute = false
    mutable                  = true
    name                     = "groups"
    required                 = false

    string_attribute_constraints = {
      min_length = 1
      max_length = 2048
    }
  }]

  recovery_mechanisms = [
    {
      name     = "verified_email"
      priority = 1
    }
  ]
  cognito_tags = merge(local.common_tags, {
    Name           = "${local.common_name_prefix}-${local.app_display_name}-cognito-pool"
    OWResourceName = "${local.ccoe_naming_standards.cloud_provider}-${local.common_name_prefix}-${local.app_display_name}-cognito-pool"
  })
}

resource "aws_cognito_identity_provider" "nrg_azure_ad_provider" {
  user_pool_id  = module.app_cognito_pools.cognito_user_pool_id
  provider_name = "NRGAzureAD"
  provider_type = "SAML"

  provider_details = {
    MetadataURL = jsondecode(local.call_retrieval_admin_secret_kv).nrg_azure_ad_app_federation_metadata_url
  }

  attribute_mapping = {
    given_name      = "givenname"
    family_name     = "surname"
    email           = "emailaddress"
    name            = "name"
    "custom:groups" = "http://schemas.microsoft.com/ws/2008/06/identity/claims/groups"
  }
}

resource "aws_cognito_user_pool_domain" "main" {
  domain       = "${local.app_display_name}-${local.environment}"
  user_pool_id = module.app_cognito_pools.cognito_user_pool_id
}

##
# Cognito App Client 
##
resource "aws_cognito_user_pool_client" "cognito_user_pool_client" {
  name                                 = "${local.common_name_prefix}-${local.app_display_name}-cognito-user-pool-client"
  user_pool_id                         = module.app_cognito_pools.cognito_user_pool_id
  supported_identity_providers         = ["${aws_cognito_identity_provider.nrg_azure_ad_provider.provider_name}"]
  generate_secret                      = true
  callback_urls                        = ["https://${local.call_retrieval_site_domain_name}", "https://${local.call_retrieval_external_site_domain_name}"]
  allowed_oauth_scopes                 = ["aws.cognito.signin.user.admin", "email", "openid", "profile"]
  allowed_oauth_flows                  = ["implicit"]
  allowed_oauth_flows_user_pool_client = true
}



####################
# Create SES sender email identity for Cognito
####################
resource "aws_ses_email_identity" "call_recording_cognito_from_email" {
  email = local.call_recording_cognito_messaging_config.cognito_from_email
}

module "cloudfront_waf" {
  source = "../../modules/waf"

  common_name_prefix = "${local.common_name_prefix}-cloudfront"
  common_tags        = local.common_tags
  scope              = "CLOUDFRONT"
  ip_address_version = "IPV4"
  ip_addresses = concat(
    data.terraform_remote_state.nrg_shared_network_infrastructure_core_workspace.outputs.waf_nrg_ip_list
  )
}

resource "aws_cloudfront_origin_access_control" "call_retrieval_app_cloudfront_oacs" {
  name                              = "${module.call_retrieval_static_assests_s3.bucket_id}-s3-${local.aws_region}-amznws"
  description                       = "OAC for east shop Static assets bucket to be used at Cloudfront"
  origin_access_control_origin_type = "s3"
  signing_behavior                  = "always"
  signing_protocol                  = "sigv4"
}

####################
# Origin Access Control to be used at CloudFront to serve OPS files from S3 bucket. 
####################
resource "aws_cloudfront_origin_access_control" "ops_cf_oac" {
  name                              = "${local.s3_ops_bucket_name}-s3-${local.aws_region}-amznws"
  description                       = "OAC for Digital Ops assets bucket to be used at ${local.app_display_name} Cloudfront"
  origin_access_control_origin_type = "s3"
  signing_behavior                  = "always"
  signing_protocol                  = "sigv4"
}

module "call_retrieval_static_assests_s3" {
  source                                            = "app.terraform.io/nrg-digital/digital-create-private-bucket/aws"
  bucket_id                                         = "${local.ccoe_naming_standards.site}-s3-${local.environment}-${local.brand}-${local.app_display_name}-sa"
  versioning_configuration_status                   = "Enabled"
  lifecycle_rule_id                                 = "${local.brand}-${local.app_display_name}-static-assets"
  lifecycle_rule_status                             = "Enabled"
  lifecycle_rule_noncurrent_version_expiration_days = 21
  tags = merge(local.common_tags, {
    Name           = "${local.common_name_prefix}-s3-${local.app_display_name}-static-assets"
    OWResourceName = "${local.ccoe_naming_standards.cloud_provider}-${local.common_name_prefix}-s3-${local.app_display_name}-static-assets"
  })
  website_config_index_suffix = local.website_config_index_suffix
}

# module "digital_ops_assets_s3" {
#   source    = "app.terraform.io/nrg-digital/digital-create-private-bucket/aws"
#   bucket_id = "${local.ccoe_naming_standards.site}-s3-${local.environment}-${local.brand}-nrg-pci-digital-ops-assets"

#   versioning_configuration_status                   = "Enabled"
#   lifecycle_rule_id                                 = "${local.brand}-nrg-pci-ops-assets"
#   lifecycle_rule_status                             = "Enabled"
#   lifecycle_rule_noncurrent_version_expiration_days = 21
#   tags = merge(local.common_tags, {
#     Name           = "${local.common_name_prefix}-s3-ops-assets"
#     OWResourceName = "${local.ccoe_naming_standards.cloud_provider}-${local.common_name_prefix}-s3-ops-assets"
#   })
# }

module "sam-artifacts-s3" {
  source                                            = "app.terraform.io/nrg-digital/digital-create-private-bucket/aws"
  bucket_id                                         = "${local.ccoe_naming_standards.site}-s3-${local.environment}-${local.brand}-sam-artifacts"
  lifecycle_rule_id                                 = "${local.brand}-sam-artifacts"
  lifecycle_rule_status                             = "Enabled"
  lifecycle_rule_noncurrent_version_expiration_days = 30
  tags = merge(local.common_tags, {
    Name           = "${local.common_name_prefix}-s3-sam-artifacts"
    OWResourceName = "${local.ccoe_naming_standards.cloud_provider}-${local.common_name_prefix}-s3-sam-artifacts"
  })
}

####################
# Create s3 folder for SAM artifacts
####################
resource "aws_s3_object" "call_retrival_app_sam_artifacts_folder" {
  bucket       = module.sam-artifacts-s3.bucket_id
  acl          = "private"
  key          = local.sam_bucket_call_retrieval_app_folder_path
  content_type = "application/x-directory"
}


####################
# Create s3 Bucket Policy
####################
resource "aws_s3_bucket_policy" "s3_digital_ops_assets_policy" {
  bucket = local.s3_ops_bucket_name
  policy = data.aws_iam_policy_document.s3_ops_assets_policy_doc.json
}

####################
# Create s3 Bucket Policy for Static assets
####################
resource "aws_s3_bucket_policy" "s3_static_assets_policy" {
  bucket = module.call_retrieval_static_assests_s3.bucket_id
  policy = data.aws_iam_policy_document.s3_static_assets_policy_docs.json
}

module "app_cloudfronts" {
  source                               = "app.terraform.io/nrg-digital/digital-static-assets-cloudfront/aws"
  aliases                              = [local.call_retrieval_site_domain_name]
  comment                              = "CloudFront distribution for Call Retrieval App"
  waf_acl_arn                          = module.cloudfront_waf.waf_acl_arn
  app_bucket_origin_access_control_id  = aws_cloudfront_origin_access_control.call_retrieval_app_cloudfront_oacs.id
  app_bucket_domain_name               = module.call_retrieval_static_assests_s3.bucket_regional_domain_name
  ops_bucket_origin_access_control_id  = aws_cloudfront_origin_access_control.ops_cf_oac.id
  ops_bucket_domain_name               = local.s3_ops_bucket_regional_domain_name
  ops_bucket_config_folder             = local.s3_nrg_pci_call_retrieval_ops_config_folder
  cf_s3_origin_default_cache_policy_id = aws_cloudfront_cache_policy.cf-s3-origin-cache-policy.id
  cf_s3_origin_robots_cache_policy_id  = aws_cloudfront_cache_policy.cf-s3-origin-cache-policy.id
  cf_s3_origin_favicon_cache_policy_id = aws_cloudfront_cache_policy.cf-s3-origin-cache-policy.id
  lae_maintenance_and_redirects_fn_arn = module.app_lae_maintenance_and_redirects.qualified_arn
  lae_index_rewrite_fn_arn             = module.app_lae_index_rewrite.qualified_arn
  lae_add_security_headers_fn_arn      = module.app_lae_add_security_headers.qualified_arn
  logging_bucket_domain_name           = module.logs_s3.bucket_domain_name
  logs_prefix                          = "${local.app_display_name}-cloudfront"
  custom_error_response = [{
    error_caching_min_ttl = "10"
    error_code            = "404"
    response_code         = "404"
    response_page_path    = "/index.html"
  }]
  cloudfront_tags = merge(local.common_tags, {
    Name           = "${local.common_name_prefix}-${local.app_display_name}-cloudfront"
    OWResourceName = "${local.ccoe_naming_standards.cloud_provider}-${local.common_name_prefix}-${local.app_display_name}-cloudfront"
  })
  site_domain_name = local.call_retrieval_site_domain_name
  certificate_tags = merge(local.common_tags, {
    Name           = "${local.common_name_prefix}-${local.app_display_name}-cert"
    OWResourceName = "${local.ccoe_naming_standards.cloud_provider}-${local.common_name_prefix}-${local.app_display_name}-cert"
  })
  private_zone_id = data.terraform_remote_state.nrg_shared_network_infrastructure_workspace.outputs.nrg_pci_dev_private_zone_id
  default_root    = local.website_config_index_suffix
}

module "app_lae_maintenance_and_redirects" {
  source            = "app.terraform.io/nrg-digital/digital-lae-ops/aws"
  template_filename = "lae-maintenance-and-redirects"
  template_file_map = {
    TTLInMilliSecs      = 5000,
    OpsBucketPath       = "${local.s3_ops_bucket_name}",
    MaintenanceJsonFile = "${local.s3_nrg_pci_call_retrieval_ops_config_folder}/maintenance.conf",
    MaintenanceHtmlFile = "${local.s3_nrg_pci_call_retrieval_ops_config_folder}/maintenance.html",
    RedirectsJsonFile   = "${local.s3_nrg_pci_call_retrieval_ops_config_folder}/redirects.conf",
    VanitiesJsonFile    = "${local.s3_nrg_pci_call_retrieval_ops_config_folder}/vanities.conf"
  }
  function_name          = "${local.common_name_prefix}-lae-maintenance-and-redirects-fn"
  lae_execution_role_arn = module.lambda_at_edge_execution_role.role_arn
  function_handler_name  = "${local.zone_prefix}-${local.app_display_name}-lae-maintenance-and-redirects"
  function_tags = merge(local.common_tags, {
    Name           = "${local.common_name_prefix}-${local.app_display_name}-lae-maintenance-and-redirects-function"
    OWResourceName = "${local.ccoe_naming_standards.cloud_provider}-${local.common_name_prefix}-${local.app_display_name}-lae-maintenance-and-redirects-function"
  })
}

module "app_lae_add_security_headers" {
  source            = "app.terraform.io/nrg-digital/digital-lae-ops/aws"
  template_filename = "lae-add-security-headers"
  template_file_map = {
    TTLInMilliSecs     = 5000,
    OpsBucketPath      = "${local.s3_ops_bucket_name}",
    HttpHeaderJsonFile = "${local.s3_nrg_pci_call_retrieval_ops_config_folder}/http_headers.conf"
  }
  function_name          = "${local.common_name_prefix}-lae-add-security-headers-function"
  lae_execution_role_arn = module.lambda_at_edge_execution_role.role_arn
  function_handler_name  = "${local.zone_prefix}-${local.app_display_name}-lae-add-security-headers"
  function_tags = merge(local.common_tags, {
    Name           = "${local.common_name_prefix}-${local.app_display_name}-lae-add-security-headers-function"
    OWResourceName = "${local.ccoe_naming_standards.cloud_provider}-${local.common_name_prefix}-${local.app_display_name}-lae-add-security-headers-function"
  })
}

module "app_lae_index_rewrite" {
  source                 = "app.terraform.io/nrg-digital/digital-lae-ops/aws"
  template_filename      = "lae-index-rewrite"
  template_file_map      = {}
  function_name          = "${local.common_name_prefix}-lae-index-rewrite-function"
  lae_execution_role_arn = module.lambda_at_edge_execution_role.role_arn
  function_handler_name  = "${local.zone_prefix}-${local.app_display_name}-lae-index-rewrite"
  function_tags = merge(local.common_tags, {
    Name           = "${local.common_name_prefix}-${local.app_display_name}-lae-index-rewrite-function"
    OWResourceName = "${local.ccoe_naming_standards.cloud_provider}-${local.common_name_prefix}-${local.app_display_name}-lae-index-rewrite-function"
  })
}
