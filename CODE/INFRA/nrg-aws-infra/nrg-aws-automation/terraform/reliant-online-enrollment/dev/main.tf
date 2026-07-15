####################
# Get Terraform State from infrastructure-reliant-dev Workspace
####################
data "terraform_remote_state" "reliant_dev_infrastructure_workspace" {
  backend = "remote"
  config = {
    organization = "nrg-digital"
    workspaces = {
      name = "infrastructure-reliant-dev"
    }
  }
}

####################
# Get Terraform State from infrastructure-nrg-shared-network-core Workspace
####################
data "terraform_remote_state" "nrg_shared_network_infrastructure_workspace" {
  backend = "remote"
  config = {
    organization = "nrg-digital"
    workspaces = {
      name = "infrastructure-nrg-shared-network-core"
    }
  }
}

#####################
# Get Terraform State from infrastructure-nrg-shared-network-dev Workspace
#####################
data "terraform_remote_state" "nrg_shared_network_infrastructure_workspace_dev" {
  backend = "remote"
  config = {
    organization = "nrg-digital"
    workspaces = {
      name = "infrastructure-nrg-shared-network-dev"
    }
  }
}


####################
# Get Terraform State from reliant-dev Workspace
####################
data "terraform_remote_state" "reliant_dev_workspace" {
  backend = "remote"
  config = {
    organization = "nrg-digital"
    workspaces = {
      name = "reliant-dev"
    }
  }
}

####################
# Get Terraform State from nrg-shared-ssl-certs Workspace
####################
data "terraform_remote_state" "nrg_shared_ssl_certs_workspace" {
  backend = "remote"
  config = {
    organization = "nrg-digital"
    workspaces = {
      name = "nrg-shared-ssl-certs"
    }
  }
}

####################
# Get reference to VPC from Terraform Cloud state
# Note: vpc_id is used throughout project
####################
data "aws_vpc" "reliant_dev_vpc" {
  id = data.terraform_remote_state.reliant_dev_infrastructure_workspace.outputs.vpc_id
}

####################
# Create s3 Bucket folder for project related artifacts from SAM (e.g. Lambda's and CloudFormation Templates)
# This s3 Bucket is created in the infrastructure-reliant-dev project
####################
resource "aws_s3_object" "oe_project_folder" {
  bucket       = data.terraform_remote_state.reliant_dev_infrastructure_workspace.outputs.s3_sam_bucket_id
  acl          = "private"
  key          = "${local.project}/"
  content_type = "application/x-directory"
}

####################
# Create s3 Bucket Policy
####################
resource "aws_s3_bucket_policy" "s3_static_asset_policy" {
  bucket = aws_s3_bucket.reliant_dev_static_assets.id
  policy = data.aws_iam_policy_document.s3_static_assets_policy_doc.json
}

####################
# Create s3 Bucket for site static assets
####################
resource "aws_s3_bucket" "reliant_dev_static_assets" {
  bucket        = "${local.ccoe_naming_standards.site}-s3-${local.environment}-${local.brand}-${local.project}-static-assets"
  force_destroy = true

  tags = merge(
    local.common_tags,
    {
      Name           = "${local.common_name_prefix}-s3-www"
      OWResourceName = "${local.ccoe_naming_standards.cloud_provider}-${local.common_name_prefix}-s3-www"
    }
  )
}

####################
# Create s3 public access block
####################
resource "aws_s3_bucket_public_access_block" "reliant_dev_static_assets_public_block" {
  bucket = aws_s3_bucket.reliant_dev_static_assets.id

  block_public_acls       = true
  block_public_policy     = true
  ignore_public_acls      = true
  restrict_public_buckets = true
}

####################
# Set s3 Bucket ACL for site static assets
####################
resource "aws_s3_bucket_acl" "reliant_dev_static_assets" {
  bucket = aws_s3_bucket.reliant_dev_static_assets.id
  acl    = "private"
}

