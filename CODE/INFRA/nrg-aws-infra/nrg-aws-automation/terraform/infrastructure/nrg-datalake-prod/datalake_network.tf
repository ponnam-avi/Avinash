####################
# Create App subnets
####################
resource "aws_subnet" "datalake" {
  for_each = local.project_subnets.app

  vpc_id            = aws_vpc.nrg_datalake_prod.id
  cidr_block        = each.value.cidr
  availability_zone = each.key

  tags = merge(local.common_tags, {
    Name = "${local.datalake_common_name_prefix}-datalake-subnet-${each.key}"
  })
}

####################
# Create DataBricks subnets
####################
resource "aws_subnet" "databricks" {
  for_each = local.project_subnets.databricks

  vpc_id            = aws_vpc.nrg_datalake_prod.id
  cidr_block        = each.value.cidr
  availability_zone = each.key

  tags = merge(local.common_tags, {
    Name = "${local.datalake_common_name_prefix}-databricks-subnet-${each.key}"
  })
}