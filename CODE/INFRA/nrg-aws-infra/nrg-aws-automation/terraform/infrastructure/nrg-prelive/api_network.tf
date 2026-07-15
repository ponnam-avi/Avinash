####################
# Create spare subnets for NRG api project
####################
resource "aws_subnet" "api_spare" {
  for_each = local.api_subnets.spare

  vpc_id            = aws_vpc.nrg_prelive_vpc.id
  cidr_block        = each.value.cidr
  availability_zone = each.key

  tags = merge(
    local.common_tags,
    {
      Name           = "${local.api_common_name_prefix}-spare-subnet-${each.key}"
      OWResourceName = "${local.api_common_name_prefix}-spare-subnet-${each.key}"
    }
  )
}

####################
# Create App subnets for NRG api project
####################
resource "aws_subnet" "api_app" {
  for_each = local.api_subnets.app

  vpc_id            = aws_vpc.nrg_prelive_vpc.id
  cidr_block        = each.value.cidr
  availability_zone = each.key

  tags = merge(
    local.common_tags,
    {
      Name           = "${local.api_common_name_prefix}-app-subnet-${each.key}"
      OWResourceName = "${local.api_common_name_prefix}-app-subnet-${each.key}"
    }
  )
}

####################
# Create db subnets for NRG api project
####################
resource "aws_subnet" "api_db" {
  for_each = local.api_subnets.db

  vpc_id            = aws_vpc.nrg_prelive_vpc.id
  cidr_block        = each.value.cidr
  availability_zone = each.key

  tags = merge(
    local.common_tags,
    {
      Name           = "${local.api_common_name_prefix}-db-subnet-${each.key}"
      OWResourceName = "${local.api_common_name_prefix}-db-subnet-${each.key}"
    }
  )
}

####################
# Create cache subnets for NRG api project
####################
resource "aws_subnet" "api_cache" {
  for_each = local.api_subnets.cache

  vpc_id            = aws_vpc.nrg_prelive_vpc.id
  cidr_block        = each.value.cidr
  availability_zone = each.key

  tags = merge(
    local.common_tags,
    {
      Name           = "${local.api_common_name_prefix}-cache-subnet-${each.key}"
      OWResourceName = "${local.api_common_name_prefix}-cache-subnet-${each.key}"
    }
  )
}

####################
# Create lb subnets for NRG api project
####################
resource "aws_subnet" "api_lb" {
  for_each = local.api_subnets.lb

  vpc_id            = aws_vpc.nrg_prelive_vpc.id
  cidr_block        = each.value.cidr
  availability_zone = each.key

  tags = merge(
    local.common_tags,
    {
      Name           = "${local.api_common_name_prefix}-lb-subnet-${each.key}"
      OWResourceName = "${local.api_common_name_prefix}-lb-subnet-${each.key}"
    }
  )
}

####################
# Create vpc_interface subnets for NRG api project
####################
resource "aws_subnet" "api_vpc_interface" {
  for_each = local.api_subnets.vpc_interface

  vpc_id            = aws_vpc.nrg_prelive_vpc.id
  cidr_block        = each.value.cidr
  availability_zone = each.key

  tags = merge(
    local.common_tags,
    {
      Name           = "${local.api_common_name_prefix}-vpc-interface-subnet-${each.key}"
      OWResourceName = "${local.api_common_name_prefix}-vpc-interface-subnet-${each.key}"
    }
  )
}

####################
# Create App Security Group 
####################
resource "aws_security_group" "app_sg" {
  name   = "${local.brand}-app-${local.environment}-sg"
  vpc_id = aws_vpc.nrg_prelive_vpc.id


  dynamic "ingress" {
    for_each = local.app_security_group_map

    content {
      description = ingress.key
      from_port   = ingress.value.port
      to_port     = ingress.value.port
      protocol    = ingress.value.protocol
      cidr_blocks = [
        local.nrg_network_cidr
      ]
    }
  }
  egress {
    protocol    = "-1"
    cidr_blocks = ["0.0.0.0/0"]
    from_port   = 0
    to_port     = 0
  }

  tags = merge(local.common_tags, {
    Name           = "${local.api_common_name_prefix}-app-sg"
    OWResourceName = "${local.ccoe_naming_standards.cloud_provider}-${local.api_common_name_prefix}-app-sg"
  })
}

