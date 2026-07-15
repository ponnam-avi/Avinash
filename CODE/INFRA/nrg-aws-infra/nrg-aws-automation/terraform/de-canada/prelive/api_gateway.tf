#####################
### Shop Resources ####
#####################

####################
# Create AWS Public DE Canada Shop prelive API Gateway Domain
####################
resource "aws_api_gateway_rest_api" "de_canada_prelive_shop_api_gw" {
  name = "${local.common_name_prefix}-shop-public-api-gw"

  endpoint_configuration {
    types = ["REGIONAL"]
  }

  tags = merge(
    local.common_tags,
    {
      Name           = "${local.common_name_prefix}-shop-public-api-gw"
      OWResourceName = "${local.ccoe_naming_standards.cloud_provider}-${local.common_name_prefix}-shop-public-api-gw"
    }
  )
}


####################
# Create AWS Public API Gateway Custom Domain for DE Canada shop prelive
####################
resource "aws_api_gateway_domain_name" "de_canada_prelive_shop_api_gw_domain" {
  regional_certificate_arn = aws_acm_certificate_validation.de_canada_prelive_shop_api_gw_cert.certificate_arn
  domain_name              = "${local.oe_api_gw_domain_name}.${local.zone_prefix}.${local.root_domain}"
  security_policy          = "TLS_1_2"

  endpoint_configuration {
    types = ["REGIONAL"]
  }

  tags = merge(local.common_tags, {
    Name           = "${local.common_name_prefix}-shop-public-api-gw-custom-domain"
    OWResourceName = "${local.ccoe_naming_standards.cloud_provider}-${local.common_name_prefix}-shop-public-api-gw-custom-domain"
  })
}

####################
# Create AWS Route 53 Zone Record for DE Canada shop API Gateway Custom Domain Name
####################
resource "aws_route53_record" "de_canada_prelive_shop_api_gw" {
  zone_id = data.terraform_remote_state.nrg_shared_network_infrastructure_workspace.outputs.de_canada_prelive_private_zone_id
  name    = aws_api_gateway_domain_name.de_canada_prelive_shop_api_gw_domain.domain_name
  type    = "A"

  alias {
    name                   = aws_api_gateway_domain_name.de_canada_prelive_shop_api_gw_domain.regional_domain_name
    zone_id                = aws_api_gateway_domain_name.de_canada_prelive_shop_api_gw_domain.regional_zone_id
    evaluate_target_health = true
  }
}

####################
# Create AWS Certificate Manager for DE Canada shop API custom domain
####################                                
resource "aws_acm_certificate" "de_canada_prelive_shop_api_gw_cert" {
  domain_name       = "${local.oe_api_gw_domain_name}.${local.zone_prefix}.${local.root_domain}"
  validation_method = "DNS"

  tags = merge(
    local.common_tags,
    {
      Name           = "${local.common_name_prefix}-shop-api-gw-cert"
      OWResourceName = "${local.ccoe_naming_standards.cloud_provider}-${local.common_name_prefix}-shop-api-gw-cert"
    }
  )

  lifecycle {
    create_before_destroy = true
  }
}

####################
# Create AWS Certificate Validation for DE Canada shop API Gateway Custom Domain
####################
resource "aws_acm_certificate_validation" "de_canada_prelive_shop_api_gw_cert" {
  certificate_arn = aws_acm_certificate.de_canada_prelive_shop_api_gw_cert.arn

  timeouts {
    create = "5m"
  }
}
####################
# Invoke Module to create WAF for DE Canada shop
####################
module "de_canada_prelive_shop_api_gw_waf" {
  source = "../../modules/waf"

  common_name_prefix = "${local.common_name_prefix}-shop-api-gw"
  common_tags        = local.common_tags
  description        = "API Gateway WAF ACL for DE Canada shop API"
  scope              = "REGIONAL"
  ip_address_version = "IPV4"
  ip_addresses = concat(
    data.terraform_remote_state.nrg_shared_network_infrastructure_workspace_core.outputs.waf_nrg_ip_list
  )
}

#####################
### Account Resources ###
#####################

####################
# Create AWS Public API Gateway for DE Canada account
####################
resource "aws_api_gateway_rest_api" "de_canada_prelive_account_api_gw" {
  name = "${local.common_name_prefix}-account-public-api-gw"

  endpoint_configuration {
    types = ["REGIONAL"]
  }

  tags = merge(local.common_tags, {
    Name           = "${local.common_name_prefix}-account-public-api-gw"
    OWResourceName = "${local.ccoe_naming_standards.cloud_provider}-${local.common_name_prefix}-account-public-api-gw"
  })
}

