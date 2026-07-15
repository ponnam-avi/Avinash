####################
# Create App, Search, and VPC Endpoints subnets for Data Marketplace project
####################
resource "aws_subnet" "data_marketplace_dev_app" {
  for_each = local.data_marketplace_dev_subnets.app

  vpc_id            = aws_vpc.new_nrg_datalake_dev_vpc.id
  cidr_block        = each.value.cidr
  availability_zone = each.key

  tags = merge(
    local.common_tags,
    {
      Name           = "${local.data_mktplace_common_name_prefix}-app-subnet-${each.key}"
      OWResourceName = "${local.data_mktplace_common_name_prefix}-app-subnet-${each.key}"
    }
  )
}

resource "aws_subnet" "data_marketplace_dev_search" {
  for_each = local.data_marketplace_dev_subnets.search

  vpc_id            = aws_vpc.new_nrg_datalake_dev_vpc.id
  cidr_block        = each.value.cidr
  availability_zone = each.key

  tags = merge(
    local.common_tags,
    {
      Name           = "${local.data_mktplace_common_name_prefix}-search-subnet-${each.key}"
      OWResourceName = "${local.data_mktplace_common_name_prefix}-search-subnet-${each.key}"
    }
  )
}

resource "aws_subnet" "data_marketplace_dev_vpcendpoints" {
  for_each = local.data_marketplace_dev_subnets.vpcendpoints

  vpc_id            = aws_vpc.new_nrg_datalake_dev_vpc.id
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