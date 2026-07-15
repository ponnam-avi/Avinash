####################
# Create WAF IPSet
####################
resource "aws_wafv2_ip_set" "ip_list" {
  name               = "${var.common_name_prefix}-ip-list"
  description        = "NRG Managed List of NRG IPs"
  scope              = var.scope
  ip_address_version = var.ip_address_version
  addresses          = var.ip_addresses

  tags = merge(var.common_tags, {
    Name = "${var.common_name_prefix}-waf-ip-set"
  })
}

####################
# Create WAF Rule Group
####################
resource "aws_wafv2_rule_group" "base_rule_group" {
  name        = "${var.common_name_prefix}-rule-group"
  description = "NRG Managed Rule Group to Match on NRG IPs"
  scope       = var.scope
  capacity    = 2

  rule {
    name     = "NRG-CLIENT-IP-MATCH"
    priority = 0

    action {
      allow {}
    }

    statement {

      ip_set_reference_statement {
        arn = aws_wafv2_ip_set.ip_list.arn
      }
    }

    visibility_config {
      cloudwatch_metrics_enabled = false
      metric_name                = "friendly-rule-metric-name"
      sampled_requests_enabled   = false
    }
  }

  rule {
    name     = "NRG-CLIENT-IP-MATCH-X-FORWARDED-FOR"
    priority = 1

    action {
      allow {}
    }

    statement {

      ip_set_reference_statement {
        arn = aws_wafv2_ip_set.ip_list.arn

        ip_set_forwarded_ip_config {
          header_name       = "X-Forwarded-For"
          fallback_behavior = "MATCH"
          position          = "FIRST"
        }
      }
    }

    visibility_config {
      cloudwatch_metrics_enabled = false
      metric_name                = "friendly-rule-metric-name"
      sampled_requests_enabled   = false
    }
  }

  visibility_config {
    cloudwatch_metrics_enabled = false
    metric_name                = "friendly-metric-name"
    sampled_requests_enabled   = false
  }

  tags = merge(var.common_tags, {
    Name = "${var.common_name_prefix}-waf-rule-group"
  })
}

####################
# Create WAF ACL
####################
resource "aws_wafv2_web_acl" "acl" {
  name        = "${var.common_name_prefix}-acl"
  description = var.description
  scope       = var.scope

  default_action {
    block {}
  }

  rule {
    name     = "Allow-NRG-Network-Traffic"
    priority = 0

    override_action {
      none {}
    }

    statement {
      rule_group_reference_statement {
        arn = aws_wafv2_rule_group.base_rule_group.arn
      }
    }

    visibility_config {
      cloudwatch_metrics_enabled = false
      metric_name                = "friendly-rule-metric-name"
      sampled_requests_enabled   = false
    }
  }

  tags = merge(var.common_tags, {
    Name = "${var.common_name_prefix}-waf-acl"
  })

  visibility_config {
    cloudwatch_metrics_enabled = false
    metric_name                = "friendly-metric-name"
    sampled_requests_enabled   = false
  }
}
