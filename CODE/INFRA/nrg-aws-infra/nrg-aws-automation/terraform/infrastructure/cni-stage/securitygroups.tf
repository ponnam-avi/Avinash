#RITM0247374
#REQ0200524

resource "aws_security_group" "allow_sql" {
  name        = "allow_sql"
  description = "Allow sql traffic out RITM0247374"
  vpc_id      = aws_vpc.cni_stage_vpc.id

  #ingress {
  #  description      = "Allow sql"
  #  from_port        = 1433
  #  to_port          = 1433
  #  protocol         = "tcp"
  #  cidr_blocks      = [aws_vpc.main.cidr_block]
  #  ipv6_cidr_blocks = [aws_vpc.main.ipv6_cidr_block]
  #}

  egress {
    from_port        = 1433
    to_port          = 1433
    protocol         = "tcp"
    cidr_blocks      = [
        "10.140.129.46/32",
        "10.141.230.16/32",
        "10.140.129.42/32",
        "10.140.129.54/32",
        "10.156.36.217/32",
        "10.140.129.46/32",
        "10.141.230.16/32",
        "10.140.129.42/32",
        "10.140.129.54/32",
        "10.156.36.217/32"
    ]
    #ipv6_cidr_blocks = ["::/0"]
  }

}



