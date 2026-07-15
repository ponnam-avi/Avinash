####################
# Create security group for databases
####################
resource "aws_security_group" "nrg_archive_db_sg" {
  name = "${local.brand}-${local.project}-db-${local.environment}"

  description = "Security Group for RDS and database instances"
  vpc_id      = aws_vpc.nrg_archive_vpc.id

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

  dynamic "ingress" {
    for_each = local.sg_fs_rules_map

    content {
      from_port   = ingress.value.port
      to_port     = ingress.value.port
      protocol    = ingress.value.protocol
      description = ingress.value.description

      cidr_blocks = [
        local.fs_cidr_1, local.fs_cidr_2, local.fs_cidr_3, local.fs_cidr_4
      ]

    }
  }

  dynamic "ingress" {
    for_each = local.sg_coh_rules_map

    content {
      from_port   = ingress.value.port
      to_port     = ingress.value.port
      protocol    = ingress.value.protocol
      description = ingress.value.description

      cidr_blocks = [
        local.coh_cidr_1, local.coh_cidr_2, local.coh_cidr_3, local.coh_cidr_4,
        local.coh_cidr_5, local.coh_cidr_6, local.coh_cidr_7
      ]

    }
  }

  dynamic "ingress" {
    for_each = local.sg_oem_rules_map

    content {
      from_port   = ingress.value.port
      to_port     = ingress.value.port
      protocol    = ingress.value.protocol
      description = ingress.value.description

      cidr_blocks = [
        local.coh_cidr_1, local.coh_cidr_2, local.coh_cidr_5, local.coh_cidr_6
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
      Name = "${local.brand}-${local.project}-db-${local.environment}"
    },
    {
      OWResourceName = "${local.brand}-${local.project}-db-${local.environment}"
    }
  )
}