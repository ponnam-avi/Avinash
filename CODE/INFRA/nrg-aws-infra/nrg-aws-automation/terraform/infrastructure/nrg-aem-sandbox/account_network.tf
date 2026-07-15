####################
# Create App subnets for Current Account
# Define resources per subnet according to NRG namming convention 
####################
resource "aws_subnet" "servers" {
  for_each = local.project_subnets.servers

  vpc_id            = aws_vpc.nrg_aem_sandbox_vpc.id
  cidr_block        = each.value.cidr
  availability_zone = each.key

  tags = merge(
    local.common_tags,
    {
    Name = "${local.subnet_base_name}-servers-subnet-${each.key}"
    },
    {
      OWResourceName = "${local.ccoe_naming_standards.cloud_provider}-${local.common_name_prefix}-servers-subnet"
    }
  )
}
####################
# Create ALB subnets for Current Account
# Define resources per subnet according to NRG namming convention 
####################
resource "aws_subnet" "Loadbalancer" {
  for_each = local.project_subnets.Loadbalancer

  vpc_id            = aws_vpc.nrg_aem_sandbox_vpc.id
  cidr_block        = each.value.cidr
  availability_zone = each.key

  tags = merge(
    local.common_tags,
    {
    Name = "${local.subnet_base_name}-Loadbalancer-subnet-${each.key}"
    },
    {
      OWResourceName = "${local.ccoe_naming_standards.cloud_provider}-${local.common_name_prefix}-Loadbalancer-subnet"
    }
  )
}
####################
# Create ALB subnets for Current Account
# Define resources per subnet according to NRG namming convention 
####################
resource "aws_subnet" "LB" {
  for_each = local.project_subnets.LB

  vpc_id            = aws_vpc.nrg_aem_sandbox_vpc.id
  cidr_block        = each.value.cidr
  availability_zone = each.key

  tags = merge(
    local.common_tags,
    {
    Name = "${local.subnet_base_name}-LB-subnet-${each.key}"
    },
    {
      OWResourceName = "${local.ccoe_naming_standards.cloud_provider}-${local.common_name_prefix}-LB-subnet"
    }
  )
}
