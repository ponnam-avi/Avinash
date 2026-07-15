resource "aws_security_group" "allow_egress_app" {
  name        = "allow_DNS"
  description = "Allow dns to and from endpoint"
  vpc_id      = aws_vpc.nrg_stage_vpc.id

  
  ingress {
    from_port   = 53
    to_port     = 53
    protocol    = "tcp"
    cidr_blocks = [
      "10.0.0.0/8",
      "172.16.0.0/12",
      "192.168.0.0/16"    
        ]
  }

  ingress {
    from_port   = 53
    to_port     = 53
    protocol    = "udp"
    cidr_blocks = [
      "10.0.0.0/8",
      "172.16.0.0/12",
      "192.168.0.0/16"    
        ]
  }

 

  egress {
    from_port        = 53
    to_port          = 53
    protocol         = "tcp"
    cidr_blocks      = [
        "10.0.0.0/8",
        "172.16.0.0/12",
        "192.168.0.0/16"    
        ]
   
  }

  egress {
    from_port        = 53
    to_port          = 53
    protocol         = "udp"
    cidr_blocks      = [
        "10.0.0.0/8",
        "172.16.0.0/12",
        "192.168.0.0/16"    
        ]
   
  }

}