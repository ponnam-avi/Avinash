provider "aws" {
  region              = local.aws_region
  allowed_account_ids = [local.aws_account_id.ee_dev]
  assume_role {
    role_arn     = "arn:aws:iam::${local.aws_account_id.ee_dev}:role/TFC"
    session_name = "svc-terraform-cloud"
  }
}

####################
# Get Terraform State from ee-dev-infrastructure Workspace
####################
data "terraform_remote_state" "ee_dev_infrastructure_workspace" {
  backend = "remote"
  config = {
    organization = "nrg-digital"
    workspaces = {
      name = "infrastructure-ee-dev"
    }
  }
}

####################
# Get Terraform State from infrastructure-nrg-shared-network-dev Workspace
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
# Get Terraform State from infrastructure-nrg-shared-network-core Workspace
####################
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
# Create AWS Public API Gateway
####################
resource "aws_api_gateway_rest_api" "ee_dev_compareplans_api_gw" {
  name        = "${local.common_name_prefix}-public-api-gw"
  description = "Public API Gateway for EE compare plans"

  endpoint_configuration {
    types = ["REGIONAL"]
  }

  tags = merge(local.common_tags, {
    Name = "${local.common_name_prefix}-public-api-gw"
    OWResourceName = "${local.ccoe_naming_standards.cloud_provider}-${local.common_name_prefix}-public-api-gw"
  })
}

