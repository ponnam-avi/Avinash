resource "aws_security_group" "allow_egress_app" {
  name        = "allow_egress_app"
  description = "Allow egress app ports"
  vpc_id      = aws_vpc.current_account_vpc.id

 

  egress {
    from_port        = 1433
    to_port          = 1433
    protocol         = "tcp"
    cidr_blocks      = [
        "10.156.112.240/32"
    ]
   
  }

    egress {
    from_port        = 1531
    to_port          = 1531
    protocol         = "tcp"
    cidr_blocks      = [
        "10.140.115.148/32"
    ]
   
  }

}