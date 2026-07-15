module "nrg-datalake-data-marketplace" {
  source = "../../modules/waf"

  common_name_prefix = "${local.common_name_prefix}-data-marketplace"
  common_tags        = local.common_tags
  description        = "API Gateway WAF ACL for Data Science DataBricks Callback API"
  scope              = "REGIONAL"
  ip_address_version = "IPV4"
  ip_addresses = ["3.237.73.224/28"]
}