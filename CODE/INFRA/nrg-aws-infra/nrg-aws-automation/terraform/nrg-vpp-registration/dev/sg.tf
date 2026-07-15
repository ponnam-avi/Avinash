#######################################
# Creation of security group to attach to the EC2 instance_type
#######################################
resource "aws_security_group" "vpp_reg_dev_web_ec2_sg" {
  name   = "${local.brand}-${local.project}-ec2-${local.environment}-sg"
  vpc_id = data.terraform_remote_state.nrg_dev_infrastructure_workspace.outputs.vpc_id
}

resource "aws_vpc_security_group_ingress_rule" "ecs2_web_https" {
  security_group_id = aws_security_group.vpp_reg_dev_web_ec2_sg.id
  description       = "HTTPS"
  ip_protocol       = "tcp"
  from_port         = 443
  to_port           = 443
  cidr_ipv4         = local.nrg_network_cidr
}

resource "aws_vpc_security_group_ingress_rule" "ecs2_web_http" {
  security_group_id = aws_security_group.vpp_reg_dev_web_ec2_sg.id
  description       = "HTTP"
  ip_protocol       = "tcp"
  from_port         = 80
  to_port           = 80
  cidr_ipv4         = local.nrg_network_cidr
}

resource "aws_vpc_security_group_ingress_rule" "ecs2_web_ssh" {
  security_group_id = aws_security_group.vpp_reg_dev_web_ec2_sg.id
  description       = "SSH"
  ip_protocol       = "tcp"
  from_port         = 22
  to_port           = 22
  cidr_ipv4         = local.nrg_network_cidr
}

resource "aws_vpc_security_group_egress_rule" "ecs2_web_egress" {
  security_group_id = aws_security_group.vpp_reg_dev_web_ec2_sg.id
  ip_protocol       = "-1"
  from_port         = 0
  to_port           = 0
  cidr_ipv4         = "0.0.0.0/0"
}

####################
# Security group for MySQL RDS instances
####################
resource "aws_security_group" "nrg_vpp_reg_dev_rds_db_sg" {
  name   = "${local.brand}-${local.project}-rds-instance-${local.environment}-sg"
  vpc_id = data.terraform_remote_state.nrg_dev_infrastructure_workspace.outputs.vpc_id
  ingress {
    protocol    = "tcp"
    from_port   = 3306
    to_port     = 3306
    cidr_blocks  = [local.nrg_network_cidr]
  }

  egress {
    protocol    = "-1"
    from_port   = 0
    to_port     = 0
    cidr_blocks = ["0.0.0.0/0"]
  }
}