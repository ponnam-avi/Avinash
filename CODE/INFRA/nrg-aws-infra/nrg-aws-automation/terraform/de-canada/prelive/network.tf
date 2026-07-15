data "aws_vpc" "de_canada_prelive_vpc" {
  id = data.terraform_remote_state.infrastructure_de_canada_prelive.outputs.vpc_id
}

####################
# Create App Security Group 
####################
resource "aws_security_group" "de_canada_applb_sg" {
  name   = "${local.brand}-${local.project}-applb-${local.environment}-sg"
  vpc_id = data.terraform_remote_state.infrastructure_de_canada_prelive.outputs.vpc_id


  dynamic "ingress" {
    for_each = local.de_canada_prelive_alb_security_group_map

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
    Name           = "${local.common_name_prefix}-applb-sg"
    OWResourceName = "${local.ccoe_naming_standards.cloud_provider}-${local.common_name_prefix}-applb-sg"
  })
}

# Traffic to the ECS cluster should only come from the ALB's SG
resource "aws_security_group" "de_canada_ecs_tasks_sg" {
  name        = "${local.brand}-${local.project}-ecs-tasks-${local.environment}-sg"
  description = "allow inbound access from the ALB only"
  vpc_id      = data.terraform_remote_state.infrastructure_de_canada_prelive.outputs.vpc_id

  ingress {
    from_port       = 443
    to_port         = 443
    protocol        = "tcp"
    security_groups = [aws_security_group.de_canada_applb_sg.id]
  }

  ingress {
    from_port       = 80
    to_port         = 80
    protocol        = "tcp"
    security_groups = [aws_security_group.de_canada_applb_sg.id]
  }


  ingress {
    description     = "Allow 3540 to talk to Registration Fargate Service"
    from_port       = 3540
    to_port         = 3540
    protocol        = "tcp"
    security_groups = [aws_security_group.de_canada_applb_sg.id]
  }

  ingress {
    description     = "Allow 3570 to talk to Payment Fargate Service"
    from_port       = 3570
    to_port         = 3570
    protocol        = "tcp"
    security_groups = [aws_security_group.de_canada_applb_sg.id]
  }

  ingress {
    description     = "Allow 3580 to talk to Billing Fargate Service"
    from_port       = 3580
    to_port         = 3580
    protocol        = "tcp"
    security_groups = [aws_security_group.de_canada_applb_sg.id]
  }

  ingress {
    description     = "Allow 3590 to talk to Profile Fargate Service"
    from_port       = 3590
    to_port         = 3590
    protocol        = "tcp"
    security_groups = [aws_security_group.de_canada_applb_sg.id]
  }

  ingress {
    description     = "Allow 3600 to talk to Swap Fargate Service"
    from_port       = 3600
    to_port         = 3600
    protocol        = "tcp"
    security_groups = [aws_security_group.de_canada_applb_sg.id]
  }

  ingress {
    description     = "Allow 3610 to talk to TOS Fargate Service"
    from_port       = 3610
    to_port         = 3610
    protocol        = "tcp"
    security_groups = [aws_security_group.de_canada_applb_sg.id]
  }

  ingress {
    description     = "Allow 3620 to talk to Preferences Fargate Service"
    from_port       = 3620
    to_port         = 3620
    protocol        = "tcp"
    security_groups = [aws_security_group.de_canada_applb_sg.id]
  }

  ingress {
    description     = "Allow 3630 to talk to Security Fargate Service"
    from_port       = 3630
    to_port         = 3630
    protocol        = "tcp"
    security_groups = [aws_security_group.de_canada_applb_sg.id]
  }

  ingress {
    description     = "Allow 3640 to talk to History Fargate Service"
    from_port       = 3640
    to_port         = 3640
    protocol        = "tcp"
    security_groups = [aws_security_group.de_canada_applb_sg.id]
  }

  ingress {
    description     = "Allow 3670 to talk to Smart Start Fargate Service"
    from_port       = 3650
    to_port         = 3650
    protocol        = "tcp"
    security_groups = [aws_security_group.de_canada_applb_sg.id]
  }

  ingress {
    description     = "Allow 3660 to talk to Validation Fargate Service"
    from_port       = 3660
    to_port         = 3660
    protocol        = "tcp"
    security_groups = [aws_security_group.de_canada_applb_sg.id]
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

####################
# Create DB Security Group 
####################
resource "aws_security_group" "oe_db_sg" {
  name   = "${local.brand}-${local.project}-rds-${local.environment}"
  vpc_id = data.terraform_remote_state.infrastructure_de_canada_prelive.outputs.vpc_id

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
# Create Search Security Group 
####################
resource "aws_security_group" "oe_os_sg" {
  name   = "${local.brand}-${local.project}-opensearch-${local.environment}"
  vpc_id = data.terraform_remote_state.infrastructure_de_canada_prelive.outputs.vpc_id

  ingress {
    from_port = 443
    to_port   = 443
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
      Name           = "${local.common_name_prefix}-oe-aos-sg"
      OWResourceName = "${local.ccoe_naming_standards.cloud_provider}-${local.common_name_prefix}-oe-aos-sg"
    }
  )
}
