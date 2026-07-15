## NRG Digital WAFV2 configurations - START ##
data "aws_region" "current" {}

data "aws_caller_identity" "current" {}

## Create common cloudWatch log group policy to allow WAFv2 ACLs to write logs to cloidwatch logs.
resource "aws_cloudwatch_log_resource_policy" "waf_cloudwatch_log_policy" {
  policy_document = data.aws_iam_policy_document.waf_cloudwatch_log_policy.json
  policy_name     = "digital-waf-acl-cw-log-policy"
}

data "aws_iam_policy_document" "waf_cloudwatch_log_policy" {
  version = "2012-10-17"
  statement {
    effect = "Allow"
    principals {
      identifiers = ["delivery.logs.amazonaws.com"]
      type        = "Service"
    }
    actions   = ["logs:CreateLogStream", "logs:PutLogEvents"]
    resources = ["${module.digital_cloudfront_wafv2_acl.aws_cloudwatch_log_group_arn}:*", "${module.digital_regional_wafv2_acl.aws_cloudwatch_log_group_arn}:*"]
    condition {
      test     = "ArnLike"
      values   = ["arn:aws:logs:${data.aws_region.current.region}:${data.aws_caller_identity.current.account_id}:*"]
      variable = "aws:SourceArn"
    }
    condition {
      test     = "StringEquals"
      values   = [tostring(data.aws_caller_identity.current.account_id)]
      variable = "aws:SourceAccount"
    }
  }
}


## Create a set of NRG base rule groups(CLOUDFRONT)
module "digital_cloudfort_wafv2_base_rule_groups" {
  source = "app.terraform.io/nrg-digital/digital-wafv2-rule-group/aws"
  scope  = "CLOUDFRONT"
  ip_addresses = concat(
    data.terraform_remote_state.nrg_shared_network_infrastructure_core_workspace.outputs.waf_nrg_ip_list,
    local.waf_additional_nrg_allowed_ip_list
  )
  blacklisted_ip_addresses = local.waf_nrg_blacklisted_ip_list  
  tags                     = local.common_tags
}
## Create a set of NRG base rule groups(REGIONAL).
module "digital_regional_wafv2_base_rule_groups" {
  source = "app.terraform.io/nrg-digital/digital-wafv2-rule-group/aws"
  scope  = "REGIONAL"
  ip_addresses = concat(
    data.terraform_remote_state.nrg_shared_network_infrastructure_core_workspace.outputs.waf_nrg_ip_list,
    local.waf_additional_nrg_allowed_ip_list
  )
  blacklisted_ip_addresses = local.waf_nrg_blacklisted_ip_list  
  tags                     = local.common_tags
}
## Create a wafv2 acl for all Global Resources(CLOUDFRONT)
module "digital_cloudfront_wafv2_acl" {
  source = "app.terraform.io/nrg-digital/digital-wafv2/aws"

  name        = "digital-cloudfront-waf-acl"
  acl_type    = local.environment != "prod" ? "private" : "public"
  scope       = "CLOUDFRONT"
  description = "WAFv2 Web ACL for global cloudfront distribution"
  #ip_addresses                                      = data.terraform_remote_state.nrg_shared_network_infrastructure_workspace_core.outputs.waf_nrg_ip_list
  waf_acl_mode                                 = "BLOCK" # Set to "MONITOR" for testing and finetuning waf rules. Default is "BLOCK
  nrg_base_blacklisted_ip_match_rule_group_arn = module.digital_cloudfort_wafv2_base_rule_groups.nrg_base_blacklisted_ip_match_rule_group_arn
  nrg_base_ip_match_rule_group_arn             = module.digital_cloudfort_wafv2_base_rule_groups.nrg_base_ip_match_rule_group_arn
  nrg_base_geo_location_rule_group_arn         = module.digital_cloudfort_wafv2_base_rule_groups.nrg_base_geo_location_rule_group_arn
  nrg_base_allow_verified_bots_rule_group_arn  = module.digital_cloudfort_wafv2_base_rule_groups.nrg_base_allow_verified_bots_rule_group_arn
  nrg_base_rate_limit_rule_group_arn           = module.digital_cloudfort_wafv2_base_rule_groups.nrg_base_rate_limit_rule_group_arn

  waf_AWSManagedRulesCommonRuleSet_actions_override = local.waf_AWSManagedRulesCommonRuleSet_actions_override
  waf_AWSManagedRulesSQLiRuleSet_actions_override   = local.waf_AWSManagedRulesSQLiRuleSet_actions_override
  waf_AWSManagedRulesBotControlRuleSet_actions_override = local.waf_AWSManagedRulesBotControlRuleSet_actions_override

