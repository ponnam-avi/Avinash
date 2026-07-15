####################
## Create Route53 private hosted zone for homeprotection-prod.nrgdigitalawscloud.com
## TODO: Replace account name for e,g: nrg_datalake_tools_prod in the following. Make note of hyphen vs underscore.
####################
resource "aws_route53_zone" "nrg_datalake_tools_prod_private" {
  provider = aws.nrg_datalake_tools_prod

  name = "nrg-datalake-tools-prod.${local.aws_domain}"

  vpc {
    vpc_id = data.terraform_remote_state.infrastructure_nrg_datalake_tools_prod.outputs.vpc_id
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
## TODO: Replace account name for e,g: nrg_datalake_tools_prod in the following. Make note of hyphen vs underscore.
####################
resource "aws_route53_vpc_association_authorization" "nrg_datalake_tools_prod_nrgdigitalawscloud_zone" {
  provider = aws.nrg_datalake_tools_prod

  vpc_id  = aws_vpc.nrg_shared_vpc.id
  zone_id = aws_route53_zone.nrg_datalake_tools_prod_private.id
}

resource "aws_route53_zone_association" "nrg_datalake_tools_prod_nrgdigitalawscloud_zone" {
  vpc_id  = aws_route53_vpc_association_authorization.nrg_datalake_tools_prod_nrgdigitalawscloud_zone.vpc_id
  zone_id = aws_route53_vpc_association_authorization.nrg_datalake_tools_prod_nrgdigitalawscloud_zone.zone_id
}

####################
## Create Route53 Resource Share Principal Association for NRG Homeprotection prod account
## TODO: Replace account name for e,g: nrg_datalake_tools_prod in the following. Make note of hyphen vs underscore.
####################
resource "aws_ram_principal_association" "nrg_datalake_tools_prod_r53" {
  principal          = local.aws_account_id.nrg_datalake_tools_prod
  resource_share_arn = aws_ram_resource_share.shared_network_route53.arn
}

####################
## Create Route53 Resolver Inbound Rule Associations for NRG Homeprotection prod Prod VPC
## TODO: Replace account name for e,g: nrg_datalake_tools_prod in the following. Make note of hyphen vs underscore.
####################
resource "aws_route53_resolver_rule_association" "nrg_datalake_tools_prod_r53_inboud_rule_vpc_association" {
  provider = aws.nrg_datalake_tools_prod

  resolver_rule_id = aws_route53_resolver_rule.aws_domain_inbound_rule.id
  vpc_id           = data.terraform_remote_state.infrastructure_nrg_datalake_tools_prod.outputs.vpc_id
}

####################
## Create Route53 Resolver Outobund Rule Associations for NRG homeprotection prod VPC
## TODO: Replace account name for e,g: nrg_datalake_tools_prod in the following. Make note of hyphen vs underscore.
####################
resource "aws_route53_resolver_rule_association" "nrg_datalake_tools_prod_r53_outboud_rules_vpc_association" {
  provider = aws.nrg_datalake_tools_prod

  for_each = local.on_premise_domains_map

  resolver_rule_id = lookup(aws_route53_resolver_rule.on_premise_domains_forwarders_rule[each.key], "id", " ")
  vpc_id           = data.terraform_remote_state.infrastructure_nrg_datalake_tools_prod.outputs.vpc_id
}
#comment