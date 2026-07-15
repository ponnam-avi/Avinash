####################
# Create DMZ Routing Table for External ALB
####################
resource "aws_route_table" "sitecore_dmz_route_table" {
  vpc_id = data.aws_vpc.nrg_prod_vpc.id

  tags = merge(
    local.common_tags,
    {
      Name           = "${local.common_name_prefix}-dmz-route-table"
      OWResourceName = "${local.ccoe_naming_standards.cloud_provider}-${local.common_name_prefix}-dmz-route-table"
    }
  )
}

####################
# Create Route Table Entry to Internet Gateway
####################
resource "aws_route" "sitecore_dmz_route_to_igw" {
  route_table_id         = aws_route_table.sitecore_dmz_route_table.id
  destination_cidr_block = "0.0.0.0/0"
  gateway_id             = data.terraform_remote_state.nrg_prod_infrastructure_workspace.outputs.igw
}

####################
# Create Route Table Association for DMZ Subnet in AZ 1a
####################
resource "aws_route_table_association" "sitecore_dmz_subnet_1a" {
  subnet_id      = element(values(data.terraform_remote_state.nrg_prod_infrastructure_workspace.outputs.sitecore_dmz_subnets), 0)
  route_table_id = aws_route_table.sitecore_dmz_route_table.id
}

####################
# Create Route Table Association for DMZ Subnet in AZ 1b
####################
resource "aws_route_table_association" "sitecore_dmz_subnet_1b" {
  subnet_id      = element(values(data.terraform_remote_state.nrg_prod_infrastructure_workspace.outputs.sitecore_dmz_subnets), 1)
  route_table_id = aws_route_table.sitecore_dmz_route_table.id
}

####################
# Create Web DMZ Security Group for ALB
####################
resource "aws_security_group" "sitecore_dmz_sg" {
  name   = "${local.brand}-${local.project}-dmz-${local.environment}"
  vpc_id = data.aws_vpc.nrg_prod_vpc.id

  dynamic "ingress" {
    for_each = local.sitecore_alb_security_group_map

    content {
      description = ingress.key
      from_port   = ingress.value.port
      to_port     = ingress.value.port
      protocol    = ingress.value.protocol
      cidr_blocks = ["0.0.0.0/0"]
    }
  }

  egress {
    cidr_blocks = ["0.0.0.0/0"]
    from_port   = 0
    to_port     = 0
    protocol    = "-1"
  }

  tags = merge(
    local.common_tags,
    {
      Name           = "${local.common_name_prefix}-dmz-sg"
      OWResourceName = "${local.ccoe_naming_standards.cloud_provider}-${local.common_name_prefix}-dmz-sg"
    }
  )
}

####################
# Create Sitecore Internal ALB Security Group for Content Management Nodes
####################
resource "aws_security_group" "sitecore_app_alb_sg" {
  name   = "${local.brand}-${local.project}-app-alb-${local.environment}"
  vpc_id = data.aws_vpc.nrg_prod_vpc.id

  dynamic "ingress" {
    for_each = local.sitecore_alb_security_group_map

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
    cidr_blocks = ["0.0.0.0/0"]
    from_port   = 0
    to_port     = 0
    protocol    = "-1"
  }

  tags = merge(
    local.common_tags,
    {
      Name           = "${local.common_name_prefix}-app-alb-sg"
      OWResourceName = "${local.ccoe_naming_standards.cloud_provider}-${local.common_name_prefix}-app-alb-sg"
    }
  )
}

####################
# Create Sitecore App Security Group 
####################
resource "aws_security_group" "sitecore_app_sg" {
  name   = "${local.brand}-${local.project}-app-${local.environment}"
  vpc_id = data.aws_vpc.nrg_prod_vpc.id

  dynamic "ingress" {
    for_each = local.sitecore_app_security_group_map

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

  ingress {
    description = "Allow node instances within SG to talk to each other"
    from_port   = 0
    to_port     = 0
    protocol    = "-1"
    self        = true
  }

  egress {
    cidr_blocks = ["0.0.0.0/0"]
    from_port   = 0
    to_port     = 0
    protocol    = "-1"
  }

  tags = merge(
    local.common_tags,
    {
      Name           = "${local.common_name_prefix}-app-sg"
      OWResourceName = "${local.ccoe_naming_standards.cloud_provider}-${local.common_name_prefix}-app-sg"
    }
  )
}

####################
# Create DB Security Group 
####################
resource "aws_security_group" "sitecore_db_sg" {
  name   = "${local.brand}-${local.project}-rds-${local.environment}"
  vpc_id = data.aws_vpc.nrg_prod_vpc.id

  ingress {
    from_port = 1433
    to_port   = 1433
    protocol  = "tcp"

    cidr_blocks = [
      local.nrg_network_cidr
    ]
  }

  egress {
    protocol    = "-1"
    cidr_blocks = ["0.0.0.0/0"]
    from_port   = 0
    to_port     = 0
  }

  tags = merge(
    local.common_tags,
    {
      Name           = "${local.common_name_prefix}-db-sg"
      OWResourceName = "${local.ccoe_naming_standards.cloud_provider}-${local.common_name_prefix}-db-sg"
    }
  )
}

####################
# Create Redis Security Group 
####################
resource "aws_security_group" "sitecore_redis_sg" {
  name   = "${local.brand}-${local.project}-redis-${local.environment}"
  vpc_id = data.aws_vpc.nrg_prod_vpc.id

  ingress {
    description = "Allow Redis traffic"
    from_port   = 6379
    to_port     = 6379
    protocol    = "tcp"

    cidr_blocks = [
      local.nrg_network_cidr
    ]
  }

  egress {
    cidr_blocks = ["0.0.0.0/0"]
    from_port   = 0
    to_port     = 0
    protocol    = "-1"
  }

  tags = merge(
    local.common_tags,
    {
      Name           = "${local.common_name_prefix}-redis-sg"
      OWResourceName = "${local.ccoe_naming_standards.cloud_provider}-${local.common_name_prefix}-redis-sg"
    }
  )
}

####################
# Create Solr Security Group 
####################
resource "aws_security_group" "sitecore_solr_sg" {
  name   = "${local.brand}-${local.project}-solr-${local.environment}"
  vpc_id = data.aws_vpc.nrg_prod_vpc.id

  dynamic "ingress" {
    for_each = local.solr_security_group_map

    content {
      from_port   = ingress.value.port
      to_port     = ingress.value.port
      protocol    = ingress.value.protocol
      description = ingress.key

      cidr_blocks = [
        local.nrg_network_cidr
      ]
    }
  }

  ingress {
    description = "Allow node instances within SG to talk to each other"
    from_port   = 0
    to_port     = 0
    protocol    = "-1"
    self        = true
  }

  egress {
    cidr_blocks = ["0.0.0.0/0"]
    from_port   = 0
    to_port     = 0
    protocol    = "-1"
  }

  tags = merge(
    local.common_tags,
    {
      Name           = "${local.common_name_prefix}-solr-sg"
      OWResourceName = "${local.ccoe_naming_standards.cloud_provider}-${local.common_name_prefix}-solr-sg"
    }
  )
}
