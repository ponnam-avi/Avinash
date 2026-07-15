####################
# Create DMZ subnets for NRG Sitecore Microsites project
####################
resource "aws_subnet" "sitecore_dmz" {
  for_each = local.sitecore_subnets.dmz

  vpc_id            = aws_vpc.nrg_prelive_vpc.id
  cidr_block        = each.value.cidr
  availability_zone = each.key

  tags = merge(
    local.common_tags,
    {
      Name           = "${local.sitecore_common_name_prefix}-dmz-subnet-${each.key}"
      OWResourceName = "${local.sitecore_common_name_prefix}-dmz-subnet-${each.key}"
    }
  )
}

####################
# Create App subnets for NRG Sitecore Microsites project
####################
resource "aws_subnet" "sitecore_app" {
  for_each = local.sitecore_subnets.app

  vpc_id            = aws_vpc.nrg_prelive_vpc.id
  cidr_block        = each.value.cidr
  availability_zone = each.key

  tags = merge(
    local.common_tags,
    {
      Name           = "${local.sitecore_common_name_prefix}-app-subnet-${each.key}"
      OWResourceName = "${local.sitecore_common_name_prefix}-app-subnet-${each.key}"
    }
  )
}

####################
# Create Solr subnets for NRG Sitecore Microsites project
####################
resource "aws_subnet" "sitecore_solr" {
  for_each = local.sitecore_subnets.solr

  vpc_id            = aws_vpc.nrg_prelive_vpc.id
  cidr_block        = each.value.cidr
  availability_zone = each.key

  tags = merge(
    local.common_tags,
    {
      Name           = "${local.sitecore_common_name_prefix}-solr-subnet-${each.key}"
      OWResourceName = "${local.sitecore_common_name_prefix}-solr-subnet-${each.key}"
    }
  )
}

####################
# Create DB subnets for NRG Sitecore Microsites project
####################
resource "aws_subnet" "sitecore_db" {
  for_each = local.sitecore_subnets.db

  vpc_id            = aws_vpc.nrg_prelive_vpc.id
  cidr_block        = each.value.cidr
  availability_zone = each.key

  tags = merge(
    local.common_tags,
    {
      Name           = "${local.sitecore_common_name_prefix}-db-subnet-${each.key}"
      OWResourceName = "${local.sitecore_common_name_prefix}-db-subnet-${each.key}"
    }
  )
}
