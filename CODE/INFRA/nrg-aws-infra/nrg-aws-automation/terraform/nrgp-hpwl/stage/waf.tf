####################
# API gateway WAF
####################
module "homeprotection_stage_nrgp_hpwl_api" {
  source = "../../modules/waf"

  common_name_prefix = "${local.common_name_prefix}-api-gw"
  common_tags        = local.common_tags
  description        = "API Gateway WAF ACL for NRG Protects Home Protection White Label API"
  scope              = "REGIONAL"
  ip_address_version = "IPV4"
  ip_addresses = concat(
    data.terraform_remote_state.nrg_shared_network_infrastructure_workspace_core.outputs.waf_nrg_ip_list,
    [local.nrg_network_cidr],
    local.f5_asia_ranges
  )
}

####################
# API gateway WAF log group
####################
resource "aws_cloudwatch_log_group" "nrg_nrgp_hpwl_stage_api_waf_log_group" {
  name = "aws-waf-logs-${local.common_name_prefix}-api-waf"
}

####################
# API gateway WAF logging configuration
####################
resource "aws_wafv2_web_acl_logging_configuration" "nrg_nrgp_hpwl_stage_api_waf_log_configuration" {
  log_destination_configs = [
    aws_cloudwatch_log_group.nrg_nrgp_hpwl_stage_api_waf_log_group.arn
  ]

  resource_arn = module.homeprotection_stage_nrgp_hpwl_api.waf_acl_arn
}

####################
# API gateway WAF association
####################
resource "aws_wafv2_web_acl_association" "nrg_nrgp_hpwl_api_waf" {
  resource_arn = "${aws_api_gateway_rest_api.homeprotection_stage_nrgp_hpwl_api.arn}/stages/${local.api_gw_stage_name}"
  web_acl_arn  = module.homeprotection_stage_nrgp_hpwl_api.waf_acl_arn
}