  tags = local.common_tags
}
## Create a wafv2 acl for all REGIONAL Resources(Api Gateway,AWS ALB etc...)
module "digital_regional_wafv2_acl" {
  source = "app.terraform.io/nrg-digital/digital-wafv2/aws"

  name        = "digital-regional-waf-acl"
  acl_type    = local.environment != "prod" ? "private" : "public"
  scope       = "REGIONAL"
  description = "WAFv2 Web ACL for regional resources like Api Gateway and AWS ALB"
  #ip_addresses                                      = data.terraform_remote_state.nrg_shared_network_infrastructure_workspace_core.outputs.waf_nrg_ip_list
  waf_acl_mode                                 = "BLOCK" # Set to "MONITOR" for testing and finetuning waf rules. Default is "BLOCK
  nrg_base_blacklisted_ip_match_rule_group_arn = module.digital_regional_wafv2_base_rule_groups.nrg_base_blacklisted_ip_match_rule_group_arn
  nrg_base_ip_match_rule_group_arn             = module.digital_regional_wafv2_base_rule_groups.nrg_base_ip_match_rule_group_arn
  nrg_base_geo_location_rule_group_arn         = module.digital_regional_wafv2_base_rule_groups.nrg_base_geo_location_rule_group_arn
  nrg_base_allow_verified_bots_rule_group_arn  = module.digital_regional_wafv2_base_rule_groups.nrg_base_allow_verified_bots_rule_group_arn
  nrg_base_rate_limit_rule_group_arn           = module.digital_regional_wafv2_base_rule_groups.nrg_base_rate_limit_rule_group_arn

  waf_AWSManagedRulesCommonRuleSet_actions_override = local.waf_AWSManagedRulesCommonRuleSet_actions_override
  waf_AWSManagedRulesSQLiRuleSet_actions_override   = local.waf_AWSManagedRulesSQLiRuleSet_actions_override
  waf_AWSManagedRulesBotControlRuleSet_actions_override = local.waf_AWSManagedRulesBotControlRuleSet_actions_override

  tags = local.common_tags
}

### WAF ACLs for prelive AEM sites - start
### since AEM prelive sites are hosted in PROD aws accounts we will have to explicitly create following two private WAF ACLs for them.
module "digital_prelive_cloudfront_wafv2_acl" {
  source = "app.terraform.io/nrg-digital/digital-wafv2/aws"

  name        = "digital-prelive-cloudfront-waf-acl"
  acl_type    = "private"
  scope       = "CLOUDFRONT"
  description = "WAFv2 Web ACL for global cloudfront distribution of prelive sites hosted in PROD AWS Account."
  #ip_addresses                                      = data.terraform_remote_state.nrg_shared_network_infrastructure_workspace_core.outputs.waf_nrg_ip_list
  waf_acl_mode                                 = "BLOCK" # Set to "MONITOR" for testing and finetuning waf rules. Default is "BLOCK
  nrg_base_blacklisted_ip_match_rule_group_arn = module.digital_cloudfort_wafv2_base_rule_groups.nrg_base_blacklisted_ip_match_rule_group_arn
  nrg_base_ip_match_rule_group_arn             = module.digital_cloudfort_wafv2_base_rule_groups.nrg_base_ip_match_rule_group_arn
  nrg_base_geo_location_rule_group_arn         = module.digital_cloudfort_wafv2_base_rule_groups.nrg_base_geo_location_rule_group_arn
  nrg_base_allow_verified_bots_rule_group_arn  = module.digital_cloudfort_wafv2_base_rule_groups.nrg_base_allow_verified_bots_rule_group_arn
  nrg_base_rate_limit_rule_group_arn           = module.digital_cloudfort_wafv2_base_rule_groups.nrg_base_rate_limit_rule_group_arn

  waf_AWSManagedRulesCommonRuleSet_actions_override = local.waf_AWSManagedRulesCommonRuleSet_actions_override
  waf_AWSManagedRulesSQLiRuleSet_actions_override   = local.waf_AWSManagedRulesSQLiRuleSet_actions_override
  waf_AWSManagedRulesBotControlRuleSet_actions_override = local.waf_AWSManagedRulesBotControlRuleSet_actions_override

  tags = local.common_tags
}

### WAF ACLs for prelive AEM sites - end



## NRG Digital WAFV2 configurations - END ##