####################
# Set s3 Bucket Versioning for site static assets
####################
resource "aws_s3_bucket_versioning" "reliant_dev_static_assets" {
  bucket = aws_s3_bucket.reliant_dev_static_assets.id
  versioning_configuration {
    status = "Enabled"
  }
}

####################
# Set s3 Lifecycle Policy for site static assets
####################
resource "aws_s3_bucket_lifecycle_configuration" "reliant_dev_static_assets" {
  bucket = aws_s3_bucket.reliant_dev_static_assets.id
  transition_default_minimum_object_size = "varies_by_storage_class"

  rule {
    id     = "static-assets"
    status = "Enabled"

    filter{}
    noncurrent_version_expiration {
      noncurrent_days = 21
    }
  }
}

####################
# Set s3 Website Configuration for site static assets
####################
resource "aws_s3_bucket_website_configuration" "reliant_dev_static_assets" {
  bucket = aws_s3_bucket.reliant_dev_static_assets.id

  index_document {
    suffix = "index.html"
  }
}

####################
# Set s3 Server Side Encryption for site static assets
####################
resource "aws_s3_bucket_server_side_encryption_configuration" "reliant_dev_static_assets" {
  bucket = aws_s3_bucket.reliant_dev_static_assets.id

  rule {
    apply_server_side_encryption_by_default {
      sse_algorithm = "AES256"
    }
  }
}

####################
# Create s3 Bucket Policy for shop reliant static site shop_reliant_dev_static_assets reliant_dev_oe_artifacts
####################
resource "aws_s3_bucket_policy" "shop_reliant_s3_static_asset_policy" {
  bucket = aws_s3_bucket.shop_reliant_dev_static_assets.id
  policy = data.aws_iam_policy_document.shop_reliant_s3_static_assets_policy_doc.json
}

####################
# Create s3 Bucket for shop reliant site static assets
####################
resource "aws_s3_bucket" "shop_reliant_dev_static_assets" {
  bucket        = "${local.ccoe_naming_standards.site}-s3-${local.environment}-${local.brand}-${local.project}-shop-reliant-static-assets"
  force_destroy = true

  tags = merge(
    local.common_tags,
    {
      Name           = "${local.common_name_prefix}-s3-shop-reliant-www"
      OWResourceName = "${local.ccoe_naming_standards.cloud_provider}-${local.common_name_prefix}-s3-shop-reliant-www"
    }
  )
}

####################
# Create s3 public access block
####################
resource "aws_s3_bucket_public_access_block" "shop_reliant_dev_static_assets_public_block" {
  bucket = aws_s3_bucket.shop_reliant_dev_static_assets.id

  block_public_acls       = true
  block_public_policy     = true
  ignore_public_acls      = true
  restrict_public_buckets = true
}

####################
# Set s3 Bucket ACL for shop reliant site static assets
####################
resource "aws_s3_bucket_acl" "shop_reliant_dev_static_assets" {
  bucket = aws_s3_bucket.shop_reliant_dev_static_assets.id
  acl    = "private"
}

####################
# Set s3 Bucket Versioning for shop reliant site static assets
####################
resource "aws_s3_bucket_versioning" "shop_reliant_dev_static_assets" {
  bucket = aws_s3_bucket.shop_reliant_dev_static_assets.id
  versioning_configuration {
    status = "Enabled"
  }
}

####################
# Set s3 Lifecycle Policy for shop reliant site static assets
####################
resource "aws_s3_bucket_lifecycle_configuration" "shop_reliant_dev_static_assets" {
  bucket = aws_s3_bucket.shop_reliant_dev_static_assets.id
  transition_default_minimum_object_size = "varies_by_storage_class"

  rule {
    id     = "static-assets"
    status = "Enabled"

    filter{}
    noncurrent_version_expiration {
      noncurrent_days = 21
    }
  }
}

