####################
# Create Search Security Group 
####################
resource "aws_security_group" "data_marketplace_stage_es_sg" {
  name   = "${local.brand}-${local.project}-elasticsearch-${local.environment}"
  vpc_id = data.terraform_remote_state.nrg_datalake_stage_infrastructure_workspace.outputs.vpc_id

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
      Name           = "${local.common_name_prefix}-search-sg"
      OWResourceName = "${local.ccoe_naming_standards.cloud_provider}-${local.common_name_prefix}-search-sg"
    }
  )
}

####################
# Create App Security Group 
####################
resource "aws_security_group" "data_marketplace_stage_app_sg" {
  name   = "${local.brand}-${local.project}-app-${local.environment}"
  vpc_id = data.terraform_remote_state.nrg_datalake_stage_infrastructure_workspace.outputs.vpc_id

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
