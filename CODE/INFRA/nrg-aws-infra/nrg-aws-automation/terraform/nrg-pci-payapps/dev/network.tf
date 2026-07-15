####################
# Create App Security Group 
####################
resource "aws_security_group" "paycc_app_sg" {
  name   = "${local.brand}-${local.project}-app-${local.environment}-sg"
  vpc_id = data.aws_vpc.nrg_pci_aws_vpc.id


  dynamic "ingress" {
    for_each = local.app_security_group_map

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
    Name           = "${local.common_name_prefix}-app-sg"
    OWResourceName = "${local.ccoe_naming_standards.cloud_provider}-${local.common_name_prefix}-app-sg"
  })
}


####################
# Create Dynatrace Internal ALB Security Group for ActiveGates
####################
resource "aws_security_group" "dynatrace_activegate_alb_sg" {
  name   = "${local.common_name_prefix}-activegate-alb-sg"
  vpc_id = data.aws_vpc.nrg_pci_aws_vpc.id

  dynamic "ingress" {
    for_each = local.dynatrace_activegate_alb_security_group_map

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
      Name           = "${local.common_name_prefix}-dt-ag-alb-sg"
      OWResourceName = "${local.common_name_prefix}-dt-ag-alb-sg"
    }
  )
}
