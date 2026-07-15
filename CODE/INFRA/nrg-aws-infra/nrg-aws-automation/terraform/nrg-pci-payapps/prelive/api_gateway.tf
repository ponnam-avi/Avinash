module "external_digital_public_api_gateways" {
  source        = "app.terraform.io/nrg-digital/digital-rest-api-gateway-edge/aws"
  endpoint_type = "EDGE"
  for_each      = local.public_api_gateways_external
  api_gw_name   = "${local.common_name_prefix}-${each.value}-paycc-apigw"
  api_gw_tags = merge(local.common_tags, {
    Name           = "${local.common_name_prefix}-${each.value}-paycc-apigw"
    OWResourceName = "${local.ccoe_naming_standards.cloud_provider}-${local.common_name_prefix}-${each.value}-paycc-apigw"
  })
  api_gw_domain_name = "${each.value}.${local.zone_prefix}.${local.root_domain}"
  api_gw_domain_tags = merge(local.common_tags, {
    Name           = "${local.common_name_prefix}-${each.value}-paycc-apigw-custom-domain"
    OWResourceName = "${local.ccoe_naming_standards.cloud_provider}-${local.common_name_prefix}-${each.value}-paycc-apigw-custom-domain"
  })
  zone_id          = local.private_zone_id
  cert_domain_name = "${each.value}.${local.zone_prefix}.${local.root_domain}"
  api_gw_cert_tags = merge(local.common_tags, {
    Name           = "${local.common_name_prefix}-${each.value}-paycc-apigw-cert"
    OWResourceName = "${local.ccoe_naming_standards.cloud_provider}-${local.common_name_prefix}-${each.value}-paycc-apigw-cert"
  })
}

module "internal_digital_public_api_gateways" {
  source        = "app.terraform.io/nrg-digital/digital-rest-api-gateway-edge/aws"
  endpoint_type = "EDGE"
  for_each      = local.public_api_gateways_internal
  api_gw_name   = "${local.common_name_prefix}-${each.value}-pay-ccr-apigw"
  api_gw_tags = merge(local.common_tags, {
    Name           = "${local.common_name_prefix}-${each.value}-pay-ccr-apigw"
    OWResourceName = "${local.ccoe_naming_standards.cloud_provider}-${local.common_name_prefix}-${each.value}-pay-ccr-apigw"
  })
  api_gw_domain_name = "${each.value}.${local.zone_prefix}.${local.root_domain}"
  api_gw_domain_tags = merge(local.common_tags, {
    Name           = "${local.common_name_prefix}-${each.value}-pay-ccr-apigw-custom-domain"
    OWResourceName = "${local.ccoe_naming_standards.cloud_provider}-${local.common_name_prefix}-${each.value}-pay-ccr-apigw-custom-domain"
  })
  zone_id          = local.private_zone_id
  cert_domain_name = "${each.value}.${local.zone_prefix}.${local.root_domain}"
  api_gw_cert_tags = merge(local.common_tags, {
    Name           = "${local.common_name_prefix}-${each.value}-pay-ccr-apigw-cert"
    OWResourceName = "${local.ccoe_naming_standards.cloud_provider}-${local.common_name_prefix}-${each.value}-pay-ccr-apigw-cert"
  })
}

####################
# Invoke Module to create WAF for pay-ccr account
####################
module "api_gw_waf" {
  source = "../../modules/waf"

  common_name_prefix = "${local.common_name_prefix}-payapps-api-gw"
  common_tags        = local.common_tags
  description        = "API Gateway WAF ACL for pay-ccr account API"
  scope              = "REGIONAL"
  ip_address_version = "IPV4"
  ip_addresses = concat(
    data.terraform_remote_state.nrg_shared_network_infrastructure_core_workspace.outputs.waf_nrg_ip_list
  )
}
