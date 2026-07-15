####################
# Create App subnets for CNI Business API project
####################
resource "aws_subnet" "businessapi_app" {
  for_each = local.businessapi_subnets.app

  vpc_id            = aws_vpc.cni_prod_vpc.id
  cidr_block        = each.value.cidr
  availability_zone = each.key

  tags = merge(local.common_tags, {
    Name = "${local.businessapi_common_name_prefix}-app-subnet-${each.key}"
  })
}

#
####################
# Create App subnets for CNI Business API project
####################
resource "aws_subnet" "businessapi_app2" {
  for_each = local.businessapi_subnets.app2

  vpc_id            = aws_vpc.cni_prod_vpc.id
  cidr_block        = each.value.cidr
  availability_zone = each.key

  tags = merge(local.common_tags, {
    Name = "${local.businessapi_common_name_prefix}-app2-subnet-${each.key}"
  })
}
