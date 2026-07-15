####################
# Create App subnets for NRG Datalake DataMarketplace project
####################
resource "aws_subnet" "data_marketplace_app" {
  for_each = local.data_marketplace_subnets.app

  vpc_id            = aws_vpc.nrg_datalake_prod.id
  cidr_block        = each.value.cidr
  availability_zone = each.key

  tags = merge(local.common_tags, {
    Name = "${local.data_mktplace_common_name_prefix}-app-subnet-${each.key}"
  })
}

resource "aws_subnet" "data_marketplace_search" {
  for_each = local.data_marketplace_subnets.search

  vpc_id            = aws_vpc.nrg_datalake_prod.id
  cidr_block        = each.value.cidr
  availability_zone = each.key

  tags = merge(local.common_tags, {
    Name = "${local.data_mktplace_common_name_prefix}-search-subnet-${each.key}"
  })
}
####################
# Create vpcendpoint subnets
####################
resource "aws_subnet" "data_marketplace_prod_vpcendpoints" {
  for_each = local.data_marketplace_subnets.vpcendpoints

  vpc_id            = aws_vpc.nrg_datalake_prod.id
  cidr_block        = each.value.cidr
  availability_zone = each.key

  tags = merge(
    local.common_tags,
    {
      Name           = "${local.data_mktplace_common_name_prefix}-vpcendpoints-subnet-${each.key}"
      OWResourceName = "${local.data_mktplace_common_name_prefix}-vpcendpoints-subnet-${each.key}"
    }
  )
  
}