####################
# Set s3 Website Configuration for shop reliant site static assets
####################
resource "aws_s3_bucket_website_configuration" "shop_reliant_dev_static_assets" {
  bucket = aws_s3_bucket.shop_reliant_dev_static_assets.id

  index_document {
    suffix = "index.html"
  }
}

####################
# Set s3 Server Side Encryption for shop reliant site static assets
####################
resource "aws_s3_bucket_server_side_encryption_configuration" "shop_reliant_dev_static_assets" {
  bucket = aws_s3_bucket.shop_reliant_dev_static_assets.id

  rule {
    apply_server_side_encryption_by_default {
      sse_algorithm = "AES256"
    }
  }
}

####################
# Create s3 Bucket Policy for Enrollment Artifacts
####################
resource "aws_s3_bucket_policy" "reliant_dev_oe_artifacts" {
  bucket = aws_s3_bucket.reliant_dev_oe_artifacts.id
  policy = data.aws_iam_policy_document.nrg_reliant_s3_oe_artifacts.json
}

####################
# Create s3 Bucket for Enrollment artifacts
####################
resource "aws_s3_bucket" "reliant_dev_oe_artifacts" {
  bucket        = "${local.ccoe_naming_standards.site}-s3-${local.environment}-${local.project}-enrollment-artifacts"
  force_destroy = true

  tags = merge(
    local.common_tags,
    {
      Name           = "${local.common_name_prefix}-s3-enrollment-artifacts"
      OWResourceName = "${local.ccoe_naming_standards.cloud_provider}-${local.common_name_prefix}-s3-enrollment-artifacts"
    }
  )
}

####################
# Create s3 public access block
####################
resource "aws_s3_bucket_public_access_block" "reliant_dev_oe_artifacts_public_block" {
  bucket = aws_s3_bucket.reliant_dev_oe_artifacts.id

  block_public_acls       = true
  block_public_policy     = true
  ignore_public_acls      = true
  restrict_public_buckets = true
}


####################
# Set s3 Bucket ACL for site Enrollment Artifacts
####################
resource "aws_s3_bucket_acl" "reliant_dev_oe_artifacts" {
  bucket = aws_s3_bucket.reliant_dev_oe_artifacts.id
  acl    = "private"
}

####################
# Set s3 Bucket Versioning for Enrollment Artifacts
####################
resource "aws_s3_bucket_versioning" "reliant_dev_oe_artifacts" {
  bucket = aws_s3_bucket.reliant_dev_oe_artifacts.id
  versioning_configuration {
    status = "Suspended"
  }
}

####################
# Set s3 Server Side Encryption for Enrollment Artifacts
####################
resource "aws_s3_bucket_server_side_encryption_configuration" "reliant_dev_oe_artifacts" {
  bucket = aws_s3_bucket.reliant_dev_oe_artifacts.id

  rule {
    apply_server_side_encryption_by_default {
      sse_algorithm = "AES256"
    }
  }
}

####################
# Create s3 Bucket Policy for Enrollment Plan Documents
####################
resource "aws_s3_bucket_policy" "reliant_dev_oe_plan_documents" {
  bucket = aws_s3_bucket.reliant_dev_oe_plan_documents.id
  policy = data.aws_iam_policy_document.nrg_reliant_s3_oe_plan_documents_bucket_policy.json
}

####################
# Create s3 Bucket for Enrollment Plan Documents
####################
resource "aws_s3_bucket" "reliant_dev_oe_plan_documents" {
  bucket        = "${local.ccoe_naming_standards.site}-s3-${local.environment}-${local.project}-enrollment-plan-documents"
  force_destroy = true

  tags = merge(
    local.common_tags,
    {
      Name           = "${local.common_name_prefix}-s3-enrollment-plan-documents"
      OWResourceName = "${local.ccoe_naming_standards.cloud_provider}-${local.common_name_prefix}-s3-enrollment-plan-documents"
    }
  )
}

