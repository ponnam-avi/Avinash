####################
# Create DMZ subnets for NRG AEM project
####################
resource "aws_subnet" "aem_dmz" {
  for_each = local.aem_subnets.dmz

  vpc_id            = aws_vpc.nrg_prod_vpc.id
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

  vpc_id            = aws_vpc.nrg_prod_vpc.id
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

####################
# Create App subnets for NRG AEM project
####################
resource "aws_subnet" "aem_spare1" {
  for_each = local.aem_subnets.spare1

  vpc_id            = aws_vpc.nrg_prod_vpc.id
  cidr_block        = each.value.cidr
  availability_zone = each.key

  tags = merge(local.common_tags, {
    Name           = "${local.aem_common_name_prefix}-spare1-subnet-${each.key}"
    OWResourceName = "${local.aem_common_name_prefix}-spare1-subnet-${each.key}"
  })
}

####################
# Create App subnets for NRG AEM project
####################
resource "aws_subnet" "aem_spare2" {
  for_each = local.aem_subnets.spare2

  vpc_id            = aws_vpc.nrg_prod_vpc.id
  cidr_block        = each.value.cidr
  availability_zone = each.key

  tags = merge(local.common_tags, {
    Name           = "${local.aem_common_name_prefix}-spare2-subnet-${each.key}"
    OWResourceName = "${local.aem_common_name_prefix}-spare2-subnet-${each.key}"
  })
}