####################
# Create AWS Public API Gateway for DE Canada account prelive Custom Domain
####################
resource "aws_api_gateway_domain_name" "de_canada_prelive_account_api_gw_domain" {
  regional_certificate_arn = aws_acm_certificate_validation.de_canada_prelive_account_api_gw_cert.certificate_arn
  domain_name              = "${local.oam_api_gw_domain_name}.${local.zone_prefix}.${local.root_domain}"
  security_policy          = "TLS_1_2"

  endpoint_configuration {
    types = ["REGIONAL"]
  }

  tags = merge(local.common_tags, {
    Name           = "${local.common_name_prefix}-account-public-api-gw-custom-domain"
    OWResourceName = "${local.ccoe_naming_standards.cloud_provider}-${local.common_name_prefix}-account-public-api-gw-custom-domain"
  })
}

####################
# Create AWS Route 53 Zone Record for DE Canada account API Gateway Custom Domain Name
####################
resource "aws_route53_record" "de_canada_prelive_account_api_gw" {
  zone_id = data.terraform_remote_state.nrg_shared_network_infrastructure_workspace.outputs.de_canada_prelive_private_zone_id
  name    = aws_api_gateway_domain_name.de_canada_prelive_account_api_gw_domain.domain_name
  type    = "A"

  alias {
    name                   = aws_api_gateway_domain_name.de_canada_prelive_account_api_gw_domain.regional_domain_name
    zone_id                = aws_api_gateway_domain_name.de_canada_prelive_account_api_gw_domain.regional_zone_id
    evaluate_target_health = true
  }
}

####################
# Create AWS Certificate Manager for DE Canada account API Gateway Custom Domain
####################
resource "aws_acm_certificate" "de_canada_prelive_account_api_gw_cert" {
  domain_name       = "${local.oam_api_gw_domain_name}.${local.zone_prefix}.${local.root_domain}"
  validation_method = "DNS"

  tags = merge(local.common_tags, {
    Name           = "${local.common_name_prefix}-account-api-gw-cert"
    OWResourceName = "${local.ccoe_naming_standards.cloud_provider}-${local.common_name_prefix}-account-api-gw-cert"
  })

  lifecycle {
    create_before_destroy = true
  }
}

####################
# Create AWS Certificate Validation for DE Canada account API Gateway Custom Domain
####################
resource "aws_acm_certificate_validation" "de_canada_prelive_account_api_gw_cert" {
  certificate_arn = aws_acm_certificate.de_canada_prelive_account_api_gw_cert.arn

  timeouts {
    create = "5m"
  }
}

####################
# Invoke Module to create WAF for DE Canada account
####################
module "de_canada_prelive_account_api_gw_waf" {
  source = "../../modules/waf"

  common_name_prefix = "${local.common_name_prefix}-account-api-gw"
  common_tags        = local.common_tags
  description        = "API Gateway WAF ACL for DE Canada account API"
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
  cloudwatch_role_arn = module.de_canada_prelive_api_gw_cloudwatch_role.role_arn
}

####################
# Setup DE CA Mobile APIs 
#
# Note: This only needs to be done once per AWS account as it is an account level setting. First project that uses API Gateway should setup.
####################
module "de_canada_mobile_apis_public_apigw" {
  source        = "app.terraform.io/nrg-digital/digital-rest-api-gateway-edge/aws"
  endpoint_type = "EDGE"
  for_each      = local.public_api_gateways
  api_gw_name   = "${local.common_name_prefix}-${each.value}-apigw"
  api_gw_tags = merge(local.common_tags, {
    Name           = "${local.common_name_prefix}-${each.value}-apigw"
    OWResourceName = "${local.ccoe_naming_standards.cloud_provider}-${local.common_name_prefix}-${each.value}-apigw"
  })
  api_gw_domain_name = "${each.value}.${local.zone_prefix}.${local.root_domain}"
  api_gw_domain_tags = merge(local.common_tags, {
    Name           = "${local.common_name_prefix}-${each.value}-apigw-custom-domain"
    OWResourceName = "${local.ccoe_naming_standards.cloud_provider}-${local.common_name_prefix}-${each.value}-apigw-custom-domain"
  })
  zone_id          = local.private_zone_id
  cert_domain_name = "${each.value}.${local.zone_prefix}.${local.root_domain}"
  api_gw_cert_tags = merge(local.common_tags, {
    Name           = "${local.common_name_prefix}-${each.value}-apigw-cert"
    OWResourceName = "${local.ccoe_naming_standards.cloud_provider}-${local.common_name_prefix}-${each.value}-apigw-cert"
  })
}

####################
# Invoke Module to create WAF for API Gateways  
####################
module "mobile_api_gw_waf" {
  count  = length(local.public_api_gateways) > 0 ? 1 : 0
  source = "../../modules/waf"

  common_name_prefix = "${local.common_name_prefix}-apigw"
  common_tags        = local.common_tags
  description        = "API Gateway WAF ACL for ${local.project} APIs"
  scope              = "REGIONAL"
  ip_address_version = "IPV4"
  ip_addresses       = data.terraform_remote_state.nrg_shared_network_infrastructure_workspace_core.outputs.waf_nrg_ip_list
}