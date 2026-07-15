####################
# Create Solar App Security Group 
####################
resource "aws_security_group" "solar_sql_nrg_sg" {
  name   = "${local.brand}-sql-${local.environment}"
  vpc_id = local.solar_vpc

  dynamic "ingress" {
    for_each = local.solar_sql_app_security_group_map

    content {
      description = ingress.key
      from_port   = ingress.value.port
      to_port     = ingress.value.port
      protocol    = ingress.value.protocol
      cidr_blocks = local.nrg_network_cidr
    }
  }

  ingress {
    description = "Allow RDP to instances from NRG Network"
    from_port   = 3389
    to_port     = 3389
    protocol    = "tcp"
    cidr_blocks = concat(local.waf_nrg_ip_list , local.nrg_network_cidr ) 
  }

  ingress {
    description = "Allow node instances within SG to talk to each other"
    from_port   = 0
    to_port     = 0
    protocol    = "-1"
    self        = true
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

####################
# Create Solar App Security Group 
####################
resource "aws_security_group" "greenco_report_nrg_sg" {
  name   = "${local.brand}-greenco-report-${local.environment}"
  vpc_id = local.greenco_vpc

  dynamic "ingress" {
    for_each = local.solar_sql_app_security_group_map

    content {
      description = ingress.key
      from_port   = ingress.value.port
      to_port     = ingress.value.port
      protocol    = ingress.value.protocol
      cidr_blocks = local.nrg_network_cidr
    }
  }

  ingress {
    description = "Allow RDP to instances from NRG Network"
    from_port   = 3389
    to_port     = 3389
    protocol    = "tcp"
    cidr_blocks = concat(local.waf_nrg_ip_list , local.nrg_network_cidr ) 
  }


  ingress {
    description = "Allow node instances within SG to talk to each other"
    from_port   = 0
    to_port     = 0
    protocol    = "-1"
    self        = true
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
