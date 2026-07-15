####################
# Create App subnets for Current Account
# Define resources per subnet according to NRG namming convention 
####################
resource "aws_subnet" "lambda" {
  for_each = local.project_subnets.lambda

  vpc_id            = aws_vpc.ccr_stage_vpc.id
  cidr_block        = each.value.cidr
  availability_zone = each.key

  tags = merge(local.common_tags, {
    Name = "${local.subnet_base_name}-lambda-subnet-${each.key}"
  })
}

resource "aws_subnet" "spare1" {
  for_each = local.project_subnets.spare1

  vpc_id            = aws_vpc.ccr_stage_vpc.id
  cidr_block        = each.value.cidr
  availability_zone = each.key

  tags = merge(local.common_tags, {
    Name = "${local.subnet_base_name}-spare1-subnet-${each.key}"
  })
}

resource "aws_subnet" "spare2" {
  for_each = local.project_subnets.spare2

  vpc_id            = aws_vpc.ccr_stage_vpc.id
  cidr_block        = each.value.cidr
  availability_zone = each.key

  tags = merge(local.common_tags, {
    Name = "${local.subnet_base_name}-spare2-subnet-${each.key}"
  })
}

resource "aws_subnet" "vpcendpoints" {
  for_each = local.project_subnets.vpcendpoints

  vpc_id            = aws_vpc.ccr_stage_vpc.id
  cidr_block        = each.value.cidr
  availability_zone = each.key

  tags = merge(local.common_tags, {
    Name = "${local.subnet_base_name}-vpcendpoints-subnet-${each.key}"
  })
}