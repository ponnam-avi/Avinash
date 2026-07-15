####################
## Create Route53 private hosted zone for nrgdigitalawscloud.com
####################
resource "aws_route53_zone" "nrg_shared_network_private" {
  name = local.aws_domain

  vpc {
    vpc_id = aws_vpc.nrg_shared_vpc.id
  }

  lifecycle {
    ignore_changes = [vpc]
  }

  tags = merge(local.common_tags, {
    Name = "${local.common_name_prefix}-r53-zone"
  })
}

####################
## Create Route53 inbound resolver endpoints
####################
resource "aws_route53_resolver_endpoint" "r53_resolver_inbound_endpoint" {
  name      = "${local.brand}-${local.environment}-resolver-inbound"
  direction = "INBOUND"

  security_group_ids = [
    aws_security_group.internal_dns_securitygroup.id
  ]

  dynamic "ip_address" {
    for_each = [for subnet in aws_subnet.dns : subnet.id]

    content {
      subnet_id = ip_address.value
    }
  }

  tags = merge(local.common_tags, {
    Name = "${local.common_name_prefix}-resolver-inbound"
  })
}

####################
## Create Route53 outbound resolver endpoints
####################
resource "aws_route53_resolver_endpoint" "r53_resolver_outbound_endpoint" {
  name      = "${local.brand}-${local.environment}-resolver-outbound"
  direction = "OUTBOUND"

  security_group_ids = [
    aws_security_group.internal_dns_securitygroup.id
  ]

  dynamic "ip_address" {
    for_each = [for subnet in aws_subnet.dns : subnet.id]

    content {
      subnet_id = ip_address.value
    }
  }

  tags = merge(local.common_tags, {
    Name = "${local.common_name_prefix}-resolver-outbound"
  })
}

####################
## Create Route53 resolver rules for on-premise domains
####################
resource "aws_route53_resolver_rule" "on_premise_domains_forwarders_rule" {
  for_each = local.on_premise_domains_map

  domain_name          = each.value
  name                 = "outbound-rule-${each.key}"
  rule_type            = "FORWARD"
  resolver_endpoint_id = aws_route53_resolver_endpoint.r53_resolver_outbound_endpoint.id

  dynamic "target_ip" {
    for_each = local.domain_controllers_map

    content {
      ip = target_ip.value
    }
  }

  depends_on = [
    aws_route53_resolver_endpoint.r53_resolver_outbound_endpoint
  ]

  tags = merge(local.common_tags, {
    Name = "${local.common_name_prefix}-outbound-rule"
  })
}

####################
## Create Route53 resolver rules for aws domain, nrgdigitalawsclound.com
####################
resource "aws_route53_resolver_rule" "aws_domain_inbound_rule" {

  domain_name          = local.aws_domain
  name                 = "inbound-rule-nrgdigitalawscloud"
  rule_type            = "FORWARD"
  resolver_endpoint_id = aws_route53_resolver_endpoint.r53_resolver_outbound_endpoint.id

  dynamic "target_ip" {
    for_each = aws_route53_resolver_endpoint.r53_resolver_inbound_endpoint.ip_address

    content {
      ip = target_ip.value.ip
    }
  }

  depends_on = [
    aws_route53_resolver_endpoint.r53_resolver_inbound_endpoint
  ]

  tags = merge(local.common_tags, {
    Name = "${local.common_name_prefix}-inbound-rule-${local.aws_domain}"
  })
}

####################
## Create Route53 resolver rule associations with nrg_shared_network VPC for on-premise domains
####################
resource "aws_route53_resolver_rule_association" "ad_domains_vpc_rule_associations" {

  for_each = local.on_premise_domains_map

  resolver_rule_id = lookup(aws_route53_resolver_rule.on_premise_domains_forwarders_rule[each.key], "id", " ")
  vpc_id           = aws_vpc.nrg_shared_vpc.id

  depends_on = [
    aws_route53_resolver_rule.on_premise_domains_forwarders_rule
  ]
}

####################
## Create Route53 resolver rule associations with nrg_shared_network VPC for aws domain, nrgdigitalawscloud.com
####################
# resource "aws_route53_resolver_rule_association" "aws_domain_vpc_rule_associations" {

#   resolver_rule_id = aws_route53_resolver_rule.aws_domain_inbound_rule.id
#   vpc_id           = aws_vpc.nrg_shared_vpc.id

#   depends_on = [
#     aws_route53_resolver_rule.aws_domain_inbound_rule
#   ]
# }

####################
## Create Route53 Resource Share for the NRG Shared Network account 
####################
resource "aws_ram_resource_share" "shared_network_route53" {
  name                      = "${replace(local.account, "_", "-")}-r53-resource-share"
  allow_external_principals = false

  tags = merge(local.common_tags, {
    Name = "${local.common_name_prefix}-r53-resource-share"
  })
}

####################
## Create Resource Shares Association for NRG Shared Network Route53 Inbound/Outbound Rules
####################
resource "aws_ram_resource_association" "on_premise_domains_rule_ram_associations" {
  for_each = local.on_premise_domains_map

  resource_arn       = lookup(aws_route53_resolver_rule.on_premise_domains_forwarders_rule[each.key], "arn", " ")
  resource_share_arn = aws_ram_resource_share.shared_network_route53.arn

  depends_on = [
    aws_route53_resolver_rule.on_premise_domains_forwarders_rule
  ]
}

resource "aws_ram_resource_association" "aws_domain_rule_ram_associations" {
  resource_arn       = aws_route53_resolver_rule.aws_domain_inbound_rule.arn
  resource_share_arn = aws_ram_resource_share.shared_network_route53.arn

  depends_on = [
    aws_route53_resolver_rule.aws_domain_inbound_rule
  ]
}
