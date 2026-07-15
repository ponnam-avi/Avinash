# Security group for ICMP and port 443
# Allow connections to instance with SSM
resource "aws_security_group" "allow_ssm_icmp" {
  name        = "${local.ccoe_naming_standards.site}-sg-${local.ccoe_naming_standards.env}-ssm-icmp-001"
  description = "Allow SSM inbound traffic"
  vpc_id      = aws_vpc.cloudops_testing_spoke_vpc.id

  ingress {
    description = "Allow SSM"
    from_port   = 443
    to_port     = 443
    protocol    = "tcp"
    cidr_blocks = [aws_vpc.cloudops_testing_spoke_vpc.cidr_block]
  }

  ingress {
    description = "Allow ICMP"
    from_port   = "-1"
    to_port     = "-1"
    protocol    = "icmp"
    cidr_blocks = ["0.0.0.0/0"]
  }

  egress {
    from_port   = 0
    to_port     = 0
    protocol    = "-1"
    cidr_blocks = ["0.0.0.0/0"]
  }

  tags = {
    Name = "${local.ccoe_naming_standards.site}-sg-${local.ccoe_naming_standards.env}-ssm-icmp-001"
  }
}

# Get non Tranit subnet 

data "aws_subnets" "non_transit_subnet" {
  filter {
    name   = "vpc-id"
    values = [aws_vpc.cloudops_testing_spoke_vpc.id]
  }  

  filter {
    name   = "tag:Name"
    values = ["*-az1a-*"]
  }  
}

resource "aws_instance" "test_instance" {
  ami                  = local.linux_ami
  instance_type        = "t2.micro"
  #iam_instance_profile = data.aws_iam_instance_profile.ssm_profile
  iam_instance_profile = "EC2CoreSSMRole"
  subnet_id            = data.aws_subnets.non_transit_subnet.ids[0]
  vpc_security_group_ids = [aws_security_group.allow_ssm_icmp.id]

  tags = {
    Name = "${local.ccoe_naming_standards.site}-${local.ccoe_naming_standards.env}-test-001"
  }
}