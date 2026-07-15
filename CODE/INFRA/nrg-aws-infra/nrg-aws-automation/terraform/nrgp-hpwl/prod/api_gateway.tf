####################
# Create AWS Public API Gateway
####################
resource "aws_api_gateway_rest_api" "homeprotection_prod_nrgp_hpwl_api" {
  name        = "${local.common_name_prefix}-public-api-gw"
  description = "Public API Gateway for NRG Protects Home Protection While Label project API"

  endpoint_configuration {
    types = ["REGIONAL"]
  }

  tags = merge(local.common_tags, {
    Name           = "${local.common_name_prefix}-public-api-gw"
    OWResourceName = "${local.ccoe_naming_standards.cloud_provider}-${local.common_name_prefix}-public-api-gw"
  })
}

####################
# Create AWS Public API Gateway Custom Domain
####################
resource "aws_api_gateway_domain_name" "homeprotection_prod_nrgp_hpwl_api" {
  regional_certificate_arn = aws_acm_certificate_validation.homeprotection_prod_nrgp_hpwl_api.certificate_arn
  domain_name              = "${local.api_gw_domain_name}.${local.zone_prefix}.${local.root_domain}"
  security_policy          = "TLS_1_2"

  endpoint_configuration {
    types = ["REGIONAL"]
  }

  tags = merge(local.common_tags, {
    Name           = "${local.common_name_prefix}-public-api-gw-custom-domain"
    OWResourceName = "${local.ccoe_naming_standards.cloud_provider}-${local.common_name_prefix}-public-api-gw-custom-domain"
  })
}

####################
# Create AWS Route 53 Zone Record for API Gateway Custom Domain Name
####################
resource "aws_route53_record" "homeprotection_prod_nrgp_hpwl_api" {
  zone_id = data.terraform_remote_state.nrg_shared_network_infrastructure_workspace_prod.outputs.homeprotection_prod_private_zone_id
  name    = aws_api_gateway_domain_name.homeprotection_prod_nrgp_hpwl_api.domain_name
  type    = "A"

  alias {
    name                   = aws_api_gateway_domain_name.homeprotection_prod_nrgp_hpwl_api.regional_domain_name
    zone_id                = aws_api_gateway_domain_name.homeprotection_prod_nrgp_hpwl_api.regional_zone_id
    evaluate_target_health = true
  }
}

####################
# Create AWS Certificate Manager for API Gateway Custom Domain
####################
resource "aws_acm_certificate" "homeprotection_prod_nrgp_hpwl_api" {
  domain_name       = "${local.api_gw_domain_name}.${local.zone_prefix}.${local.root_domain}"
  validation_method = "DNS"

  tags = merge(local.common_tags, {
    Name           = "${local.common_name_prefix}-apigw-domain-cert"
    OWResourceName = "${local.ccoe_naming_standards.cloud_provider}-${local.common_name_prefix}-apigw-domain-cert"
  })

  lifecycle {
    create_before_destroy = true
  }
}

####################
# Create AWS Certificate Validation for API Gateway Custom Domain
####################
resource "aws_acm_certificate_validation" "homeprotection_prod_nrgp_hpwl_api" {
  certificate_arn = aws_acm_certificate.homeprotection_prod_nrgp_hpwl_api.arn

  timeouts {
    create = "5m"
  }
}

####################
# Invoke Module to create WAF
####################
module "homeprotection_prod_nrgp_hpwl_api" {
  source = "../../modules/waf"

  common_name_prefix = "${local.common_name_prefix}-api-gw"
  common_tags        = local.common_tags
  description        = "API Gateway WAF ACL for NRG Protects Home Protection White Label API"
  scope              = "REGIONAL"
  ip_address_version = "IPV4"
  ip_addresses = concat(
    data.terraform_remote_state.nrg_shared_network_infrastructure_workspace_core.outputs.waf_nrg_ip_list
  )
}

####################
# Setup Cloudwatch Logging for API Gateway
#
# Note: This only needs to be done once per AWS account as it is an account level setting. First project that uses API Gateway should setup.
####################
resource "aws_api_gateway_account" "cloudwatch_logs" {
  cloudwatch_role_arn = module.homeprotection_prod_nrgp_hpwl_cloudwatch_role.role_arn
}
