####################
# API gateway WAF
####################
module "homeprotection_dev_nrgp_hpwl_api" {
  source = "../../modules/waf"

  common_name_prefix = "${local.common_name_prefix}-api-gw"
  common_tags        = local.common_tags
  description        = "API Gateway WAF ACL for NRG Protects Home Protection White Label API"
  scope              = "REGIONAL"
  ip_address_version = "IPV4"
  ip_addresses = concat(
    data.terraform_remote_state.nrg_shared_network_infrastructure_workspace_core.outputs.waf_nrg_ip_list,
    [local.nrg_network_cidr]
  )
}

####################
# API gateway WAF association
####################
resource "aws_wafv2_web_acl_association" "nrg_nrgp_hpwl_api_waf" {
  resource_arn = "${aws_api_gateway_rest_api.homeprotection_dev_nrgp_hpwl_api.arn}/stages/${local.api_gw_stage_name}"
  web_acl_arn  = module.homeprotection_dev_nrgp_hpwl_api.waf_acl_arn
}
