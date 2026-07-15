data "aws_security_group" "nrg_vpp_ec2_dev_sg"{
  name = aws_security_group.vpp_reg_dev_web_ec2_sg.name
}

resource "aws_instance" "nrg_reg_vpp_registration_dev_web" {
  ami                     = local.vpp-reg-dev-webserver.instance_ami
  instance_type           = local.vpp-reg-dev-webserver.instance_type
  subnet_id               = local.vpp-reg-dev-webserver.app_subnet_1a
  vpc_security_group_ids  = [data.aws_security_group.nrg_vpp_ec2_dev_sg.id]
  key_name                = local.vpp-reg-dev-webserver.key_name

  tags = {
    "nrg:Component" = "instance"
  }
}