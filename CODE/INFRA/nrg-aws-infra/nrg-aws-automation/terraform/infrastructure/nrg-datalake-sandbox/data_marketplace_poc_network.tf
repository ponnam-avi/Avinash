####################
# Create App subnets for NRG WSE - Weekly Summary Email project
####################
resource "aws_subnet" "data_marketplace_poc_app" {
  for_each = local.data_marketplace_poc_subnets.app

  vpc_id            = aws_vpc.nrg_datalake_sandbox_vpc.id
  cidr_block        = each.value.cidr
  availability_zone = each.key

  tags = merge(local.common_tags, {
    Name = "${local.data_mkt_poc_common_name_prefix}-app-subnet-${each.key}"
  })
}

resource "aws_subnet" "data_marketplace_poc_search" {
  for_each = local.data_marketplace_poc_subnets.search

  vpc_id            = aws_vpc.nrg_datalake_sandbox_vpc.id
  cidr_block        = each.value.cidr
  availability_zone = each.key

  tags = merge(local.common_tags, {
    Name = "${local.data_mkt_poc_common_name_prefix}-search-subnet-${each.key}"
  })
}
