####################
# Create security group for App vlan
####################
resource "aws_security_group" "nrg_shared_app_sg" {
  name = "${local.brand}-${local.project}-app-${local.environment}"

  description = "Internal DNS Security Group"
  vpc_id      = data.terraform_remote_state.nrg_shared_network_infrastructure_workspace.outputs.vpc_id

  dynamic "ingress" {
    for_each = local.app_security_group_map

    content {
      from_port   = ingress.value.port
      to_port     = ingress.value.port
      protocol    = ingress.value.protocol
      description = ingress.value.description

      cidr_blocks = [
        local.nrg_network_cidr
      ]

    }
  }

  ingress {
    description = "Allow all from itself"
    from_port   = 0
    to_port     = 0
    protocol    = "-1"
    self        = true
  }

  egress {
    from_port   = 0
    to_port     = 0
    protocol    = "-1"
    cidr_blocks = ["0.0.0.0/0"]
  }

  tags = merge(
    local.common_tags,
    {
      Name = "${local.common_name_prefix}-app-sg"
    },
    {
      OWResourceName = "${local.ccoe_naming_standards.cloud_provider}-${local.common_name_prefix}-app-sg"
    }
  )
}
