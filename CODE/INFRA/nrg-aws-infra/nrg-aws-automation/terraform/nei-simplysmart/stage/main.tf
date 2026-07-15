provider "aws" {
  region              = local.aws_region
  allowed_account_ids = [local.aws_account_id.nei_stage]
  assume_role {
    role_arn     = "arn:aws:iam::${local.aws_account_id.nei_stage}:role/TerraformCloudExecutionRole"
    session_name = "svc-terraform-cloud"
  }
}

####################
# Get Terraform State from infrastructure-nei-stage Workspace in Terraform Cloud
####################
data "terraform_remote_state" "nei_stage_infrastructure_workspace" {
  backend = "remote"
  config = {
    organization = "nrg-digital"
    workspaces = {
      name = "infrastructure-nei-stage"
    }
  }
}

####################
# Create AWS Certificate Manager
# Note:
# Removing for Stage Environment as we are not using CloudFront Distributions in Stage due to NRG Security requirement
# that no internet access to Stage environment until Silverline is implemented
####################
# resource "aws_acm_certificate" "nei_simplysmart_stage_cert" {
#   domain_name       = local.domain_name
#   validation_method = "DNS"
#
#  tags = merge(local.common_tags, {
#    Name = "${local.common_name_prefix}-nei-cert"
#  })
#
#   lifecycle {
#     create_before_destroy = true
#   }
# }

####################
# Create AWS Certificate Validation
# Note:
# Removing for Stage Environment as we are not using CloudFront Distributions in Stage due to NRG Security requirement
# that no internet access to Stage environment until Silverline is implemented
####################
# resource "aws_acm_certificate_validation" "nei_simplysmart_stage_cert_arn" {
#   certificate_arn = aws_acm_certificate.nei_simplysmart_stage_cert.arn
# }

####################
# Create s3 Bucket folder for project related artifacts from SAM (e.g. Lambda's and CloudFormation Templates)
# This s3 Bucket is created in the infrastructure-nei-stage project
####################
resource "aws_s3_bucket_object" "project_folder" {
  bucket       = data.terraform_remote_state.nei_stage_infrastructure_workspace.outputs.s3_sam_bucket_id
  acl          = "private"
  key          = "${local.project}/"
  content_type = "application/x-directory"

   # The No. of tags should be less than 10 as per AWS
  tags = merge(
    local.terraform_tags, local.project_tags, local.audit_tags,
    {
      Name           = "${local.common_name_prefix}-sam-artifacts"
    }
  )
}

####################
# Assign s3 Bucket Policy for www static assets bucket
####################
resource "aws_s3_bucket_policy" "s3_www_policy" {
  bucket = aws_s3_bucket.nrg_nei_stage_www.id
  policy = data.aws_iam_policy_document.nrg_nei_simplysmart_s3_www_policy_doc.json
}

####################
# Create s3 Bucket for www site Static Assets
####################
resource "aws_s3_bucket" "nrg_nei_stage_www" {
  bucket_prefix = "${local.s3_bucket_prefix}-${local.project}-${local.environment}-www-"
  acl           = "private"
  force_destroy = true

  server_side_encryption_configuration {
    rule {
      apply_server_side_encryption_by_default {
        sse_algorithm = "AES256"
      }
    }
  }

  website {
    index_document = "index.html"
  }

  lifecycle_rule {
    id      = "static-assets"
    enabled = true

    noncurrent_version_expiration {
      days = 21
    }
  }

  versioning {
    enabled = true
  }

  tags = merge(
    local.common_tags,
    {
      Name           = "${local.common_name_prefix}-s3-www"
      OWResourceName = "${local.ccoe_naming_standards.cloud_provider}-${local.common_name_prefix}-s3-www"
    }
  )
}

####################
# Assign s3 Bucket Policy for admin static assets bucket
####################
resource "aws_s3_bucket_policy" "s3_admin_policy" {
  bucket = aws_s3_bucket.nrg_nei_stage_admin.id
  policy = data.aws_iam_policy_document.nrg_nei_simplysmart_s3_admin_policy_doc.json
}

####################
# Create s3 Bucket for admin site Static Assets
####################
resource "aws_s3_bucket" "nrg_nei_stage_admin" {
  bucket_prefix = "${local.s3_bucket_prefix}-${local.project}-${local.environment}-admin-"
  acl           = "private"
  force_destroy = true

  server_side_encryption_configuration {
    rule {
      apply_server_side_encryption_by_default {
        sse_algorithm = "AES256"
      }
    }
  }

  website {
    index_document = "index.html"
  }

  lifecycle_rule {
    id      = "static-assets"
    enabled = true

    noncurrent_version_expiration {
      days = 21
    }
  }

  versioning {
    enabled = true
  }

  tags = merge(
    local.common_tags,
    {
      Name           = "${local.common_name_prefix}-s3-admin"
      OWResourceName = "${local.ccoe_naming_standards.cloud_provider}-${local.common_name_prefix}-s3-admin"
    }
  )
}