####################
# Create s3 public access block
####################
resource "aws_s3_bucket_public_access_block" "reliant_dev_oe_plan_documents_public_block" {
  bucket = aws_s3_bucket.reliant_dev_oe_plan_documents.id

  block_public_acls       = true
  block_public_policy     = true
  ignore_public_acls      = true
  restrict_public_buckets = true
}

####################
# Set s3 Bucket ACL for site Enrollment Plan Documents
####################
resource "aws_s3_bucket_acl" "reliant_dev_oe_plan_documents" {
  bucket = aws_s3_bucket.reliant_dev_oe_plan_documents.id
  acl    = "private"
}

####################
# Set s3 Bucket Versioning for Enrollment Plan Documents
####################
resource "aws_s3_bucket_versioning" "reliant_dev_oe_plan_documents" {
  bucket = aws_s3_bucket.reliant_dev_oe_plan_documents.id
  versioning_configuration {
    status = "Disabled"
  }
}

####################
# Set s3 Server Side Encryption for Enrollment Plan Documents
####################
resource "aws_s3_bucket_server_side_encryption_configuration" "reliant_dev_oe_plan_documents" {
  bucket = aws_s3_bucket.reliant_dev_oe_plan_documents.id

  rule {
    apply_server_side_encryption_by_default {
      sse_algorithm = "AES256"
    }
  }
}

####################
# Create s3 Bucket Policy
####################
resource "aws_s3_bucket_policy" "s3_logs_policy" {
  bucket = aws_s3_bucket.reliant_dev_oe_logs.id
  policy = data.aws_iam_policy_document.s3_logs_policy_doc.json
}

####################
# Create s3 Bucket for loggings
####################
resource "aws_s3_bucket" "reliant_dev_oe_logs" {
  bucket        = "${local.ccoe_naming_standards.site}-s3-${local.environment}-${local.brand}-${local.project}-logs"
  force_destroy = true

  tags = merge(
    local.common_tags,
    {
      Name           = "${local.common_name_prefix}-s3-logs"
      OWResourceName = "${local.ccoe_naming_standards.cloud_provider}-${local.common_name_prefix}-s3-logs"
    }
  )
}

####################
# Set s3 Bucket ACL for site Logging
####################
resource "aws_s3_bucket_acl" "reliant_dev_oe_logs" {
  bucket = aws_s3_bucket.reliant_dev_oe_logs.id
  acl    = "private"
}

####################
# Set s3 Bucket Versioning for Logging
####################
resource "aws_s3_bucket_versioning" "reliant_dev_oe_logs" {
  bucket = aws_s3_bucket.reliant_dev_oe_logs.id
  versioning_configuration {
    status = "Suspended"
  }
}

####################
# Create s3 public access block
####################
resource "aws_s3_bucket_public_access_block" "reliant_dev_oe_logs_public_block" {
  bucket = aws_s3_bucket.reliant_dev_oe_logs.id

  block_public_acls       = true
  block_public_policy     = true
  ignore_public_acls      = true
  restrict_public_buckets = true
}

####################
# Set s3 Lifecycle Policy for Logging
####################
resource "aws_s3_bucket_lifecycle_configuration" "reliant_dev_oe_logs" {
  bucket = aws_s3_bucket.reliant_dev_oe_logs.id
  transition_default_minimum_object_size = "varies_by_storage_class"

  rule {
    id     = "logs"
    status = "Enabled"

    filter{}
    noncurrent_version_expiration {
      noncurrent_days = 21
    }
  }
}

####################
# Set s3 Server Side Encryption for Logging
####################
resource "aws_s3_bucket_server_side_encryption_configuration" "reliant_dev_oe_logs" {
  bucket = aws_s3_bucket.reliant_dev_oe_logs.id

  rule {
    apply_server_side_encryption_by_default {
      sse_algorithm = "AES256"
    }
  }
}


####################
# Create s3 Bucket Policy
####################
resource "aws_s3_bucket_policy" "s3_digital_ops_assets_policy" {
  bucket = aws_s3_bucket.reliant_dev_digital_ops_assets.id
  policy = data.aws_iam_policy_document.s3_ops_assets_policy_doc.json
}  

