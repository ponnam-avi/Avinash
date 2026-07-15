####################
# Create App subnets for Genesys Stream Call Logs s3 VPC Enpoint
####################
resource "aws_subnet" "genesys_app" {
  for_each = local.genesys_subnets.app

  vpc_id            = aws_vpc.nrg_pci_prod_vpc.id
  cidr_block        = each.value.cidr
  availability_zone = each.key

  tags = merge(
    local.common_tags,
    {
      Name           = "${local.genesys_common_name_prefix}-app-subnet-${each.key}"
      OWResourceName = "${local.genesys_common_name_prefix}-app-subnet-${each.key}"
    }
  )
}

