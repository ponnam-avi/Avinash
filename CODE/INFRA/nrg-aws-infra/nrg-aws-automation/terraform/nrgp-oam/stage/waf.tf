####################
# Agent API gateway WAF
####################
module "nrg_nrgp_oam_stage_agent_api_waf" {
  source = "../../modules/waf"

  common_name_prefix = "${local.common_name_prefix}-agent-api"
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
# Agent API gateway WAF log group
####################
resource "aws_cloudwatch_log_group" "nrg_nrgp_oam_stage_agent_api_waf_log_group" {
  name = "aws-waf-logs-${local.common_name_prefix}-agent-api-waf"
}

####################
# Agent API gateway WAF logging configuration
####################
resource "aws_wafv2_web_acl_logging_configuration" "nrg_nrgp_oam_stage_agent_api_waf_log_configuration" {
  log_destination_configs = [
    aws_cloudwatch_log_group.nrg_nrgp_oam_stage_agent_api_waf_log_group.arn
  ]

  resource_arn = module.nrg_nrgp_oam_stage_agent_api_waf.waf_acl_arn
}

####################
# Agent API gateway WAF association
####################
resource "aws_wafv2_web_acl_association" "nrg_nrgp_oam_stage_agent_api_waf_attachement" {
  resource_arn = aws_api_gateway_stage.nrg_nrgp_oam_stage_agent_api_stage.arn
  web_acl_arn  = module.nrg_nrgp_oam_stage_agent_api_waf.waf_acl_arn
}

####################
# Payment API gateway WAF
####################
module "nrg_nrgp_oam_stage_payment_api_waf" {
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
# Payment API gateway WAF log group
####################
resource "aws_cloudwatch_log_group" "nrg_nrgp_oam_stage_payment_api_waf_log_group" {
  name = "aws-waf-logs-${local.common_name_prefix}-payment-api-waf"
}

####################
# Payment API gateway WAF logging configuration
####################
resource "aws_wafv2_web_acl_logging_configuration" "nrg_nrgp_oam_stage_payment_api_waf_log_configuration" {
  log_destination_configs = [
    aws_cloudwatch_log_group.nrg_nrgp_oam_stage_payment_api_waf_log_group.arn
  ]

  resource_arn = module.nrg_nrgp_oam_stage_payment_api_waf.waf_acl_arn
}

####################
# Payment API gateway WAF association
####################
resource "aws_wafv2_web_acl_association" "nrg_nrgp_oam_stage_payment_api_waf_attachement" {
  resource_arn = aws_api_gateway_stage.nrg_nrgp_oam_stage_payment_api_stage.arn
  web_acl_arn  = module.nrg_nrgp_oam_stage_payment_api_waf.waf_acl_arn
}

####################
# Partner API gateway WAF
####################
module "nrg_nrgp_oam_stage_partner_api_waf" {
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
resource "aws_wafv2_web_acl_association" "nrg_nrgp_oam_stage_partner_api_waf_attachement" {
  resource_arn = aws_api_gateway_stage.nrg_nrgp_oam_stage_partner_api_stage.arn
  web_acl_arn  = module.nrg_nrgp_oam_stage_partner_api_waf.waf_acl_arn
}

####################
# Partner API gateway WAF log group
####################
resource "aws_cloudwatch_log_group" "nrg_nrgp_oam_stage_partner_api_waf_log_group" {
  name = "aws-waf-logs-${local.common_name_prefix}-partner-api-waf"
}

####################
# Partner API gateway WAF logging configuration
####################
resource "aws_wafv2_web_acl_logging_configuration" "nrg_nrgp_oam_stage_partner_api_waf_log_configuration" {
  log_destination_configs = [
    aws_cloudwatch_log_group.nrg_nrgp_oam_stage_partner_api_waf_log_group.arn
  ]

  resource_arn = module.nrg_nrgp_oam_stage_partner_api_waf.waf_acl_arn
}

####################
# Claim API gateway WAF
####################
module "nrg_nrgp_oam_stage_claim_api_waf" {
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
resource "aws_wafv2_web_acl_association" "nrg_nrgp_oam_stage_claim_api_waf_attachement" {
  resource_arn = aws_api_gateway_stage.nrg_nrgp_oam_stage_claim_api_stage.arn
  web_acl_arn  = module.nrg_nrgp_oam_stage_claim_api_waf.waf_acl_arn
}

####################
# Claim API gateway WAF log group
####################
resource "aws_cloudwatch_log_group" "nrg_nrgp_oam_stage_claim_api_waf_log_group" {
  name = "aws-waf-logs-${local.common_name_prefix}-claim-api-waf"
}

####################
# Claim API gateway WAF logging configuration
####################
resource "aws_wafv2_web_acl_logging_configuration" "nrg_nrgp_oam_stage_claim_api_waf_log_configuration" {
  log_destination_configs = [
    aws_cloudwatch_log_group.nrg_nrgp_oam_stage_claim_api_waf_log_group.arn
  ]

  resource_arn = module.nrg_nrgp_oam_stage_claim_api_waf.waf_acl_arn
}

####################
# Portal API gateway WAF
####################
module "nrg_nrgp_oam_stage_portal_api_waf" {
  source = "../../modules/waf"

  common_name_prefix = "${local.common_name_prefix}-portal-api"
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
# Portal API gateway WAF association
####################
resource "aws_wafv2_web_acl_association" "nrg_nrgp_oam_stage_portal_api_waf_attachement" {
  resource_arn = aws_api_gateway_stage.nrg_nrgp_oam_stage_portal_api_stage.arn
  web_acl_arn  = module.nrg_nrgp_oam_stage_portal_api_waf.waf_acl_arn
}

####################
# Portal API gateway WAF log group
####################
resource "aws_cloudwatch_log_group" "nrg_nrgp_oam_stage_portal_api_waf_log_group" {
  name = "aws-waf-logs-${local.common_name_prefix}-portal-api-waf"
}

####################
# Portal API gateway WAF logging configuration
####################
resource "aws_wafv2_web_acl_logging_configuration" "nrg_nrgp_oam_stage_portal_api_waf_log_configuration" {
  log_destination_configs = [
    aws_cloudwatch_log_group.nrg_nrgp_oam_stage_portal_api_waf_log_group.arn
  ]

  resource_arn = module.nrg_nrgp_oam_stage_portal_api_waf.waf_acl_arn
}

####################
# Application load balancer WAF with logging
####################
module "nrg_nrgp_oam_stage_alb_waf" {
  source = "../../modules/waf"

  common_name_prefix = "${local.common_name_prefix}-alb"
  common_tags        = local.common_tags
  scope              = "REGIONAL"
  ip_address_version = "IPV4"
  ip_addresses = concat(
    data.terraform_remote_state.nrg_shared_network_infrastructure_workspace_core.outputs.waf_nrg_ip_list,
    [local.nrg_network_cidr]
  )
}

####################
# Application load balancer WAF association
####################
resource "aws_wafv2_web_acl_association" "nrg_nrgp_oam_stage_ecs_alb_waf" {
  resource_arn = aws_lb.nrg_nrgp_oam_stage_ecs_alb.arn
  web_acl_arn  = module.nrg_nrgp_oam_stage_alb_waf.waf_acl_arn
}
