####################
# Agent API gateway WAF
####################
module "nrg_nrgp_oam_dev_agent_api_waf" {
  source = "../../modules/waf"

  common_name_prefix = "${local.common_name_prefix}-agent-api"
  common_tags        = local.common_tags
  scope              = "REGIONAL"
  ip_address_version = "IPV4"
  ip_addresses = concat(
    data.terraform_remote_state.nrg_shared_network_infrastructure_workspace_core.outputs.waf_nrg_ip_list,
    [local.nrg_network_cidr],
    local.azure_ranges
  )
}

####################
# Agent API gateway WAF association
####################
resource "aws_wafv2_web_acl_association" "nrg_nrgp_oam_dev_agent_api_waf_attachement" {
  for_each = toset(local.agent_api_stacks)

  resource_arn = aws_api_gateway_stage.nrg_nrgp_oam_dev_agent_api_stage[each.key].arn
  web_acl_arn  = module.nrg_nrgp_oam_dev_agent_api_waf.waf_acl_arn
}

####################
# Payment API gateway WAF
####################
module "nrg_nrgp_oam_dev_payment_api_waf" {
  source = "../../modules/waf"

  common_name_prefix = "${local.common_name_prefix}-payment-api"
  common_tags        = local.common_tags
  scope              = "REGIONAL"
  ip_address_version = "IPV4"
  ip_addresses = concat(
    data.terraform_remote_state.nrg_shared_network_infrastructure_workspace_core.outputs.waf_nrg_ip_list,
    [local.nrg_network_cidr],
    local.f5_asia_ranges,
    local.azure_ranges
  )
}

####################
# Payment API gateway WAF association
####################
resource "aws_wafv2_web_acl_association" "nrg_nrgp_oam_dev_payment_api_waf_attachement" {
  for_each = toset(local.payment_api_stacks)

  resource_arn = aws_api_gateway_stage.nrg_nrgp_oam_dev_payment_api_stage[each.key].arn
  web_acl_arn  = module.nrg_nrgp_oam_dev_payment_api_waf.waf_acl_arn
}

####################
# Partner API gateway WAF
####################
module "nrg_nrgp_oam_dev_partner_api_waf" {
  source = "../../modules/waf"

  common_name_prefix = "${local.common_name_prefix}-partner-api"
  common_tags        = local.common_tags
  scope              = "REGIONAL"
  ip_address_version = "IPV4"
  ip_addresses = concat(
    data.terraform_remote_state.nrg_shared_network_infrastructure_workspace_core.outputs.waf_nrg_ip_list,
    [local.nrg_network_cidr],
    local.f5_asia_ranges,
    local.azure_ranges
  )
}

####################
# Partner API gateway WAF association
####################
resource "aws_wafv2_web_acl_association" "nrg_nrgp_oam_dev_partner_api_waf_attachement" {
  for_each = toset(local.partner_api_stacks)

  resource_arn = aws_api_gateway_stage.nrg_nrgp_oam_dev_partner_api_stage[each.key].arn
  web_acl_arn  = module.nrg_nrgp_oam_dev_partner_api_waf.waf_acl_arn
}

####################
# Partner API gateway WAF log group
####################
resource "aws_cloudwatch_log_group" "nrg_nrgp_oam_dev_partner_api_waf_log_group" {
  name = "aws-waf-logs-${local.common_name_prefix}-partner-api-waf"
}

####################
# Partner API gateway WAF logging configuration
####################
resource "aws_wafv2_web_acl_logging_configuration" "nrg_nrgp_oam_dev_partner_api_waf_log_configuration" {
  log_destination_configs = [
    aws_cloudwatch_log_group.nrg_nrgp_oam_dev_partner_api_waf_log_group.arn
  ]

  resource_arn = module.nrg_nrgp_oam_dev_partner_api_waf.waf_acl_arn
}

####################
# Claim API gateway WAF
####################
module "nrg_nrgp_oam_dev_claim_api_waf" {
  source = "../../modules/waf"

  common_name_prefix = "${local.common_name_prefix}-claim-api"
  common_tags        = local.common_tags
  scope              = "REGIONAL"
  ip_address_version = "IPV4"
  ip_addresses = concat(
    data.terraform_remote_state.nrg_shared_network_infrastructure_workspace_core.outputs.waf_nrg_ip_list,
    [local.nrg_network_cidr],
    local.azure_ranges
  )
}

####################
# Claim API gateway WAF association
####################
resource "aws_wafv2_web_acl_association" "nrg_nrgp_oam_dev_claim_api_waf_attachement" {
  for_each = toset(local.claim_api_stacks)

  resource_arn = aws_api_gateway_stage.nrg_nrgp_oam_dev_claim_api_stage[each.key].arn
  web_acl_arn  = module.nrg_nrgp_oam_dev_claim_api_waf.waf_acl_arn
}
