####################
# Create App subnets for NRG API project
####################
resource "aws_subnet" "lambda" {
  for_each = local.project_subnets.lambda

  vpc_id            = aws_vpc.nrg_api_prelive_vpc.id
  cidr_block        = each.value.cidr
  availability_zone = each.key

  tags = merge(local.common_tags, {
    Name = "${local.nrg_dehq_common_name_prefix}-lambda-subnet-${each.key}"
  })
}