####################
# Create s3 Bucket for site operations assets
####################
resource "aws_s3_bucket" "reliant_dev_digital_ops_assets" {
  bucket        = "${local.ccoe_naming_standards.site}-s3-${local.environment}-${local.brand}-${local.project_shop}-digital-ops-assets"
  force_destroy = true

  tags = merge(
    local.common_tags,
    {
      Name           = "${local.common_name_prefix}-s3-ops-assets"
      OWResourceName = "${local.ccoe_naming_standards.cloud_provider}-${local.common_name_prefix}-s3-ops-assets"
    }
  )
}

####################
# Create s3 public access block
####################
resource "aws_s3_bucket_public_access_block" "reliant_dev_digital_ops_assets_public_block" {
  bucket = aws_s3_bucket.reliant_dev_digital_ops_assets.id

  block_public_acls       = true
  block_public_policy     = true
  ignore_public_acls      = true
  restrict_public_buckets = true
}

####################
# Set s3 Bucket ACL for site operations assets. # Test Comment.
####################
resource "aws_s3_bucket_acl" "reliant_dev_digital_ops_assets" {
  bucket = aws_s3_bucket.reliant_dev_digital_ops_assets.id
  acl    = "private"
}

####################
# Set s3 Bucket Versioning for site operations assets
####################
resource "aws_s3_bucket_versioning" "reliant_dev_digital_ops_assets" {
  bucket = aws_s3_bucket.reliant_dev_digital_ops_assets.id
  versioning_configuration {
    status = "Enabled"
  }
}

####################
# Set s3 Lifecycle Policy for site operations assets
####################
resource "aws_s3_bucket_lifecycle_configuration" "reliant_dev_digital_ops_assets" {
  bucket = aws_s3_bucket.reliant_dev_digital_ops_assets.id
  transition_default_minimum_object_size = "varies_by_storage_class"

  rule {
    id     = "ops-assets"
    status = "Enabled"

    filter{}
    noncurrent_version_expiration {
      noncurrent_days = 21
    }
  }
}

####################
# Set s3 Server Side Encryption for site operations assets
####################
resource "aws_s3_bucket_server_side_encryption_configuration" "reliant_dev_digital_ops_assets" {
  bucket = aws_s3_bucket.reliant_dev_digital_ops_assets.id

  rule {
    apply_server_side_encryption_by_default {
      sse_algorithm = "AES256"
    }
  }
}

####################
# Create s3 Bucket object to upload Reliant operations configuration files like vanities, redirects, mainteanance block, favicon.ico etc...
# Not uploading config files from terraform at this point as these config might be managed externally.
####################
resource "aws_s3_object" "reliant_ops_config_folder" {
  bucket       = aws_s3_bucket.reliant_dev_digital_ops_assets.id
  acl          = "private"
  key          = "${local.s3_shop_reliant_ops_config_folder_dev}/"
  content_type = "application/x-directory"
}

resource "aws_s3_object" "reliant_shop_ops_config_folder" {
  bucket       = data.terraform_remote_state.reliant_dev_workspace.outputs.s3_ops_bucket_id
  acl          = "private"
  key          = "${local.s3_reliant_shop_ops_config_folder}/"
  content_type = "application/x-directory"
}

resource "aws_s3_object" "reliant_signup_ops_config_folder" {
  bucket       = data.terraform_remote_state.reliant_dev_workspace.outputs.s3_ops_bucket_id
  acl          = "private"
  key          = "${local.s3_reliant_signup_ops_config_folder}/"
  content_type = "application/x-directory"
}


