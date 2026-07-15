####################
# Get reference to VPC from Terraform Cloud state
# Note: vpc_id is used throughout project
####################
data "aws_vpc" "de_vpc" {
  id = data.terraform_remote_state.infrastructure_de.outputs.vpc_id
}

####################
# Create DB Security Group 
####################
resource "aws_security_group" "de_db_sg" {
  name   = "${local.brand}-${local.account}-rds-${local.environment}"
  vpc_id = data.aws_vpc.de_vpc.id

  ingress {
    from_port = 3306
    to_port   = 3306
    protocol  = "tcp"

    cidr_blocks = [
      data.terraform_remote_state.infrastructure_de.outputs.vpc_cidr_block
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