####################
# Assign s3 Bucket Policy for Urjanet bucket
####################
resource "aws_s3_bucket_policy" "s3_urjanet_policy" {
  bucket = aws_s3_bucket.nrg_nei_stage_urjanet.id
  policy = data.aws_iam_policy_document.nrg_nei_simplysmart_s3_urjanet_policy_doc.json
}

####################
# Create s3 Bucket for Urjanet integration
####################
resource "aws_s3_bucket" "nrg_nei_stage_urjanet" {
  bucket_prefix = "${local.s3_bucket_prefix}-${local.project}-${local.environment}-urjanet-"
  acl           = "private"
  force_destroy = true

  lifecycle_rule {
    id      = "urjanet-data-files"
    enabled = true

    expiration {
      days = 21
    }

    noncurrent_version_expiration {
      days = 21
    }
  }

  versioning {
    enabled = true
  }

  server_side_encryption_configuration {
    rule {
      apply_server_side_encryption_by_default {
        sse_algorithm = "AES256"
      }
    }
  }

  tags = merge(
    local.common_tags,
    {
      Name           = "${local.common_name_prefix}-s3-urjanet"
      OWResourceName = "${local.ccoe_naming_standards.cloud_provider}-${local.common_name_prefix}-s3-urjanet"
    }
  )
}

####################
# Invoke Module to Create WAF for Stage Environment
# Note:
# Removing for Stage Environment as we are not using CloudFront Distributions in Stage due to NRG Security requirement
# that no internet access to Stage environment until Silverline is implemented
####################
# module "nrg_nei_simplysmart_stage_waf" {
#   source = "../../modules/waf"

#   site             = local.site
#   aws_account      = replace(local.account, "_", "-")
#   environment      = local.environment
#   whitelist_ips    = local.nrg_public_ips
#   waf_label_prefix = "${title(local.company)}${title(local.brand)}${title(local.project)}${title(local.environment)}"
# }

####################
# Invoke Module to Create CloudFront Distribution for Stage Environment
# Note:
# Removing for Stage Environment as we are not using CloudFront Distributions in Stage due to NRG Security requirement
# that no internet access to Stage environment until Silverline is implemented
####################
# module "nrg_nei_simplysmart_stage_cf" {
#   source = "../../modules/cloudfront-distribution"

#   s3_bucket_prefix  = "${local.s3_bucket_prefix}-${local.project}-${local.environment}-"
#   site              = local.site
#   aws_account       = replace(local.account, "_", "-")
#   environment       = local.environment
#   site_domain_names = [local.domain_name]
#   certificate_arn   = aws_acm_certificate_validation.nei_simplysmart_stage_cert_arn.certificate_arn
#   waf_acl_id        = module.nrg_nei_simplysmart_stage_waf.waf_acl_id
# }

####################
# Create AWS Certificate Manager for API Gateway Custom Domains
# Note:
# Removing for Stage Environment as we are not using API Gateway in Stage due to NRG Security requirement
# that no internet access to Stage environment until Silverline is implemented
####################
# resource "aws_acm_certificate" "nrg_nei_simplysmart_stage_api_cert" {
#   domain_name       = local.api_gw_domain_name
#   validation_method = "DNS"

#   tags = merge(local.common_tags, {
#     Name = "${local.common_name_prefix}-api-gw-cert"
#   })

#   lifecycle {
#     create_before_destroy = true
#   }
# }

####################
# Create AWS Certificate Validation for API Gateway Custom Domains
# Note:
# Removing for Stage Environment as we are not using API Gateway in Stage due to NRG Security requirement
# that no internet access to Stage environment until Silverline is implemented
####################
# resource "aws_acm_certificate_validation" "nrg_nei_simplysmart_stage_api_cert" {
#   certificate_arn = aws_acm_certificate.nrg_nei_simplysmart_stage_api_cert.arn

#   timeouts {
#     create = "5m"
#   }
# }

####################
# Invoke Module to Create API Gateway for Stage Environment
# Note:
# Removing for Stage Environment as we are not using API Gatway in Stage due to NRG Security requirement
# that no internet access to Stage environment until Silverline is implemented
####################
# module "nrg_nei_simplysmart_stage_api_gw" {
#   source = "../../modules/api-gateway"

#   site               = "${local.s3_bucket_prefix}-${local.project}"
#   environment        = local.environment
#   certificate_arn    = aws_acm_certificate_validation.nrg_nei_simplysmart_stage_api_cert.certificate_arn
#   api_gw_domain_name = local.api_gw_domain_name
# }