####################
# Create AWS Public OE Dev API Gateway Domain
####################
resource "aws_api_gateway_rest_api" "reliant_dev_oe_api_gw" {
  name        = "${local.common_name_prefix}-public-api-gw"
  description = "Public API Gateway for Reliant OE."

  endpoint_configuration {
    types = ["REGIONAL"]
  }

  tags = merge(
    local.common_tags,
    {
      Name           = "${local.common_name_prefix}-public-api-gw"
      OWResourceName = "${local.ccoe_naming_standards.cloud_provider}-${local.common_name_prefix}-public-api-gw"
    }
  )
}


####################
# Create AWS Public API Gateway Custom Domain (External)
####################
resource "aws_api_gateway_domain_name" "reliant_dev_api_reliant_com_gw_domain" {
  regional_certificate_arn = aws_acm_certificate.dev_api_reliant_com_cert.arn
  domain_name              = local.external_sites.api.domain_name
  security_policy          = "TLS_1_2"

  endpoint_configuration {
    types = ["REGIONAL"]
  }

  tags = merge(local.common_tags, {
    Name = "${local.common_name_prefix}-public-dev-api-reliant-com-custom-domain"
    OWResourceName = "${local.ccoe_naming_standards.cloud_provider}-${local.common_name_prefix}-public-dev-api-reliant-com-custom-domain"
  })
}


####################
# Create AWS Public API Gateway Custom Domain
####################
resource "aws_api_gateway_domain_name" "reliant_dev_oe_api_gw_domain" {
  regional_certificate_arn = aws_acm_certificate_validation.reliant_oe_dev_api_cert_arn.certificate_arn
  domain_name              = "${local.api_gw_domain_name}.${local.zone_prefix}.${local.domain}"
  security_policy          = "TLS_1_2"

  endpoint_configuration {
    types = ["REGIONAL"]
  }

  tags = merge(local.common_tags, {
    Name = "${local.common_name_prefix}-public-api-gw-custom-domain"
    OWResourceName = "${local.ccoe_naming_standards.cloud_provider}-${local.common_name_prefix}-public-api-gw-custom-domain"
  })
}

####################
# Create AWS Route 53 Zone Record for Reliant Dev OE API Gateway Custom Domain Name
####################
resource "aws_route53_record" "reliant_dev_oe_api_gw_domain" {
  zone_id = data.terraform_remote_state.nrg_shared_network_infrastructure_workspace_dev.outputs.reliant_dev_private_zone_id
  name    = aws_api_gateway_domain_name.reliant_dev_oe_api_gw_domain.domain_name
  type    = "A"

  alias {
    name                   = aws_api_gateway_domain_name.reliant_dev_oe_api_gw_domain.regional_domain_name
    zone_id                = aws_api_gateway_domain_name.reliant_dev_oe_api_gw_domain.regional_zone_id
    evaluate_target_health = true
  }
}

####################
# Create AWS Certificate Manager for Reliant OE API Site
####################
resource "aws_acm_certificate" "reliant_oe_dev_api_cert" {
  domain_name       = "${local.api_gw_domain_name}.${local.zone_prefix}.${local.domain}"
  validation_method = "DNS"

  tags = merge(
    local.common_tags,
    {
      Name           = "${local.common_name_prefix}-reliant-oe-api-cert"
      OWResourceName = "${local.ccoe_naming_standards.cloud_provider}-${local.common_name_prefix}-reliant-oe-api-cert"
    }
  )

  lifecycle {
    create_before_destroy = true
  }
}

####################
# Create AWS Certificate Validation for Reliant OE API Gateway Custom Domain
####################
resource "aws_acm_certificate_validation" "reliant_oe_dev_api_cert_arn" {
  certificate_arn = aws_acm_certificate.reliant_oe_dev_api_cert.arn

    timeouts {
    create = "5m"
  }
}

####################
# Setup Cloudwatch Logging for API Gateway
#
# Note: This only needs to be done once per AWS account as it is an account level setting. First project that uses API Gateway should setup.
#
####################
resource "aws_api_gateway_account" "cloudwatch_logs" {
  cloudwatch_role_arn = module.reliant_oe_cloudwatch_role_dev.role_arn
}


