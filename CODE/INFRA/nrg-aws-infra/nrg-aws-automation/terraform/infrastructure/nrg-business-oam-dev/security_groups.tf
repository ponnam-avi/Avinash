####################
# Create App Security Group 
####################
resource "aws_security_group" "broker_api_sg" {
  name   = "${local.brand}-${local.project}-broker-api-sg-${local.environment}"
  vpc_id = aws_vpc.nrg_business_oam_dev_vpc.id
  ingress {
    from_port = 443
    to_port   = 443
    protocol  = "tcp"
    cidr_blocks = [
      local.nrg_network_cidr
    ]
  }
  ingress {
    from_port = 22
    to_port   = 22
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
  tags = merge(local.common_tags, {
    Name = "${local.common_name_prefix}-broker-api-sg"
  })
}