####################
# Assign API Policy to Private API Gatway
####################
resource "aws_api_gateway_rest_api_policy" "nei_stage_private_api_gw" {
  rest_api_id = aws_api_gateway_rest_api.nrg_nei_private_api_gw.id
  policy      = data.aws_iam_policy_document.nrg_nei_simplysmart_private_api_gw_policy_doc.json
}

####################
# Create AWS Private API Gateway
####################
resource "aws_api_gateway_rest_api" "nrg_nei_private_api_gw" {
  name = "${local.site}-${local.environment}-private-api-gw"

  endpoint_configuration {
    types            = ["PRIVATE"]
    vpc_endpoint_ids = [aws_vpc_endpoint.nei_stage_private_api_gw.id]
  }

  tags = merge(
    local.common_tags,
    {
      Name           = "${local.common_name_prefix}-private-api-gw"
      OWResourceName = "${local.ccoe_naming_standards.cloud_provider}-${local.common_name_prefix}-private-api-gw"
    }
  )
}

####################
# Create SES sender email identity
####################
resource "aws_ses_email_identity" "customer_care" {
  email = local.customer_care_email
}

####################
# Invoke Module to create NEI SimplySmart Application Service Role
####################
module "simplysmart_lambda_execution_role_stage" {
  source  = "app.terraform.io/nrg-digital/cross-account-role/aws"
  version = "0.0.5"

  providers = {
    aws = aws
  }

#  role_name        = "svc-nrg-nei-simplysmart-lambda-execution-role-stage"
#  role_description = "NEI SimplySmart Application Lambda Execution Role"
  name        = "svc-nrg-nei-simplysmart-lambda-execution-role-stage"
  description = "NEI SimplySmart Application Lambda Execution Role"

  trusted_arns = [
    "lambda.amazonaws.com",
    "edgelambda.amazonaws.com",
    "rds.amazonaws.com"
  ]
  policy_type          = local.policy_type
  managed_policy_names = local.environment_account_managed_policies_lambda
  inline_policies = {
    NRG_NEI_SimplySmart_Stage_APIGateway_Access     = data.aws_iam_policy_document.nrg_nei_simplysmart_api_gateway_access.json
    NRG_NEI_SimplySmart_Stage_ParameterStore_Access = data.aws_iam_policy_document.nrg_nei_simplysmart_parameter_store_access.json
    NRG_NEI_SimplySmart_Stage_SecretsManager_Access = data.aws_iam_policy_document.nrg_nei_simplysmart_secrets_manager_access.json
    NRG_NEI_SimplySmart_Stage_Lambda_Access         = data.aws_iam_policy_document.nrg_nei_simplysmart_lambda_execution_access.json
    NRG_NEI_SimplySmart_Stage_SNS_Access            = data.aws_iam_policy_document.nrg_nei_simplysmart_sns_access.json
    NRG_NEI_SimplySmart_Stage_SES_Access            = data.aws_iam_policy_document.nrg_nei_simplysmart_ses_access.json
  }

  tags = local.tags
}

####################
# Invoke Module to create NEI SimplySmart ec2 IAM Role
####################
module "simplysmart_ec2_iam_role_stage" {
  source  = "app.terraform.io/nrg-digital/cross-account-role/aws"
  version = "0.0.5"

  providers = {
    aws = aws
  }

#  role_name        = "svc-nrg-nei-simplysmart-ec2-iam-role-stage"
#  role_description = "NEI SimplySmart ec2 IAM Role"
  name        = "svc-nrg-nei-simplysmart-ec2-iam-role-stage"
  description = "NEI SimplySmart ec2 IAM Role"

  trusted_arns = [
    "ec2.amazonaws.com"
  ]
  policy_type          = local.policy_type
  managed_policy_names = []
  inline_policies = {
    NRG_NEI_SimplySmart_Stage_ec2_Cloudwatch_Access = data.aws_iam_policy_document.nrg_nei_simplysmart_ec2_cloudwatch_access.json
  }

  tags = local.tags
}

####################
# Invoke Module to create CloudWatch log role for API Gateway
####################
module "nei_cloudwatch_role_stage" {
  source  = "app.terraform.io/nrg-digital/cross-account-role/aws"
  version = "0.0.5"

  providers = {
    aws = aws
  }

#  role_name        = "${local.company}-${local.brand}-${local.project}-cloudwatch-log-role-${local.environment}"
#  role_description = "NEI Simplysmart Stage Account CloudWatch Log Role"
  name        = "${local.company}-${local.brand}-${local.project}-cloudwatch-log-role-${local.environment}"
  description = "NEI Simplysmart Stage Account CloudWatch Log Role"

  trusted_arns = [
    "apigateway.amazonaws.com"
  ]
  policy_type          = local.policy_type
  managed_policy_names = ["service-role/AmazonAPIGatewayPushToCloudWatchLogs"]
  inline_policies      = {}

  tags = local.tags
}