####################
# Invoke Module to create WAF
####################
module "reliant_oe_waf_api_gw_dev" {
  source = "../../modules/waf"

  common_name_prefix = "${local.common_name_prefix}-api-gw"
  common_tags        = local.common_tags
  description        = "Reliant OE API Gateway WAF ACL"
  scope              = "REGIONAL"
  ip_address_version = "IPV4"
  ip_addresses       = data.terraform_remote_state.nrg_shared_network_infrastructure_workspace.outputs.waf_nrg_ip_list
}

####################
# Invoke Module to create WAF for CloudFront Distribution
####################
module "reliant_oe_waf_cloudfront" {
  source = "../../modules/waf"

  common_name_prefix = "${local.common_name_prefix}-cloudfront"
  common_tags        = local.common_tags
  scope              = "CLOUDFRONT"
  ip_address_version = "IPV4"
  ip_addresses       = data.terraform_remote_state.nrg_shared_network_infrastructure_workspace.outputs.waf_nrg_ip_list
}

####################
# Create KMS Key (formerly CMK)
####################
resource "aws_kms_key" "oe_kms_key" {
  description              = "OE Key used for BP Match"
  key_usage                = local.oe_kms.key_usage
  customer_master_key_spec = local.oe_kms.customer_master_key_spec
  policy                   = data.aws_iam_policy_document.nrg_reliant_dev_kms_main_policy.json
  deletion_window_in_days  = local.oe_kms.deletion_window_in_days
  is_enabled               = local.oe_kms.is_enabled
  enable_key_rotation      = local.oe_kms.enable_key_rotation

  tags = merge(
    local.common_tags,
    {
      Name           = "${local.common_name_prefix}-kms"
      OWResourceName = "${local.ccoe_naming_standards.cloud_provider}-${local.common_name_prefix}-kms"
    }
  )
}

####################
# Create SES sender email identity
####################
resource "aws_ses_email_identity" "customer_service" {
  email = local.customer_service_email
}

####################
# Invoke Module to create OE Application Role
####################
module "oe_lambda_execution_role_dev" {
  source = "./modules/cross-account-role"

  role_name        = "svc-nrg-reliant-oe-lambda-execution-role-${local.environment}"
  role_description = "Reliant OE Lambda Execution Role"

  trusted_arns = [
    "lambda.amazonaws.com",
    "edgelambda.amazonaws.com",
    "apigateway.amazonaws.com"
  ]
  policy_type          = local.policy_type
  managed_policy_names = local.environment_account_managed_policies
  inline_policies = {
    NRG_Reliant_OE_Dev_APIGateway_Access     = data.aws_iam_policy_document.nrg_reliant_oe_api_gateway_access.json
    NRG_Reliant_OE_Dev_DynamoDB_Access       = data.aws_iam_policy_document.nrg_reliant_oe_dynamodb_access.json
    NRG_Reliant_OE_Dev_ParameterStore_Access = data.aws_iam_policy_document.nrg_reliant_oe_parameter_store_access.json
    NRG_Reliant_OE_Dev_SecretsManager_access = data.aws_iam_policy_document.nrg_reliant_oe_secrets_manager_access.json
    NRG_Reliant_OE_Dev_Lambda_Access         = data.aws_iam_policy_document.nrg_reliant_oe_lambda_execution_access.json
    NRG_Reliant_OE_Dev_S3_Access             = data.aws_iam_policy_document.nrg_reliant_s3_oe_plan_documents.json
    NRG_Reliant_OE_Dev_SQS_Access            = data.aws_iam_policy_document.nrg_reliant_oe_sqs_access.json
    NRG_Reliant_OE_Dev_SNS_Access            = data.aws_iam_policy_document.nrg_reliant_oe_sns_access.json
    NRG_Reliant_OE_Dev_SES_Access            = data.aws_iam_policy_document.nrg_reliant_oe_ses_access.json
    NRG_Reliant_OE_Dev_LOGGROUP_Access       = data.aws_iam_policy_document.nrg_reliant_oe_loggroup_access.json
  }
}