## AWS WAF CloudWatch Dashboard
module "wafv2-dashboard-cloudfront" {
  source        = "app.terraform.io/nrg-digital/digital-wafv2-cloudwatch-dashboard/aws"
  wafv2_web_acl = module.digital_cloudfront_wafv2_acl.waf_acl
}

## AWS WAF CloudWatch Dashboard ( Prelive www and content sites hosted in PROD AWS Account )
module "wafv2-dashboard-prelive-cloudfront" {
  source        = "app.terraform.io/nrg-digital/digital-wafv2-cloudwatch-dashboard/aws"
  wafv2_web_acl = module.digital_prelive_cloudfront_wafv2_acl.waf_acl
}


module "wafv2-dashboard-regional" {
  source        = "app.terraform.io/nrg-digital/digital-wafv2-cloudwatch-dashboard/aws"
  wafv2_web_acl = module.digital_regional_wafv2_acl.waf_acl
}

## AWS cloudwatch query definitions, needed for debugging and deeper analysis of logs:
resource "aws_cloudwatch_query_definition" "waf_acl_log_insights_queries" {
  for_each        = local.log_insights_queries
  name            = "digital-waf-log-analysis/${each.key}"
  log_group_names = each.value.log_group_names
  query_string    = each.value.query_string
}

# --- ADDING THIS FOR PRELIVE QUERIES ---
resource "aws_cloudwatch_query_definition" "waf_acl_log_insights_queries_prelive" {
  for_each        = local.log_insights_queries_prelive
  name            = "digital-waf-log-analysis-prelive/${each.key}"
  log_group_names = each.value.log_group_names
  query_string    = each.value.query_string
}

