####################
# Create App Security Group 
####################
resource "aws_security_group" "app_sg" {
  name   = "${local.brand}-${local.project}-app-${local.environment}"
  vpc_id = data.aws_vpc.nrg_vpc.id

  ingress {
    from_port = 443
    to_port   = 443
    protocol  = "tcp"

    cidr_blocks = [
      local.nrg_network_cidr
    ]
  }

  ingress {
    from_port = 80
    to_port   = 80
    protocol  = "tcp"

    cidr_blocks = [
      local.nrg_network_cidr
    ]
  }
/*
  ingress {
    from_port = 80
    to_port   = 80
    protocol  = "tcp"

    prefix_list_ids = [
      local.nrg_pci_managed_prefix_list_id
    ]
  }
*/
  egress {
    protocol    = "-1"
    cidr_blocks = ["0.0.0.0/0"]
    from_port   = 0
    to_port     = 0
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
# Create Search Security Group 
####################
resource "aws_security_group" "app_os_sg" {
  name   = "${local.brand}-${local.project}-opensearch-${local.environment}"
  vpc_id = data.aws_vpc.nrg_vpc.id

  ingress {
    from_port = 443
    to_port   = 443
    protocol  = "tcp"

    cidr_blocks = [
      local.nrg_network_cidr
    ]
  }

  tags = merge(
    local.common_tags,
    {
      Name           = "${local.common_name_prefix}-search-sg"
      OWResourceName = "${local.ccoe_naming_standards.cloud_provider}-${local.common_name_prefix}-search-sg"
    }
  )
}

####################
# Create DB Security Group 
####################
resource "aws_security_group" "oe_db_sg" {
  name   = "${local.brand}-${local.project}-rds-${local.environment}"
  vpc_id = data.aws_vpc.nrg_vpc.id

  ingress {
    from_port = 3306
    to_port   = 3306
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
# Create NRG Spec Services ECS Security Group 
# Traffic to the ECS cluster should only come from the ALB's SG
####################

resource "aws_security_group" "nrg_spec_svc_ecs_tasks_sg" {
  name        = "${local.brand}-${local.project}-ecs-tasks-${local.environment}-sg"
  description = "allow inbound access from the ALB only"
  vpc_id      = data.aws_vpc.nrg_vpc.id

  ingress {
    from_port       = 443
    to_port         = 443
    protocol        = "tcp"
    security_groups = [aws_security_group.app_sg.id]
  }

  ingress {
    from_port       = 80
    to_port         = 80
    protocol        = "tcp"
    security_groups = [aws_security_group.app_sg.id]
  }

  dynamic "ingress" {
    for_each = local.nrg_spec_svc_ecs_security_group_map

    content {
      description = "Allow ${ingress.value.port} to talk to ${ingress.key} Fargate Service"   
      from_port   = ingress.value.port
      to_port     = ingress.value.port
      protocol    = ingress.value.protocol
      security_groups = [aws_security_group.app_sg.id]
    }
  }

  dynamic "ingress" {
    for_each = local.nrg_pci_svc_ecs_security_group_map

    content {
      description = "Allow ${ingress.value.port} to talk to ${ingress.key} Fargate Service"   
      from_port   = ingress.value.port
      to_port     = ingress.value.port
      protocol    = ingress.value.protocol
      security_groups = [aws_security_group.app_sg.id]
    }
  }

  egress {
    protocol    = "-1"
    from_port   = 0
    to_port     = 0
    cidr_blocks = ["0.0.0.0/0"]
  }

  tags = merge(local.common_tags, {
    Name           = "${local.common_name_prefix}-ecs-tasks-sg"
    OWResourceName = "${local.ccoe_naming_standards.cloud_provider}-${local.common_name_prefix}-ecs-tasks-sg"
  })
}