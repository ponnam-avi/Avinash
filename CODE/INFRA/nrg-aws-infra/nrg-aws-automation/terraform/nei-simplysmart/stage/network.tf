####################
# Create DB Security Group 
####################
resource "aws_security_group" "simplysmart_db_sg" {
  name   = "${local.brand}-${local.project}-rds-${local.environment}"
  vpc_id = data.terraform_remote_state.nei_stage_infrastructure_workspace.outputs.vpc_id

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
# Create App Security Group 
####################
resource "aws_security_group" "simplysmart_app_sg" {
  name   = "${local.brand}-${local.project}-app-${local.environment}"
  vpc_id = data.terraform_remote_state.nei_stage_infrastructure_workspace.outputs.vpc_id

  ingress {
    from_port = 22
    to_port   = 22
    protocol  = "tcp"

    cidr_blocks = [
      local.nrg_network_cidr
    ]
  }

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
      Name           = "${local.common_name_prefix}-app-sg"
      OWResourceName = "${local.ccoe_naming_standards.cloud_provider}-${local.common_name_prefix}-app-sg"
    }
  )
}
