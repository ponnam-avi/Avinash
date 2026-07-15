# To generate public key from the pem file
# openssl rsa -in administrator.pem -pubout where administrator.pem is a sample pem file.
resource "aws_key_pair" "terraform-test-keypair" {
  key_name   = "terraform-test-keypair"
  public_key = "${file("terraform-test-keypair.pub")}"
}

# Get non Tranit subnet 

data "aws_subnets" "non_transit_subnet" {
  filter {
    name   = "vpc-id"
    values = [aws_vpc.current_account_vpc.id]
  }  

  filter {
    name   = "tag:Name"
    values = ["*-subnet-*"]
  }  
}

resource "aws_instance" "test_webserver" {
  ami           = local.linux_ami
  instance_type = "t2.micro"
	key_name = "${aws_key_pair.terraform-test-keypair.key_name}"
	user_data = "${file("install_apache.sh")}"
  subnet_id = data.aws_subnets.non_transit_subnet.ids[0]

  tags = {
    Name = "${local.ccoe_naming_standards.site}-${local.ccoe_naming_standards.env}-test-001"
  }
}