provider "aws" {
  region              = local.aws_region
  allowed_account_ids = [local.aws_account_id.nrg_prelive]
  assume_role {
    role_arn     = "arn:aws:iam::${local.aws_account_id.nrg_prelive}:role/TFC-PreLive"
    session_name = "svc-terraform-cloud"
  }
}

####################
# Get Terraform State from infrastructure-nrg-prelive Workspace
####################
data "terraform_remote_state" "nrg_prelive_infrastructure_workspace" {
  backend = "remote"
  config = {
    organization = "nrg-digital"
    workspaces = {
      name = "infrastructure-nrg-api-prelive"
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

####################
# Get Terraform State from infrastructure-nrg-shared-network-core Workspace
####################
data "terraform_remote_state" "nrg_shared_network_core_infrastructure_workspace" {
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
resource "aws_api_gateway_rest_api" "nrg_prelive_brokerapi_api_gw" {
  name        = "${local.common_name_prefix}-public-api-gw"
  description = "Public API Gateway for NRG Broker API"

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
resource "aws_api_gateway_domain_name" "nrg_prelive_brokerapi_api_gw_domain" {
  regional_certificate_arn = aws_acm_certificate.nrg_prelive_brokerapi_api_cert.arn
  domain_name              = "${local.api}.${local.api_gw_domain_name}.${local.root_domain}"
  security_policy          = "TLS_1_2"

  endpoint_configuration {
    types = ["REGIONAL"]
  }

  tags = merge(local.common_tags, {
    Name = "${local.common_name_prefix}-public-api-gw-custom-domain"
  })
}

####################
# Create AWS Route 53 Zone Record for API Gateway Custom Domain Name
####################
resource "aws_route53_record" "nrg_prelive_brokerapi_api_gw_domain" {
  zone_id = data.terraform_remote_state.nrg_shared_network_infrastructure_workspace.outputs.nrg_api_prelive_private_zone_id
  name    = local.api
  type    = "A"

  alias {
    name                   = aws_api_gateway_domain_name.nrg_prelive_brokerapi_api_gw_domain.regional_domain_name
    zone_id                = aws_api_gateway_domain_name.nrg_prelive_brokerapi_api_gw_domain.regional_zone_id
    evaluate_target_health = true
  }
}

####################
# Create AWS Certificate Manager for NRG Brokerapi API Gateway Custom Domain
####################
resource "aws_acm_certificate" "nrg_prelive_brokerapi_api_cert" {
  domain_name       = "${local.api}.${local.api_gw_domain_name}.${local.root_domain}"
  validation_method = "DNS"

  tags = merge(local.common_tags, {
    Name = "${local.common_name_prefix}-apigw-domain-cert"
  })

  lifecycle {
    create_before_destroy = true
  }
}

####################
# Setup Cloudwatch Logging for API Gateway
#
# Note: This only needs to be done once per AWS account as it is an account level setting. First project that uses API Gateway should setup.
#
####################
resource "aws_api_gateway_account" "cloudwatch_logs" {
  cloudwatch_role_arn = module.nrg_cloudwatch_role_prelive.role_arn
}



####################
# Invoke Module to create NRG Brokerapi Application Role
####################
module "brokerapi_lambda_execution_role_prelive" {
  source = "../../modules/cross-account-role"

  role_name        = "svc-nrg-brokerapi-lambda-execution-role-prelive"
  role_description = "NRG Brokerapi lambda Execution Role"

  trusted_arns = [
    "lambda.amazonaws.com",
    "edgelambda.amazonaws.com",
    "apigateway.amazonaws.com"
  ]
  policy_type          = local.policy_type
  managed_policy_names = local.environment_account_managed_policies_lambda
  inline_policies = {
    NRG_brokerapi_prelive_APIGateway_Access     = data.aws_iam_policy_document.nrg_brokerapi_api_gateway_access.json
    NRG_brokerapi_prelive_DynamoDB_Access       = data.aws_iam_policy_document.nrg_brokerapi_api_dynamodb_access.json
    NRG_brokerapi_prelive_ParameterStore_Access = data.aws_iam_policy_document.nrg_brokerapi_parameter_store_access.json
    NRG_brokerapi_prelive_SecretsManager_Access = data.aws_iam_policy_document.nrg_brokerapi_secrets_manager_access.json
    NRG_brokerapi_prelive_Lambda_Access         = data.aws_iam_policy_document.nrg_brokerapi_lambda_execution_access.json
    NRG_brokerapi_prelive_SNS_Access            = data.aws_iam_policy_document.nrg_brokerapi_prelive_simplysmart_sns_access.json
    NRG_brokerapi_prelive_SQS_Access            = data.aws_iam_policy_document.nrg_brokerapi_prelive_marketplace_sqs_access.json
    NRG_brokerapi_prelive_S3_Access             = data.aws_iam_policy_document.nrg_brokerapi_prelive_s3_plan_documents_bucket_policy.json
  }
}

####################
# Invoke Module to create CloudWatch log role for API Gateway
####################
module "nrg_cloudwatch_role_prelive" {
  source = "../../modules/cross-account-role"

  role_name        = "${local.company}-${local.brand}-${local.project}-cloudwatch-log-role-${local.environment}"
  role_description = "NRG Brokerapi prelive Account CloudWatch Log Role"

  trusted_arns = [
    "apigateway.amazonaws.com"
  ]
  policy_type          = local.policy_type
  managed_policy_names = ["service-role/AmazonAPIGatewayPushToCloudWatchLogs"]
  inline_policies      = {}
}

####################
# Invoke Module to create WAF
####################
module "brokerapi_waf_api_gw_prelive" {
  source = "../../modules/waf"

  common_name_prefix = "${local.common_name_prefix}-api-gw"
  common_tags        = local.common_tags
  description        = "NRG BrokerAPI API Gateway WAF ACL"
  scope              = "REGIONAL"
  ip_address_version = "IPV4"
  ip_addresses       = data.terraform_remote_state.nrg_shared_network_core_infrastructure_workspace.outputs.waf_nrg_ip_list
}
