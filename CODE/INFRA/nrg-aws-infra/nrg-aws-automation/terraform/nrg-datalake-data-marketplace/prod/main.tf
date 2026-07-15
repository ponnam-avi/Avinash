provider "aws" {
  region              = local.aws_region
  allowed_account_ids = [local.aws_account_id.nrg_datalake_prod]
  assume_role {
    role_arn     = "arn:aws:iam::${local.aws_account_id.nrg_datalake_prod}:role/TFC"
    session_name = "svc-terraform-cloud"
  }
}

####################
# Get Terraform State from infrastructure-nrg-datalake-prod Workspace
####################
data "terraform_remote_state" "nrg_datalake_prod_infrastructure_workspace" {
  backend = "remote"
  config = {
    organization = "nrg-digital"
    workspaces = {
      name = "infrastructure-nrg-datalake-prod"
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
      name = "infrastructure-nrg-shared-network"
    }
  }
}

####################
# Get Terraform State from nrg-datalake-prod Workspace
####################
data "terraform_remote_state" "nrg_datalake_prod_workspace" {
  backend = "remote"
  config = {
    organization = "nrg-digital"
    workspaces = {
      name = "nrg-datalake-prod"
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
# Create s3 Bucket folder for project related artifacts from SAM (e.g. Lambda's and CloudFormation Templates)
# This s3 Bucket is created in the infrastructure-nrg-datalake-prod project
####################
resource "aws_s3_bucket_object" "project_folder" {
  bucket       = data.terraform_remote_state.nrg_datalake_prod_infrastructure_workspace.outputs.s3_sam_bucket_id
  acl          = "private"
  key          = "${local.project}/"
  content_type = "application/x-directory"

}

####################
# Create s3 Bucket Policy
####################
resource "aws_s3_bucket_policy" "s3_static_asset_policy" {
  bucket = aws_s3_bucket.nrg_datalake_data_marketplace_static_assets.id
  policy = data.aws_iam_policy_document.s3_static_assets_policy_doc.json
}

####################
# Create s3 Bucket for static assets
####################
resource "aws_s3_bucket" "nrg_datalake_data_marketplace_static_assets" {
  bucket        = "${local.ccoe_naming_standards.site}-s3-${local.environment}-${local.brand}-${local.project}-static-assets"
  force_destroy = true

  tags = merge(
    local.common_tags,
    {
      Name           = "${local.common_name_prefix}-s3-static-assets"
      OWResourceName = "${local.ccoe_naming_standards.cloud_provider}-${local.common_name_prefix}-s3-static-assets"
    }
  )
}

####################
# Set s3 Bucket ACL for site static assets
####################
resource "aws_s3_bucket_acl" "nrg_datalake_data_marketplace_static_assets" {
  bucket = aws_s3_bucket.nrg_datalake_data_marketplace_static_assets.id
  acl    = "private"
}

####################
# Set s3 Bucket Versioning for static assets
####################
resource "aws_s3_bucket_versioning" "nrg_datalake_data_marketplace_static_assets" {
  bucket = aws_s3_bucket.nrg_datalake_data_marketplace_static_assets.id
  versioning_configuration {
    status = "Enabled"
  }
}

####################
# Set s3 Lifecycle Policy for static assets
####################
resource "aws_s3_bucket_lifecycle_configuration" "nrg_datalake_data_marketplace_static_assets" {
  bucket = aws_s3_bucket.nrg_datalake_data_marketplace_static_assets.id

  rule {
    id     = "static-assets"
    status = "Enabled"

    noncurrent_version_expiration {
      noncurrent_days = 21
    }
  }
}

####################
# Set s3 Server Side Encryption for static assets
####################
resource "aws_s3_bucket_server_side_encryption_configuration" "nrg_datalake_data_marketplace_static_assets" {
  bucket = aws_s3_bucket.nrg_datalake_data_marketplace_static_assets.id

  rule {
    apply_server_side_encryption_by_default {
      sse_algorithm = "AES256"
    }
  }
}



####################
# Create s3 public access block
####################
resource "aws_s3_bucket_public_access_block" "nrg_datalake_data_marketplace_static_assets" {
  bucket = aws_s3_bucket.nrg_datalake_data_marketplace_static_assets.id

  block_public_acls       = true
  block_public_policy     = true
  ignore_public_acls      = true
  restrict_public_buckets = true
}

####################
# Create s3 Bucket Policy
####################
resource "aws_s3_bucket_policy" "s3_logs_policy" {
  bucket = aws_s3_bucket.nrg_datalake_data_marketplace_logs.id
  policy = data.aws_iam_policy_document.s3_logs_policy_doc.json
}

####################
# Create s3 Bucket for logging
####################
resource "aws_s3_bucket" "nrg_datalake_data_marketplace_logs" {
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
# Set s3 Bucket ACL for site logging
####################
resource "aws_s3_bucket_acl" "nrg_datalake_data_marketplace_logs" {
  bucket = aws_s3_bucket.nrg_datalake_data_marketplace_logs.id
  acl    = "private"
}

####################
# Set s3 Bucket Versioning for logging
####################
resource "aws_s3_bucket_versioning" "nrg_datalake_data_marketplace_logs" {
  bucket = aws_s3_bucket.nrg_datalake_data_marketplace_logs.id
  versioning_configuration {
    status = "Suspended"
  }
}

####################
# Set s3 Lifecycle Policy for logging
####################
resource "aws_s3_bucket_lifecycle_configuration" "nrg_datalake_data_marketplace_logs" {
  bucket = aws_s3_bucket.nrg_datalake_data_marketplace_logs.id

  rule {
    id     = "logs"
    status = "Enabled"

    noncurrent_version_expiration {
      noncurrent_days = 21
    }
  }
}

####################
# Set s3 Server Side Encryption for logging
####################
resource "aws_s3_bucket_server_side_encryption_configuration" "nrg_datalake_data_marketplace_logs" {
  bucket = aws_s3_bucket.nrg_datalake_data_marketplace_logs.id

  rule {
    apply_server_side_encryption_by_default {
      sse_algorithm = "AES256"
    }
  }
}

####################
# Create s3 nlp sagemaker Bucket Policy
####################
resource "aws_s3_bucket_policy" "s3_nlp_sagemaker_policy" {
  bucket = aws_s3_bucket.nrg_datalake_data_marketplace_nlp_sagemaker.id
  policy = data.aws_iam_policy_document.s3_nlp_sagemaker_bucket_policy_doc.json
}

####################
# Create s3 Bucket for nlp sagemaker
####################
resource "aws_s3_bucket" "nrg_datalake_data_marketplace_nlp_sagemaker" {
  bucket        = "${local.ccoe_naming_standards.site}-s3-${local.environment}-${local.brand}-${local.project}-nlp-sagemaker"
  force_destroy = true

  tags = merge(
    local.common_tags,
    {
      Name           = "${local.common_name_prefix}-s3-nlp-sagemaker"
      OWResourceName = "${local.ccoe_naming_standards.cloud_provider}-${local.common_name_prefix}-s3-nlp-sagemaker"
    }
  )
}

####################
# Set s3 Bucket ACL for nlp sagemaker
####################
resource "aws_s3_bucket_acl" "nrg_datalake_data_marketplace_nlp_sagemaker" {
  bucket = aws_s3_bucket.nrg_datalake_data_marketplace_nlp_sagemaker.id
  acl    = "private"
}

####################
# Set s3 Bucket Versioning for nlp sagemaker
####################
resource "aws_s3_bucket_versioning" "nrg_datalake_data_marketplace_nlp_sagemaker" {
  bucket = aws_s3_bucket.nrg_datalake_data_marketplace_nlp_sagemaker.id
  versioning_configuration {
    status = "Suspended"
  }
}

####################
# Set s3 Lifecycle Policy for nlp sagemaker
####################
resource "aws_s3_bucket_lifecycle_configuration" "nrg_datalake_data_marketplace_nlp_sagemaker" {
  bucket = aws_s3_bucket.nrg_datalake_data_marketplace_nlp_sagemaker.id

  rule {
    id     = "sagemaker"
    status = "Enabled"

    noncurrent_version_expiration {
      noncurrent_days = 30
    }
  }

  rule {
    id     = "incomplete-multipart-uploads"
    status = "Enabled"
    filter {
      prefix = ""
    }
    abort_incomplete_multipart_upload {
      days_after_initiation = 7
    }
  }
}

####################
# Set s3 Server Side Encryption for nlp sagemaker
####################
resource "aws_s3_bucket_server_side_encryption_configuration" "nrg_datalake_data_marketplace_nlp_sagemaker" {
  bucket = aws_s3_bucket.nrg_datalake_data_marketplace_nlp_sagemaker.id

  rule {
    apply_server_side_encryption_by_default {
      sse_algorithm = "AES256"
    }
  }
}

####################
# Create AWS Public API Gateway
####################
resource "aws_api_gateway_rest_api" "nrg_datalake_prod_data_marketplace_api_gw" {
  name        = "${local.common_name_prefix}-public-api-gw"
  description = "Public API Gateway for NRG Datalake Data Marketplace"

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
# Create AWS Public API Gateway Custom Domain for nrgdigitalawscloud.com domain
####################
resource "aws_api_gateway_domain_name" "datalake_prod_data_marketplace_api_gw_domain" {
  regional_certificate_arn = aws_acm_certificate_validation.datalake_prod_data_marketplace_api.certificate_arn
  domain_name              = "${local.api_gw_domain_name}.${local.zone_prefix}.${local.root_domain}"
  security_policy          = "TLS_1_2"

  endpoint_configuration {
    types = ["REGIONAL"]
  }

  tags = merge(
    local.common_tags,
    {
      Name           = "${local.common_name_prefix}-public-api-gw-custom-domain"
      OWResourceName = "${local.ccoe_naming_standards.cloud_provider}-${local.common_name_prefix}-public-api-gw-custom-domain"
    }
  )
}

####################
# Create AWS Public API Gateway Custom Domain for api.mktpl.nrg.com domain
####################
resource "aws_api_gateway_domain_name" "datalake_prod_data_marketplace_api_gw_nrg_domain" {
  regional_certificate_arn = aws_acm_certificate.nrg_datalake_data_marketplace_api_nrg_com_cert.arn
  domain_name              = local.api_gw_custom_domain_name
  security_policy          = "TLS_1_2"

  endpoint_configuration {
    types = ["REGIONAL"]
  }

  tags = merge(
    local.common_tags,
    {
      Name           = "${local.common_name_prefix}-public-api-gw-nrg-domain"
      OWResourceName = "${local.ccoe_naming_standards.cloud_provider}-${local.common_name_prefix}-public-api-gw-nrg-domain"
    }
  )
}



####################
# Create AWS Route 53 Zone Record for API Gateway Custom Domain Name
####################
resource "aws_route53_record" "datalake_prod_data_marketplace_api_gw_domain" {
  zone_id = data.terraform_remote_state.nrg_shared_network_infrastructure_workspace.outputs.nrg_datalake_prod_private_zone_id
  name    = aws_api_gateway_domain_name.datalake_prod_data_marketplace_api_gw_domain.domain_name
  type    = "A"

  alias {
    name                   = aws_api_gateway_domain_name.datalake_prod_data_marketplace_api_gw_domain.regional_domain_name
    zone_id                = aws_api_gateway_domain_name.datalake_prod_data_marketplace_api_gw_domain.regional_zone_id
    evaluate_target_health = true
  }
}

####################
# Create AWS Certificate Manager for Datalake Mareketplace API Gateway Custom Domain
####################
resource "aws_acm_certificate" "datalake_prod_data_marketplace_api_cert" {
  domain_name       = "${local.api_gw_domain_name}.${local.zone_prefix}.${local.root_domain}"
  validation_method = "DNS"

  tags = merge(
    local.common_tags,
    {
      Name           = "${local.common_name_prefix}-api-gw-domain-cert"
      OWResourceName = "${local.ccoe_naming_standards.cloud_provider}-${local.common_name_prefix}-api-gw-domain-cert"
    }
  )

  lifecycle {
    create_before_destroy = true
  }
}

####################
# Create AWS Certificate Validation for Datalake Mareketplace API Gateway Custom Domain
####################
resource "aws_acm_certificate_validation" "datalake_prod_data_marketplace_api" {
  certificate_arn = aws_acm_certificate.datalake_prod_data_marketplace_api_cert.arn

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
  cloudwatch_role_arn = module.nrg_datalake_marketplace_cloudwatch_role_prod.role_arn
}

####################
# Invoke Module to create WAF for API Gateway
####################
module "nrg_datalake_data_marketplace_waf_api_gw" {
  source = "../../modules/waf"

  common_name_prefix = "${local.common_name_prefix}-api-gw"
  common_tags        = local.common_tags
  scope              = "REGIONAL"
  ip_address_version = "IPV4"
  ip_addresses       = data.terraform_remote_state.nrg_shared_network_infrastructure_workspace.outputs.waf_nrg_ip_list
}

####################
# Invoke Module to create WAF for CloudFront Distribution
####################
module "nrg_datalake_data_marketplace_waf_cloudfront" {
  source = "../../modules/waf"

  common_name_prefix = "${local.common_name_prefix}-cloudfront"
  common_tags        = local.common_tags
  scope              = "CLOUDFRONT"
  ip_address_version = "IPV4"
  ip_addresses       = data.terraform_remote_state.nrg_shared_network_infrastructure_workspace.outputs.waf_nrg_ip_list
}

####################
# Create SES sender email identity
####################
resource "aws_ses_email_identity" "data_access_request" {
  email = local.data_access_request_email
}

####################
# Invoke Module to create NRG Datalake Data Mareketplace Application Role
####################
module "nrg_datalake_marketplace_lambda_execution_role_prod" {
  source = "../../modules/cross-account-role"

  role_name        = "svc-nrg-datalake-marketplace-lambda-execution-role-${local.environment}"
  role_description = "NRG Datalake Data Marketplace lambda Execution Role"

  trusted_arns = [
    "lambda.amazonaws.com",
    "edgelambda.amazonaws.com"
  ]
  policy_type          = local.policy_type
  managed_policy_names = local.environment_account_managed_policies
  inline_policies = {
    NRG_Datalake_Data_Marketplace_Prod_APIGateway_Access     = data.aws_iam_policy_document.nrg_datalake_data_marketplace_api_gateway_access.json
    NRG_Datalake_Data_Marketplace_Prod_DynamoDB_Access       = data.aws_iam_policy_document.nrg_datalake_data_marketplace_dynamodb_access.json
    NRG_Datalake_Data_Marketplace_Prod_SecretsManager_Access = data.aws_iam_policy_document.nrg_datalake_data_marketplace_secrets_manager_access.json
    NRG_Datalake_Data_Marketplace_Prod_Ses_Access            = data.aws_iam_policy_document.nrg_datalake_data_marketplace_ses_access.json
    NRG_Datalake_Data_Marketplace_Prod_ElasticSearch_Access  = data.aws_iam_policy_document.nrg_datalake_data_marketplace_elasticsearch_http_access.json
    NRG_Datalake_Data_Marketplace_Prod_ParameterStore_Access = data.aws_iam_policy_document.nrg_datalake_data_marketplace_parameter_store_access.json
    NRG_Datalake_Data_Marketplace_Prod_Lambda_Access         = data.aws_iam_policy_document.nrg_datalake_data_marketplace_lambda_execution_access.json
    NRG_Datalake_Data_Marketplace_Prod_KMS_Access            = data.aws_iam_policy_document.nrg_datalake_data_marketplace_kms_access.json
    NRG_Datalake_Data_Marketplace_Prod_SNS_Access            = data.aws_iam_policy_document.nrg_datalake_data_marketplace_sns_access.json
    NRG_Datalake_Data_Marketplace_Prod_SQS_Access            = data.aws_iam_policy_document.nrg_datalake_data_marketplace_sqs_access.json
    NRG_Datalake_Data_Marketplace_Prod_Sagemaker_Access      = data.aws_iam_policy_document.nrg_datalake_data_marketplace_sagemaker_access.json
    }
}

####################
# Invoke Module to create NRG Datalake Data Marketplace Sagemaker Role
####################
module "nrg_datalake_data_marketplace_sagemaker_model_role_prod" {
  source = "../../modules/cross-account-role"

  role_name        = "svc-nrg-datalake-marketplace-sagemaker-model-role-${local.environment}"
  role_description = "NRG Datalake Data Marketplace Sagemaker Model Role"

  trusted_arns = [
    "sagemaker.amazonaws.com"
  ]
  policy_type          = local.policy_type
  managed_policy_names = local.environment_account_managed_policies
  inline_policies = {
    NRG_Datalake_Data_Marketplace_Prod_S3_Access               = data.aws_iam_policy_document.s3_nlp_sagemaker_policy_doc.json
    NRG_Datalake_Data_Marketplace_Prod_ECR_Access              = data.aws_iam_policy_document.nrg_datalake_prod_sagemaker_ecr_access.json
    NRG_Datalake_Data_Marketplace_Prod_CloudWatch_Log_Access   = data.aws_iam_policy_document.nrg_datalake_prod_sagemaker_cloudwatch_log_access.json
    NRG_Datalake_Data_Marketplace_Prod_CloudWatch              = data.aws_iam_policy_document.nrg_datalake_prod_sagemaker_cloudwatch_access.json
  }
}

####################
# Invoke Module to create CloudWatch log role for API Gateway
####################
module "nrg_datalake_marketplace_cloudwatch_role_prod" {
  source = "../../modules/cross-account-role"
  providers = {
    aws = aws
  }

  role_name        = "${local.company}-${local.brand}-${local.project}-cloudwatch-log-role-${local.environment}"
  role_description = "NRG Data Marketplace Account CloudWatch Log Role"

  trusted_arns = [
    "apigateway.amazonaws.com"
  ]

  policy_type          = local.policy_type
  managed_policy_names = ["service-role/AmazonAPIGatewayPushToCloudWatchLogs"]
  inline_policies      = {}
}
