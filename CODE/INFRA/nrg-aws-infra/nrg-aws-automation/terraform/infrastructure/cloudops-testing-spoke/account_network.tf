####################
# Create App subnets for Current Account
# Define resources per subnet according to NRG namming convention 
# TODO: Create/Delete subnet sections by subnet names as per account requirements for example lambda, cache, db etc
####################
resource "aws_subnet" "az1a" {
  for_each = local.project_subnets.az1a

  vpc_id            = aws_vpc.cloudops_testing_spoke_vpc.id
  cidr_block        = each.value.cidr
  availability_zone = each.key

  tags = merge(local.common_tags, {
    Name = "${local.subnet_base_name}-az1a-subnet-${each.key}"
  })
}

resource "aws_subnet" "az1b" {
  for_each = local.project_subnets.az1b

  vpc_id            = aws_vpc.cloudops_testing_spoke_vpc.id
  cidr_block        = each.value.cidr
  availability_zone = each.key

  tags = merge(local.common_tags, {
    Name = "${local.subnet_base_name}-az1b-subnet-${each.key}"
  })
}

resource "aws_subnet" "spare" {
  for_each = local.project_subnets.spare

  vpc_id            = aws_vpc.cloudops_testing_spoke_vpc.id
  cidr_block        = each.value.cidr
  availability_zone = each.key

  tags = merge(local.common_tags, {
    Name = "${local.subnet_base_name}-spare-subnet-${each.key}"
  })
}