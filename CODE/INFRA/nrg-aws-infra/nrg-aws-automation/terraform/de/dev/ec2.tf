####################
# Create RDS migration instance
####################
resource "aws_instance" "rds_migration_instance" {
  ami                    = "ami-04aa00acb1165b32a" 
  availability_zone      = "us-east-1a"
  instance_type          = "c5.4xlarge"
  key_name               = "devrdsmigration"
  subnet_id              = data.terraform_remote_state.infrastructure_de.outputs.app_subnets["us-east-1a"]
  vpc_security_group_ids = [aws_security_group.rds_ec2_sg.id]
  tags =  merge(local.common_tags, {
        Name = "${local.common_name_prefix}-rds-migration-instance"
        OWResourceName = "${local.ccoe_naming_standards.cloud_provider}-${local.common_name_prefix}-rds-migration-instance"
  }) 
}
####################
# Create RDS Security Group for EC2
####################
resource "aws_security_group" "rds_ec2_sg" {
  name   = "${local.brand}-rds-${local.environment}-sg"
  vpc_id = data.terraform_remote_state.infrastructure_de.outputs.vpc_id
  dynamic "ingress" {
    for_each = {
      mysql = {
        port        = 3306
        protocol    = "tcp"
        description = "Allow Mysql"
      },
      ssh = {
        port        = 22
        protocol    = "tcp"
        description = "Allow SSH traffic"
      }
    }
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
    Name           = "${local.common_name_prefix}-rds-migration-sg"
    OWResourceName = "${local.ccoe_naming_standards.cloud_provider}-${local.common_name_prefix}-rds-migration-sg"
  })
}

#############################################
#adding ebs volume
#############################################

resource "aws_volume_attachment" "ebs_att" {
  device_name = "/dev/sdb"
  volume_id   = aws_ebs_volume.rds_migration.id
  instance_id = aws_instance.rds_migration_instance.id
}

resource "aws_ebs_volume" "rds_migration" {
  availability_zone = "us-east-1a"
  size              = 500
}
