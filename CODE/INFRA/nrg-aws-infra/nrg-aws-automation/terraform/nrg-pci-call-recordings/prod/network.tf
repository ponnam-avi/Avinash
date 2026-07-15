resource "aws_security_group" "aws_datasync_agent_sg" {
  name        = "${local.brand}-${local.project}-aws-datasync-agent-${local.environment}-sg"
  vpc_id      = data.terraform_remote_state.infrastructure_workspace.outputs.vpc_id

  dynamic "ingress" {
    for_each = local.aws_datasync_agent_security_group_map

    content {
      description = ingress.value.description
      from_port   = ingress.value.port
      to_port     = ingress.value.port
      protocol    = ingress.value.protocol
      cidr_blocks = [
        local.nrg_network_cidr
      ]
    }
  }

  ingress {
    description = "Allow TCP traffic from datasync agent to vpc endpoint"
    from_port   = 1024
    to_port     = 1064
    protocol    = "tcp"
    cidr_blocks = [local.nrg_network_cidr]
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
      Name           = "${local.common_name_prefix}-app-sg"
      OWResourceName = "${local.common_name_prefix}-app-sg"
    }
  )
}

####################
# Create DB Security Group 
####################
resource "aws_security_group" "db_sg" {
  name   = "${local.brand}-${local.project}-rds-${local.environment}"
  vpc_id = data.aws_vpc.nrg_pci_vpc.id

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