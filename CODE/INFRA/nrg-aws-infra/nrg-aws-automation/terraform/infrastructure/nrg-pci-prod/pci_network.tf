####################
# Create App subnets for Genesys Stream Call Logs s3 VPC Enpoint
####################
resource "aws_subnet" "pci_app" {
  for_each = local.pci_subnets.app

  vpc_id            = aws_vpc.nrg_pci_prod_vpc.id
  cidr_block        = each.value.cidr
  availability_zone = each.key

  tags = merge(
    local.common_tags,
    {
      Name           = "${local.pci_common_name_prefix}-app-subnet-${each.key}"
      OWResourceName = "${local.pci_common_name_prefix}-app-subnet-${each.key}"
    }
  )
}

resource "aws_subnet" "pci_vpcendpoint" {
  for_each = local.pci_subnets.vpcendpoints

  vpc_id            = aws_vpc.nrg_pci_prod_vpc.id
  cidr_block        = each.value.cidr
  availability_zone = each.key

  tags = merge(
    local.common_tags,
    {
      Name           = "${local.pci_common_name_prefix}-vpcendpoint-subnet-${each.key}"
      OWResourceName = "${local.pci_common_name_prefix}-vpcendpoint-subnet-${each.key}"
    }
  )
}

resource "aws_subnet" "pci_db" {
  for_each = local.pci_subnets.db

  vpc_id            = aws_vpc.nrg_pci_prod_vpc.id
  cidr_block        = each.value.cidr
  availability_zone = each.key

  tags = merge(
    local.common_tags,
    {
      Name           = "${local.pci_common_name_prefix}-db-subnet-${each.key}"
      OWResourceName = "${local.pci_common_name_prefix}-db-subnet-${each.key}"
    }
  )
}