####################
# Invoke Module to create Reliant OE Lambda Deploy Role
####################
module "oe_lambda_deploy_role_dev" {
  source           = "./modules/cross-account-role"
  role_name        = "svc-nrg-reliant-oe-lambda-deploy-role-${local.environment}"
  role_description = "Reliant OE Lambda Deploy Role"

  trusted_arns = [
    "lambda.amazonaws.com",
    "apigateway.amazonaws.com"
  ]

  policy_type          = local.policy_type
  managed_policy_names = local.environment_account_managed_policies
  inline_policies = {
    NRG_Reliant_OE_Dev_APIGateway_Access      = data.aws_iam_policy_document.nrg_reliant_oe_api_gateway_access.json
    NRG_Reliant_OE_Dev_Iam_Access             = data.aws_iam_policy_document.nrg_reliant_oe_iam_access.json
    NRG_Reliant_OE_Dev_Lambda_Access          = data.aws_iam_policy_document.nrg_reliant_oe_lambda_execution_access.json
    NRG_Reliant_OE_Dev_ParameterStore_Access  = data.aws_iam_policy_document.nrg_reliant_oe_parameter_store_access.json
  }
}

####################
# Invoke Module to create CloudWatch log role for API Gateway
####################
module "reliant_oe_cloudwatch_role_dev" {
  source           = "./modules/cross-account-role"
  role_name        = "${local.company}-${local.brand}-${local.project}-cloudwatch-log-role-${local.environment}"
  role_description = "Reliant OE Dev Account CloudWatch Log Role"

  trusted_arns = [
    "apigateway.amazonaws.com"
  ]
  policy_type          = local.policy_type
  managed_policy_names = ["service-role/AmazonAPIGatewayPushToCloudWatchLogs"]
  inline_policies      = {}
}

####################
# Invoke Module to create NRG AEM Lambda@Edge Execution Role used to execute lambda functions at Edge locations 
####################
module "lambda_at_edge_execution_role_dev" {
  source = "./modules/cross-account-role"

  role_name        = "svc-${local.company}-${local.brand}-${local.project}-lambda-at-edge-execution-role-${local.environment}"
  role_description = "NRG Lambda@Edge Execution Role"

  trusted_arns = [
    "lambda.amazonaws.com",
    "edgelambda.amazonaws.com"
  ]

  policy_type = local.policy_type
  inline_policies = {
    Reliant_LAE_CloudWatch_Logs_Access        = data.aws_iam_policy_document.lae_cloudwatch_logs_access_policy_doc.json
  }
}

####################
# Invoke Module to create NRG AEM Loggroup retention Lambda function
####################
module "loggroup_retention_function" {
  source = "app.terraform.io/nrg-digital/digital-setup-loggroup-retention/aws"
  common_name_prefix      = "${local.common_name_prefix}"
  cron_expression         = "cron(0 0 * * ? *)"
  target_id_prefix        = "${local.account}"
  template_filename       = "la-set-cloudwatch-loggroup-retention"
  template_file_map       = {
      REGIONS_TO_SCAN         = "${local.aws_region}"
  }
  function_name           = "${local.common_name_prefix}-cloudwatch-loggroup-retention"
  execution_role_arn      = module.oe_lambda_execution_role_dev.role_arn
  function_handler_name   = "${local.common_name_prefix}-cloudwatch-loggroup-retention"
  common_tags             = "${local.common_tags}"
  function_tags           = {
    Name           = "${local.common_name_prefix}-${local.account}-cloudwatch-loggroup-retention-function"
    OWResourceName = "${local.ccoe_naming_standards.cloud_provider}-${local.common_name_prefix}-${local.account}-cloudwatch-loggroup-retention-function"
  }
}

####################
# Create policy documents for cloudwatch logs
####################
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
