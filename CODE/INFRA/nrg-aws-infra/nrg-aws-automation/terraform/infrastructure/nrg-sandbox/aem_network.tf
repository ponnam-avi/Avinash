####################
# Create DMZ subnets for NRG AEM project
####################
resource "aws_subnet" "aem_dmz" {
  for_each = local.aem_subnets.dmz

  vpc_id            = aws_vpc.nrg_dev_vpc.id
  cidr_block        = each.value.cidr
  availability_zone = each.key

  tags = merge(
    local.common_tags,
    {
      Name           = "${local.aem_common_name_prefix}-dmz-subnet-${each.key}"
      OWResourceName = "${local.aem_common_name_prefix}-dmz-subnet-${each.key}"
    }
  )
}

####################
# Create App subnets for NRG AEM project
####################
resource "aws_subnet" "aem_app" {
  for_each = local.aem_subnets.app

  vpc_id            = aws_vpc.nrg_dev_vpc.id
  cidr_block        = each.value.cidr
  availability_zone = each.key

  tags = merge(
    local.common_tags,
    {
      Name           = "${local.aem_common_name_prefix}-app-subnet-${each.key}"
      OWResourceName = "${local.aem_common_name_prefix}-app-subnet-${each.key}"
    }
  )
}