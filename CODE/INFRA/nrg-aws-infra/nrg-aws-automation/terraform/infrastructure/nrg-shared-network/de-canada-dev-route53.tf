####################
## Create Route53 private hosted zone for de-canada-dev.nrgdigitalawscloud.com
####################
resource "aws_route53_zone" "de_canada_dev_private" {
  provider = aws.de_canada_dev

  name = "de-canada-dev.${local.aws_domain}"

  vpc {
    vpc_id = data.terraform_remote_state.infrastructure_de_canada_dev.outputs.vpc_id
  }

  lifecycle {
    ignore_changes = [vpc]
  }

  tags = merge(local.common_tags, {
    Name = "${local.common_name_prefix}-r53-zone"
  })
}

####################
## Create Route53 associate to share with nrg_shared_network account
####################
resource "aws_route53_vpc_association_authorization" "de_canada_dev_nrgdigitalawscloud_zone" {
  provider = aws.de_canada_dev

  vpc_id  = aws_vpc.nrg_shared_vpc.id
  zone_id = aws_route53_zone.de_canada_dev_private.id
}

resource "aws_route53_zone_association" "de_canada_dev_nrgdigitalawscloud_zone" {
  vpc_id  = aws_route53_vpc_association_authorization.de_canada_dev_nrgdigitalawscloud_zone.vpc_id
  zone_id = aws_route53_vpc_association_authorization.de_canada_dev_nrgdigitalawscloud_zone.zone_id
}

####################
## Create Route53 Resource Share Principal Association for NRG De-canada dev account
####################
resource "aws_ram_principal_association" "de_canada_dev_r53" {
  principal          = local.aws_account_id.de_canada_dev
  resource_share_arn = aws_ram_resource_share.shared_network_route53.arn
}

####################
## Create Route53 Resolver Inbound Rule Associations for NRG De-canada dev Prod VPC
####################
resource "aws_route53_resolver_rule_association" "de_canada_dev_r53_inboud_rule_vpc_association" {
  provider = aws.de_canada_dev

  resolver_rule_id = aws_route53_resolver_rule.aws_domain_inbound_rule.id
  vpc_id           = data.terraform_remote_state.infrastructure_de_canada_dev.outputs.vpc_id
}

####################
## Create Route53 Resolver Outobund Rule Associations for NRG de-canada dev VPC
####################
resource "aws_route53_resolver_rule_association" "de_canada_dev_r53_outboud_rules_vpc_association" {
  provider = aws.de_canada_dev

  for_each = local.on_premise_domains_map

  resolver_rule_id = lookup(aws_route53_resolver_rule.on_premise_domains_forwarders_rule[each.key], "id", " ")
  vpc_id           = data.terraform_remote_state.infrastructure_de_canada_dev.outputs.vpc_id
}
#comment