####################
# Create AWS Public API Gateway Custom Domain
####################
resource "aws_api_gateway_domain_name" "ee_dev_compare_plans_api_gw_domain" {
  regional_certificate_arn = aws_acm_certificate_validation.ee_dev_compare_plans_api.certificate_arn
  domain_name              = "${local.api_gw_domain_name}.${local.zone_prefix}.${local.root_domain}"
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
# Create AWS Route 53 Zone Record for API Gateway Custom Domain Name
####################
resource "aws_route53_record" "ee_dev_compare_plans_api_gw_domain" {
  zone_id = data.terraform_remote_state.nrg_shared_network_infrastructure_workspace.outputs.ee_dev_private_zone_id
  name    = aws_api_gateway_domain_name.ee_dev_compare_plans_api_gw_domain.domain_name
  type    = "A"

  alias {
    name                   = aws_api_gateway_domain_name.ee_dev_compare_plans_api_gw_domain.regional_domain_name
    zone_id                = aws_api_gateway_domain_name.ee_dev_compare_plans_api_gw_domain.regional_zone_id
    evaluate_target_health = true
  }
}

####################
# Create AWS Certificate Manager for WSE API Gateway Custom Domain
####################
resource "aws_acm_certificate" "ee_dev_compare_plans_api_cert" {
  domain_name       = "${local.api_gw_domain_name}.${local.zone_prefix}.${local.root_domain}"
  validation_method = "DNS"

  tags = merge(local.common_tags, {
    Name = "${local.common_name_prefix}-nrg-compare_plans-apigw-domain-cert"
    OWResourceName = "${local.ccoe_naming_standards.cloud_provider}-${local.common_name_prefix}-nrg-compare_plans-apigw-domain-cert"
  })

  lifecycle {
    create_before_destroy = true
  }
}

####################
# Create AWS Certificate Validation for WSE API Gateway Custom Domain
####################
resource "aws_acm_certificate_validation" "ee_dev_compare_plans_api" {
  certificate_arn = aws_acm_certificate.ee_dev_compare_plans_api_cert.arn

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
  cloudwatch_role_arn = module.ee_cloudwatch_role_dev.role_arn
}

####################
# Invoke Module to create WAF
####################
module "ee_compareplans_waf_api_gw_dev" {
  source = "../../modules/waf"

  common_name_prefix = "${local.common_name_prefix}-api-gw"
  common_tags        = local.common_tags
  description        = "EE Compare Plans API Gateway WAF ACL"
  scope              = "REGIONAL"
  ip_address_version = "IPV4"
  ip_addresses = concat(
    data.terraform_remote_state.nrg_shared_network_infrastructure_core_workspace.outputs.waf_nrg_ip_list,
    local.athlon_ip_whitelist
  )
}

####################
# Create s3 Bucket folder for project related artifacts from SAM (e.g. Lambda's and CloudFormation Templates)
# This s3 Bucket is created in the infrastructure-ee-dev project
####################
resource "aws_s3_bucket_object" "project_folder" {
  bucket       = data.terraform_remote_state.ee_dev_infrastructure_workspace.outputs.s3_sam_bucket_id
  acl          = "private"
  key          = "${local.project}/"
  content_type = "application/x-directory"
}


####################
# Create s3 Bucket Policy for Plans Artifacts
####################
resource "aws_s3_bucket_policy" "ee_dev_compareplans_artifacts" {
  bucket = aws_s3_bucket.ee_dev_compareplans_artifacts.id
  policy = data.aws_iam_policy_document.nrg_ee_s3_compareplans_artifacts.json
}

####################
# Create s3 Bucket for everythingenergy artifacts
####################
resource "aws_s3_bucket" "ee_dev_compareplans_artifacts" {
  bucket        = "${local.ccoe_naming_standards.site}-s3-${local.environment}-${local.brand}-${local.project}-artifacts"
  acl           = "private"
  force_destroy = true

  versioning {
    enabled = false
  }

  server_side_encryption_configuration {
    rule {
      apply_server_side_encryption_by_default {
        sse_algorithm = "AES256"
      }
    }
  }
  tags = merge(local.common_tags, {
    Name = "${local.common_name_prefix}-s3-artifacts"
    OWResourceName = "${local.ccoe_naming_standards.cloud_provider}-${local.common_name_prefix}-s3-artifacts"
  })
}



####################
# Invoke Module to create EE Compareplans Lambda Application Role
####################
module "compareplans_lambda_execution_role_dev" {
  source  = "app.terraform.io/nrg-digital/cross-account-role/aws"
  version = "0.0.5"
  name        = "svc-nrg-ee-compareplans-lambda-execution-role-dev"
  description = "EE Compareplans Lambda Execution Role"

  trusted_arns = [
    "lambda.amazonaws.com",
    "edgelambda.amazonaws.com",
    "apigateway.amazonaws.com"
  ]

  policy_type          = local.policy_type
  managed_policy_names = local.environment_account_managed_policies_lambda
  inline_policies = {
    NRG_EE_Compareplans_Dev_APIGateway_Access     = data.aws_iam_policy_document.nrg_ee_compareplans_api_gateway_access.json
    NRG_EE_Compareplans_Dev_DynamoDB_Access       = data.aws_iam_policy_document.nrg_ee_compareplans_dynamodb_access.json
    NRG_EE_Compareplans_Dev_ParameterStore_Access = data.aws_iam_policy_document.nrg_ee_compareplans_parameter_store_access.json
    NRG_EE_Compareplans_Dev_SecretsManager_Access = data.aws_iam_policy_document.nrg_ee_compareplans_secrets_manager_access.json
    NRG_EE_Compareplans_Dev_Lambda_Access         = data.aws_iam_policy_document.nrg_ee_compareplans_lambda_execution_access.json
  }

  tags = local.common_tags
}

####################
# Invoke Module to create EE Compareplans Lambda Deploy Role
####################
module "compareplans_lambda_deploy_role_dev" {
  source  = "app.terraform.io/nrg-digital/cross-account-role/aws"
  version = "0.0.5"
  name        = "svc-nrg-ee-compareplans-lambda-deploy-role-dev"
  description = "EE Compareplans Lambda Deploy Role"

  trusted_arns = [
    "lambda.amazonaws.com"
  ]

  policy_type          = local.policy_type
  managed_policy_names = local.environment_account_managed_policies_lambda
  inline_policies = {
    NRG_EE_Compareplans_Dev_APIGateway_Access = data.aws_iam_policy_document.nrg_ee_compareplans_api_gateway_access.json
    NRG_EE_Compareplans_dev_IAM_Access        = data.aws_iam_policy_document.nrg_ee_compareplans_iam_access.json
    NRG_EE_Compareplans_Dev_Lambda_Access     = data.aws_iam_policy_document.nrg_ee_compareplans_lambda_execution_access.json
  }

  tags = local.common_tags
}

####################
# Invoke Module to create CloudWatch log role for API Gateway
####################
module "ee_cloudwatch_role_dev" {
  source  = "app.terraform.io/nrg-digital/cross-account-role/aws"
  version = "0.0.5"
  name        = "${local.company}-${local.brand}-${local.project}-cloudwatch-log-role-${local.environment}"
  description = "EE Compareplans Dev Account CloudWatch Log Role"

  trusted_arns = [
    "apigateway.amazonaws.com"
  ]
  policy_type          = local.policy_type
  managed_policy_names = ["service-role/AmazonAPIGatewayPushToCloudWatchLogs"]
  inline_policies      = {}

  tags = local.common_tags
}
