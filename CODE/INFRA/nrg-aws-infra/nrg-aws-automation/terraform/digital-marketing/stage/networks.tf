#############################
# Security Group: Internal ALB 
#############################
data "aws_ec2_managed_prefix_list" "cloudfront_prefix_list" {
  name = "com.amazonaws.global.cloudfront.origin-facing"
}

data "aws_vpc" "digital_marketing_vpc" {
  id = data.terraform_remote_state.infrastructure_nrg_digital_marketing_stage.outputs.vpc_id
}

resource "aws_security_group" "digital_marketing_applb_sg" {
  name        = "${local.common_name_prefix}-applb-sg"
  description = "Allow only CloudFront to ALB"
  vpc_id      = data.terraform_remote_state.infrastructure_nrg_digital_marketing_stage.outputs.vpc_id

  dynamic "ingress" {
    for_each = local.digital_marketing_alb_security_group_map

    content {
      description      = "${ingress.key}-ingress"
      from_port        = ingress.value.port
      to_port          = ingress.value.port
      protocol         = ingress.value.protocol
      prefix_list_ids  = [data.aws_ec2_managed_prefix_list.cloudfront_prefix_list.id]
    }
  }
  
  egress {
    description = "Allow all outbound"
    from_port   = 0
    to_port     = 0
    protocol    = "-1"
    cidr_blocks = ["0.0.0.0/0"]
  }

  tags = merge(
    local.common_tags,
    {
      Name           = "${local.common_name_prefix}-applb-sg"
      OWResourceName = "${local.ccoe_naming_standards.cloud_provider}-${local.common_name_prefix}-applb-sg"
    }
  )
}

# Traffic to the ECS cluster should only come from the ALB's SG
resource "aws_security_group" "digital_marketing_ecs_tasks_sg" {
  name        = "${local.common_name_prefix}-ecs-tasks-sg"
  description = "Allow inbound from ALB only"
  vpc_id      = data.terraform_remote_state.infrastructure_nrg_digital_marketing_stage.outputs.vpc_id

  dynamic "ingress" {
    for_each = local.target_group_config
    
    content {
      description     = "Allow port ${ingress.value.port} to ${ingress.key} Fargate service"
      from_port       = ingress.value.port
      to_port         = ingress.value.port
      protocol        = "tcp"
      security_groups = [aws_security_group.digital_marketing_applb_sg.id]
    }
  }

  egress {
    description = "Allow all outbound"
    from_port   = 0
    to_port     = 0
    protocol    = "-1"
    cidr_blocks = ["0.0.0.0/0"]
  }

  tags = merge(
    local.common_tags,
    {
      Name           = "${local.common_name_prefix}-ecs-tasks-sg"
      OWResourceName = "${local.ccoe_naming_standards.cloud_provider}-${local.common_name_prefix}-ecs-tasks-sg"
    }
  )
} 

####################
# Create DB Security Group 
####################
resource "aws_security_group" "digital_marketing_db_sg" {
  name   = "${local.brand}-${local.account}-rds-${local.environment}"
  vpc_id = data.aws_vpc.digital_marketing_vpc.id

  ingress {
    from_port = 3306
    to_port   = 3306
    protocol  = "tcp"

    cidr_blocks = [
      data.terraform_remote_state.infrastructure_nrg_digital_marketing_stage.outputs.vpc_cidr_block
    ]
  }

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

#############################
# Create VPC Endpoints (VPCE) Security group to allow ECS tasks to access VPC endpoints
#############################

resource "aws_security_group" "digital_marketing_vpce_sg" {
  name        = "${local.common_name_prefix}-vpce-sg"
  description = "Allow ECS tasks to access VPC endpoints"
  vpc_id      = data.terraform_remote_state.infrastructure_nrg_digital_marketing_stage.outputs.vpc_id

  ingress {
    description     = "Allow from ECS tasks"
    from_port       = 443
    to_port         = 443
    protocol        = "tcp"
    cidr_blocks = [
        local.nrg_network_cidr
      ]
  }

  egress {
    description = "Allow all outbound"
    from_port   = 0
    to_port     = 0
    protocol    = "-1"
    cidr_blocks = ["0.0.0.0/0"]
  }

  tags = merge(
    local.common_tags,
    {
     Name           = "${local.common_name_prefix}-vpce-sg"
     OWResourceName = "${local.ccoe_naming_standards.cloud_provider}-${local.common_name_prefix}-vpce-sg"
    }
  )
}