locals {
  # CloudWatch Log Insights queries for WAF logs analysis.
  log_insights_queries = jsondecode(file("../../nrg-digital-commons/configs/waf/waf-cloudwatch-log-insights-queries.json"))

  # --- ADDING THIS FOR PRELIVE ---
  log_insights_queries_prelive = jsondecode(file("../../nrg-digital-commons/configs/waf/waf-cloudwatch-log-insights-queries-prelive.json"))

  # Additional NRG IP addresses to be added to WAF IP match rule group.
  waf_additional_nrg_allowed_ip_list_file_content = file("../../nrg-digital-commons/configs/waf/waf-additional-allowed-ip-list.txt")

  waf_additional_nrg_allowed_ip_list = [
    for line in split("\n", local.waf_additional_nrg_allowed_ip_list_file_content) : trimspace(line)
    if !startswith(trimspace(line), "#") && trimspace(line) != ""
  ]

  # NRG Blacklisted IP addresses to be added to WAF IP match rule group.
  waf_nrg_blacklisted_ip_list_file_content = file("../../nrg-digital-commons/configs/waf/waf-nrg-blacklisted-ip-list.txt")

  waf_nrg_blacklisted_ip_list = [
    for line in split("\n", local.waf_nrg_blacklisted_ip_list_file_content) : trimspace(line)
    if !startswith(trimspace(line), "#") && trimspace(line) != ""
  ]

  # Local variables to handle WAF exceptions/exclusions for specific AWS Managed Rules which requires overriding the default actions on rules.
  waf_AWSManagedRulesCommonRuleSet_actions_override = [
    { rule_name       = "NoUserAgent_HEADER"
      override_action = "block"
      exclusion_list  = []
    },
    { rule_name       = "UserAgent_BadBots_HEADER"
      override_action = "block"
      exclusion_list  = []
    },
    { rule_name       = "SizeRestrictions_QUERYSTRING"
      override_action = "block"
      exclusion_list  = []
    },
    { rule_name       = "SizeRestrictions_Cookie_HEADER"
      override_action = "count"
      exclusion_list  = [20480] # Cookie size limits in bytes. Default is 10,240 bytes.
    },
    { rule_name       = "SizeRestrictions_BODY"
      override_action = "count"
      exclusion_list  = ["\\/api\\/v1\\/enrollment\\/.*\\/submit-enrollment"]
    },
    { rule_name       = "SizeRestrictions_URIPATH"
      override_action = "block"
      exclusion_list  = []
    },
    { rule_name       = "EC2MetaDataSSRF_BODY"
      override_action = "count"
      exclusion_list  = ["(?:localhost|127\\.0\\.0\\.1)"]
    },
    { rule_name       = "EC2MetaDataSSRF_COOKIE"
      override_action = "count"
      exclusion_list  = ["(?:localhost|127\\.0\\.0\\.1)"]
    },
    { rule_name       = "EC2MetaDataSSRF_URIPATH"
      override_action = "block"
      exclusion_list  = []
    },
    { rule_name       = "EC2MetaDataSSRF_QUERYARGUMENTS"
      override_action = "block"
      exclusion_list  = []
    },
    { rule_name       = "GenericLFI_QUERYARGUMENTS"
      override_action = "block"
      exclusion_list  = []
    },
    { rule_name       = "GenericLFI_URIPATH"
      override_action = "block"
      exclusion_list  = []
    },
    { rule_name       = "GenericLFI_BODY"
      override_action = "block"
      exclusion_list  = []
    },
    { rule_name       = "RestrictedExtensions_URIPATH"
      override_action = "block"
      exclusion_list  = []
    },
    { rule_name       = "RestrictedExtensions_QUERYARGUMENTS"
      override_action = "block"
      exclusion_list  = []
    },
    { rule_name       = "GenericRFI_QUERYARGUMENTS"
      override_action = "block"
      exclusion_list  = []
    },
    { rule_name       = "GenericRFI_BODY"
      override_action = "block"
      exclusion_list  = []
    },
    { rule_name       = "GenericRFI_URIPATH"
      override_action = "block"
      exclusion_list  = []
    },
    { rule_name       = "CrossSiteScripting_COOKIE"
      override_action = "block"
      exclusion_list  = []
    },
    { rule_name       = "CrossSiteScripting_QUERYARGUMENTS"
      override_action = "block"
      exclusion_list  = []
    },
    { rule_name       = "CrossSiteScripting_BODY"
      override_action = "block"
      exclusion_list  = []
    },
    { rule_name       = "CrossSiteScripting_URIPATH"
      override_action = "block"
      exclusion_list  = []
    }
  ]


  waf_AWSManagedRulesSQLiRuleSet_actions_override = [
    { rule_name       = "SQLi_QUERYARGUMENTS"
      override_action = "block"
      exclusion_list  = []
    },
    { rule_name       = "SQLiExtendedPatterns_QUERYARGUMENTS"
      override_action = "block"
      exclusion_list  = []
    },
    { rule_name       = "SQLi_BODY"
      override_action = "block"
      exclusion_list  = []
    },
    { rule_name       = "SQLiExtendedPatterns_BODY"
      override_action = "block"
      exclusion_list  = []
    },
    { rule_name       = "SQLi_COOKIE"
      override_action = "count"
      exclusion_list  = ["optimizelyOptOut", "optimizelyDomainTestCookie"]
    },
    { rule_name       = "SQLi_URIPATH"
      override_action = "block"
      exclusion_list  = []
    }
  ]

  waf_AWSManagedRulesBotControlRuleSet_actions_override = [
    { rule_name       = "CategoryAdvertising"
      override_action = "block"
      exclusion_list  = []
    },
    { rule_name       = "CategoryArchiver"
      override_action = "block"
      exclusion_list  = []
    },
    { rule_name       = "CategoryContentFetcher"
      override_action = "block"
      exclusion_list  = []
    },
    { rule_name       = "CategoryEmailClient"
      override_action = "block"
      exclusion_list  = []
    },
    { rule_name       = "CategoryHttpLibrary"
      override_action = "count"
      exclusion_list  = ["java", "apache", "axios", "curl"]
    },
    { rule_name       = "CategoryLinkChecker"
      override_action = "block"
      exclusion_list  = []
    },
    { rule_name       = "CategoryMiscellaneous"
      override_action = "block"
      exclusion_list  = []
    },
    { rule_name       = "CategoryMonitoring"
      override_action = "block"
      exclusion_list  = []
    },
    { rule_name       = "CategoryScrapingFramework"
      override_action = "block"
      exclusion_list  = []
    },
    { rule_name       = "CategorySearchEngine"
      override_action = "block"
      exclusion_list  = []
    },
    { rule_name       = "CategorySecurity"
      override_action = "block"
      exclusion_list  = []
    },
    { rule_name       = "CategorySeo"
      override_action = "block"
      exclusion_list  = []
    },
    { rule_name       = "CategorySocialMedia"
      override_action = "block"
      exclusion_list  = []
    },
    { rule_name       = "CategoryAI"
      override_action = "block"
      exclusion_list  = []
    },
    { rule_name       = "SignalAutomatedBrowser"
      override_action = "count"
      exclusion_list  = []
    },
    { rule_name       = "SignalKnownBotDataCenter"
      override_action = "block"
      exclusion_list  = []
    },
    { rule_name       = "SignalNonBrowserUserAgent"
      override_action = "count"
      exclusion_list  = []
    }
  ]
}
