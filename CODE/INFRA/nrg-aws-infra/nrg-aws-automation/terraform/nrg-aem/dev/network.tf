####################
# Create DMZ Routing Table for External ALB
####################
resource "aws_route_table" "aws_dmz_route_table" {
  vpc_id = data.aws_vpc.nrg_dev_vpc.id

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
resource "aws_route" "aem_dmz_route_to_igw" {
  route_table_id         = aws_route_table.aws_dmz_route_table.id
  destination_cidr_block = "0.0.0.0/0"
  gateway_id             = data.terraform_remote_state.nrg_dev_infrastructure_workspace.outputs.igw
}

####################
# Create Route Table Association for DMZ Subnet in AZ 1a
####################
resource "aws_route_table_association" "aem_dmz_subnet_1a" {
  subnet_id      = element(values(data.terraform_remote_state.nrg_dev_infrastructure_workspace.outputs.aem_dmz_subnets), 0)
  route_table_id = aws_route_table.aws_dmz_route_table.id
}

####################
# Create Route Table Association for DMZ Subnet in AZ 1b
####################
resource "aws_route_table_association" "aem_dmz_subnet_1b" {
  subnet_id      = element(values(data.terraform_remote_state.nrg_dev_infrastructure_workspace.outputs.aem_dmz_subnets), 1)
  route_table_id = aws_route_table.aws_dmz_route_table.id
}

####################
# Create Web DMZ Security Group for ALB that connects to Dispatcher(Public www sites)
####################
resource "aws_security_group" "aem_dmz_sg" {
  name   = "${local.brand}-${local.project}-dmz-${local.environment}"
  vpc_id = data.aws_vpc.nrg_dev_vpc.id

  dynamic "ingress" {
    for_each = local.aem_dmz_alb_security_group_map

    content {
      description = ingress.key
      from_port   = ingress.value.port
      to_port     = ingress.value.port
      protocol    = ingress.value.protocol
      cidr_blocks = ["0.0.0.0/0"]
    }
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
      Name           = "${local.common_name_prefix}-dmz-sg"
      OWResourceName = "${local.common_name_prefix}-dmz-sg"
    }
  )
}

####################
# Create AEM Internal ALB Security Group for CMS Dispatcher (Author)
####################
resource "aws_security_group" "aem_app_alb_sg" {
  name   = "${local.brand}-${local.project}-app-alb-${local.environment}"
  vpc_id = data.aws_vpc.nrg_dev_vpc.id

  dynamic "ingress" {
    for_each = local.aem_dmz_alb_security_group_map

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

  tags = merge(
    local.common_tags,
    {
      Name           = "${local.common_name_prefix}-app-alb-sg"
      OWResourceName = "${local.common_name_prefix}-app-alb-sg"
    }
  )
}

####################
# Create AEM App Security Group 
####################
resource "aws_security_group" "aem_app_sg" {
  name   = "${local.brand}-${local.project}-app-${local.environment}"
  vpc_id = data.aws_vpc.nrg_dev_vpc.id

  dynamic "ingress" {
    for_each = local.aem_app_security_group_map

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

  dynamic "ingress" {
    for_each = local.aem_app_sec_group_map

    content {
      description = ingress.key
      from_port   = ingress.value.port
      to_port     = ingress.value.port
      protocol    = ingress.value.protocol
      cidr_blocks = ingress.value.agent_pools_cidr
    }
  }

  ingress {
    description = "Allow node instances within SG to talk to each other"
    from_port   = 0
    to_port     = 0
    protocol    = "-1"
    self        = true
  }

  ingress {
    from_port = 80
    to_port = 80
    protocol = "tcp"
    security_groups = ["${aws_security_group.aem_app_alb_sg.id}"]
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
