####################
# Create App and Search subnets for Data Marketplace project
####################
resource "aws_subnet" "data_marketplace_stage_app" {
  for_each = local.data_marketplace_stage_subnets.app

  vpc_id            = aws_vpc.nrg_datalake_stage.id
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

resource "aws_subnet" "data_marketplace_stage_search" {
  for_each = local.data_marketplace_stage_subnets.search

  vpc_id            = aws_vpc.nrg_datalake_stage.id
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

####################
# Create vpcendpoint subnets
####################
resource "aws_subnet" "vpcendpoint" {
  for_each = local.data_marketplace_stage_subnets.vpcendpoint

  vpc_id            = aws_vpc.nrg_datalake_stage.id
  cidr_block        = each.value.cidr
  availability_zone = each.key

  tags = merge(local.common_tags, {
    Name            = "${local.data_mktplace_common_name_prefix}-vpcendpoint-subnet-${each.key}"
    OWResourceName  = "${local.data_mktplace_common_name_prefix}-vpcendpoint-subnet-${each.key}"
  })
}
