####################
# Create App subnets for Current Account
# Define resources per subnet according to NRG namming convention 
####################
resource "aws_subnet" "app" {
  for_each = local.project_subnets.app

  vpc_id            = aws_vpc.current_account_vpc.id
  cidr_block        = each.value.cidr
  availability_zone = each.key

  tags = merge(local.common_tags, {
    Name = "${local.subnet_base_name}-app-subnet-${each.key}"
  })
}

resource "aws_subnet" "vpcendpoints" {
  for_each = local.project_subnets.vpcendpoints

  vpc_id            = aws_vpc.current_account_vpc.id
  cidr_block        = each.value.cidr
  availability_zone = each.key

  tags = merge(local.common_tags, {
    Name = "${local.subnet_base_name}-vpcendpoints-subnet-${each.key}"
  })
}

resource "aws_subnet" "lb" {
  for_each = local.project_subnets.lb

  vpc_id            = aws_vpc.current_account_vpc.id
  cidr_block        = each.value.cidr
  availability_zone = each.key

  tags = merge(local.common_tags, {
    Name = "${local.subnet_base_name}-lb-subnet-${each.key}"
  })
}

resource "aws_subnet" "adotemppoc" {
  for_each = local.project_subnets.adotemppoc

  vpc_id            = aws_vpc.current_account_vpc.id
  cidr_block        = each.value.cidr
  availability_zone = each.key

  tags = merge(local.common_tags, {
    Name = "${local.subnet_base_name}-adotemppoc-subnet-${each.key}"
  })
}