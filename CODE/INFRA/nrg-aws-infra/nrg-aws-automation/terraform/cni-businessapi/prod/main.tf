provider "aws" {
  region              = local.aws_region
  allowed_account_ids = [local.aws_account_id.cni_prod]
  assume_role {
    role_arn     = "arn:aws:iam::${local.aws_account_id.cni_prod}:role/TerraformCloudExecutionRole"
    session_name = "TF_CloudHealth_Role"
  }
}

####################
# Get Terraform State from infrastructure-cni-prod Workspace
####################
data "terraform_remote_state" "cni_prod_infrastructure_workspace" {
  backend = "remote"
  config = {
    organization = "nrg-digital"
    workspaces = {
      name = "infrastructure-cni-prod"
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
# Create s3 Bucket folder for project related artifacts from SAM (e.g. Lambda's and CloudFormation Templates)
# This s3 Bucket is created in the infrastructure-cni-prod project
####################
resource "aws_s3_bucket_object" "project_folder" {
  bucket       = data.terraform_remote_state.cni_prod_infrastructure_workspace.outputs.s3_sam_bucket_id
  acl          = "private"
  key          = "${local.project}/"
  content_type = "application/x-directory"

  tags = merge(local.common_tags, {
    Name = "${local.common_name_prefix}-sam-artifacts"
  })
}

####################
# Create AWS Public API Gateway
####################
resource "aws_api_gateway_rest_api" "cni_prod_businessapi_api_gw" {
  name        = "${local.common_name_prefix}-public-api-gw"
  description = "Public API Gateway for CNI Business API"

  endpoint_configuration {
    types = ["REGIONAL"]
  }

  tags = merge(local.common_tags, {
    Name = "${local.common_name_prefix}-public-api-gw"
  })
}

####################
# Create AWS Public API Gateway Custom Domain
####################
resource "aws_api_gateway_domain_name" "cni_prod_businessapi_api_gw_domain" {
  regional_certificate_arn = aws_acm_certificate_validation.cni_prod_businessapi_api.certificate_arn
  domain_name              = "${local.api_gw_domain_name}.${local.zone_prefix}.${local.root_domain}"
  security_policy          = "TLS_1_2"

  endpoint_configuration {
    types = ["REGIONAL"]
  }

  tags = merge(local.common_tags, {
    Name = "${local.common_name_prefix}-public-api-gw-custom-domain"
  })
}

resource "aws_api_gateway_domain_name" "cni_prod_businessapi_api_gw_nrg_com_domain" {
  regional_certificate_arn = aws_acm_certificate.cni_prod_businessapi_api_nrg_com_cert.arn
  domain_name              = "${local.zone_nrg_prefix}.${local.api_gw_domain_name}.${local.root_nrg_domain}"
  security_policy          = "TLS_1_2"

  endpoint_configuration {
    types = ["REGIONAL"]
  }

  tags = merge(local.common_tags, {
    Name = "${local.common_name_prefix}-public-api-gw-nrg-custom-domain"
  })
}

####################
# Create AWS Route 53 Zone Record for API Gateway Custom Domain Name
####################
resource "aws_route53_record" "cni_prod_businessapi_api_gw_domain" {
  zone_id = data.terraform_remote_state.nrg_shared_network_infrastructure_workspace.outputs.cni_prod_private_zone_id
  name    = aws_api_gateway_domain_name.cni_prod_businessapi_api_gw_domain.domain_name
  type    = "A"

  alias {
    name                   = aws_api_gateway_domain_name.cni_prod_businessapi_api_gw_domain.regional_domain_name
    zone_id                = aws_api_gateway_domain_name.cni_prod_businessapi_api_gw_domain.regional_zone_id
    evaluate_target_health = true
  }
}

####################
# Create AWS Certificate Manager for CNI BusinessAPI API Gateway Custom Domain
####################
resource "aws_acm_certificate" "cni_prod_businessapi_api_cert" {
  domain_name       = "${local.api_gw_domain_name}.${local.zone_prefix}.${local.root_domain}"
  validation_method = "DNS"

  tags = merge(local.common_tags, {
    Name = "${local.common_name_prefix}-nrg-businessapi-apigw-domain-cert"
  })

  lifecycle {
    create_before_destroy = true
  }
}
####################
# Create AWS Certificate Manager for CNI BusinessAPI API Gateway Custom Domain businessdigital.api.nrg.com
####################
resource "aws_acm_certificate" "cni_prod_businessapi_api_nrg_com_cert" {
  domain_name              = "${local.zone_nrg_prefix}.${local.api_gw_domain_name}.${local.root_nrg_domain}"
  validation_method = "DNS"

  tags = merge(local.common_tags, {
    Name = "${local.common_name_prefix}-nrg-businessapi-apigw-domain-cert"
  })

  lifecycle {
    create_before_destroy = true
  }
}
####################
# Create AWS Certificate Validation for CNI BusinessAPI API Gateway Custom Domain
####################
resource "aws_acm_certificate_validation" "cni_prod_businessapi_api" {
  certificate_arn = aws_acm_certificate.cni_prod_businessapi_api_cert.arn

  timeouts {
    create = "5m"
  }
}

resource "aws_acm_certificate_validation" "cni_prod_businessapi_api_nrg_com" {
  certificate_arn = aws_acm_certificate.cni_prod_businessapi_api_nrg_com_cert.arn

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
  cloudwatch_role_arn = module.cni_cloudwatch_role_prod.role_arn
}

####################
# Invoke Module to create WAF
####################
module "cni_businessapi_waf_prod" {
  source = "../../modules/waf"

  common_name_prefix = local.common_name_prefix
  common_tags        = local.common_tags
  description        = "CNI BusinessAPI API Gateway WAF ACL"
  scope              = "REGIONAL"
  ip_address_version = "IPV4"
  ip_addresses       = data.terraform_remote_state.nrg_shared_network_infrastructure_workspace.outputs.waf_nrg_ip_list
}

####################
# Invoke Module to create WAF
####################
module "cni_businessapi_waf_api_gw_prod" {
  source = "../../modules/waf"

  common_name_prefix = "${local.common_name_prefix}-api-gw"
  common_tags        = local.common_tags
  description        = "CNI BusinessAPI API Gateway WAF ACL"
  scope              = "REGIONAL"
  ip_address_version = "IPV4"
  ip_addresses       = concat(data.terraform_remote_state.nrg_shared_network_infrastructure_workspace.outputs.waf_nrg_ip_list, local.azure_public_cidr)
}

####################
# Invoke Module to create CNI BusinessAPI Application Role
####################
module "businessapi_lambda_execution_role_prod" {
  source = "../../modules/cross-account-role"

  role_name        = "svc-nrg-cni-businessapi-lambda-execution-role-prod"
  role_description = "CNI BusinessAPI lambda Execution Role"

  trusted_arns = [
    "lambda.amazonaws.com",
    "edgelambda.amazonaws.com"
  ]
  policy_type          = local.policy_type
  managed_policy_names = local.environment_account_managed_policies_lambda
  inline_policies = {
    NRG_CNI_BusinessAPI_Prod_APIGateway_Access     = data.aws_iam_policy_document.nrg_cni_businessapi_api_gateway_access.json
    NRG_CNI_BusinessAPI_Prod_DynamoDB_Access       = data.aws_iam_policy_document.nrg_cni_businessapi_api_dynamodb_access.json
    NRG_CNI_BusinessAPI_Prod_ParameterStore_Access = data.aws_iam_policy_document.nrg_cni_businessapi_parameter_store_access.json
    NRG_CNI_BusinessAPI_Prod_SecretsManager_Access = data.aws_iam_policy_document.nrg_cni_businessapi_secrets_manager_access.json
    NRG_CNI_BusinessAPI_Prod_Lambda_Access         = data.aws_iam_policy_document.nrg_cni_businessapi_lambda_execution_access.json
  }
}

####################
# Invoke Module to create CloudWatch log role for API Gateway
####################
module "cni_cloudwatch_role_prod" {
  source = "../../modules/cross-account-role"

  role_name        = "${local.company}-${local.brand}-${local.project}-cloudwatch-log-role-${local.environment}"
  role_description = "CNI BusinessAPI Prod Account CloudWatch Log Role"

  trusted_arns = [
    "apigateway.amazonaws.com"
  ]
  policy_type          = local.policy_type
  managed_policy_names = ["service-role/AmazonAPIGatewayPushToCloudWatchLogs"]
  inline_policies      = {}
}
