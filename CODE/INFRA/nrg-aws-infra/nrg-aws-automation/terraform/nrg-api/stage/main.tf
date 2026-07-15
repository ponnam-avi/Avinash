provider "aws" {
  region              = local.aws_region
  allowed_account_ids = [local.aws_account_id.nrg_stage]
  assume_role {
    role_arn     = "arn:aws:iam::${local.aws_account_id.nrg_stage}:role/TFC-Stage"
    session_name = "svc-terraform-cloud"
  }
}

####################
# Get Terraform State from infrastructure-nrg-stage Workspace
####################
data "terraform_remote_state" "nrg_stage_infrastructure_workspace" {
  backend = "remote"
  config = {
    organization = "nrg-digital"
    workspaces = {
      name = "infrastructure-nrg-dehq-stage"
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
      name = "infrastructure-nrg-shared-network-stage"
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
resource "aws_api_gateway_rest_api" "nrg_stage_brokerapi_api_gw" {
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
resource "aws_api_gateway_domain_name" "nrg_stage_brokerapi_api_gw_domain" {
  regional_certificate_arn = aws_acm_certificate.nrg_stage_brokerapi_api_cert.arn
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
resource "aws_route53_record" "nrg_stage_brokerapi_api_gw_domain" {
  zone_id = data.terraform_remote_state.nrg_shared_network_infrastructure_workspace.outputs.nrg_dehq_stage_private_zone_id
  name    = local.api
  type    = "A"

  alias {
    name                   = aws_api_gateway_domain_name.nrg_stage_brokerapi_api_gw_domain.regional_domain_name
    zone_id                = aws_api_gateway_domain_name.nrg_stage_brokerapi_api_gw_domain.regional_zone_id
    evaluate_target_health = true
  }
}

####################
# Create AWS Certificate Manager for NRG Brokerapi API Gateway Custom Domain
####################
resource "aws_acm_certificate" "nrg_stage_brokerapi_api_cert" {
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
  cloudwatch_role_arn = module.nrg_cloudwatch_role_stage.role_arn
}



####################
# Invoke Module to create NRG Brokerapi Application Role
####################
module "brokerapi_lambda_execution_role_stage" {
  source = "../../modules/cross-account-role"

  role_name        = "svc-nrg-brokerapi-lambda-execution-role-stage"
  role_description = "NRG Brokerapi lambda Execution Role"

  trusted_arns = [
    "lambda.amazonaws.com",
    "edgelambda.amazonaws.com",
    "apigateway.amazonaws.com"
  ]
  policy_type          = local.policy_type
  managed_policy_names = local.environment_account_managed_policies_lambda
  inline_policies = {
    NRG_brokerapi_stage_APIGateway_Access     = data.aws_iam_policy_document.nrg_brokerapi_api_gateway_access.json
    NRG_brokerapi_stage_DynamoDB_Access       = data.aws_iam_policy_document.nrg_brokerapi_api_dynamodb_access.json
    NRG_brokerapi_stage_ParameterStore_Access = data.aws_iam_policy_document.nrg_brokerapi_parameter_store_access.json
    NRG_brokerapi_stage_SecretsManager_Access = data.aws_iam_policy_document.nrg_brokerapi_secrets_manager_access.json
    NRG_brokerapi_stage_Lambda_Access         = data.aws_iam_policy_document.nrg_brokerapi_lambda_execution_access.json
    NRG_brokerapi_stage_SNS_Access            = data.aws_iam_policy_document.nrg_brokerapi_stage_simplysmart_sns_access.json
    NRG_brokerapi_stage_SQS_Access            = data.aws_iam_policy_document.nrg_brokerapi_stage_marketplace_sqs_access.json
    NRG_brokerapi_stage_S3_Access             = data.aws_iam_policy_document.nrg_brokerapi_stage_s3_plan_documents_bucket_policy.json
  }
}

####################
# Invoke Module to create CloudWatch log role for API Gateway
####################
module "nrg_cloudwatch_role_stage" {
  source = "../../modules/cross-account-role"

  role_name        = "${local.company}-${local.brand}-${local.project}-cloudwatch-log-role-${local.environment}"
  role_description = "NRG Brokerapi Stage Account CloudWatch Log Role"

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
module "brokerapi_waf_api_gw_stage" {
  source = "../../modules/waf"

  common_name_prefix = "${local.common_name_prefix}-api-gw"
  common_tags        = local.common_tags
  description        = "NRG BrokerAPI API Gateway WAF ACL"
  scope              = "REGIONAL"
  ip_address_version = "IPV4"
  ip_addresses       = data.terraform_remote_state.nrg_shared_network_core_infrastructure_workspace.outputs.waf_nrg_ip_list
}
