# Packer DEMO

## Linux

/* module "ec2-latest-ami-linux" {
  source  = "app.terraform.io/nrg-digital/ec2-latest-ami/aws"
  version = "0.0.1"

  image_os_type    = "Ubuntu"
  image_os_version = "22"
  image_channel    = "latest"
  image_prefix     = "beta"
}

module "ec2_instance-linux" {
  source = "terraform-aws-modules/ec2-instance/aws"

  name = "demo-instance-linux"

  instance_type          = "t4g.small"
  monitoring             = true
  ami                    = module.ec2-latest-ami-linux.ami_id
  vpc_security_group_ids = [data.terraform_remote_state.infrastructure_reliant_sandbox.outputs.vpc_default_security_group_id]
  subnet_id              = values(data.terraform_remote_state.infrastructure_reliant_sandbox.outputs.core_app_subnets)[0]
  key_name               = "reliant-sandbox-app"
  metadata_options       = {
    http_tokens          = "required"
  }
  tags = local.common_tags
}
 */
## Windows

/* module "ec2-latest-ami-windows" {
  source  = "app.terraform.io/nrg-digital/ec2-latest-ami/aws"
  version = "0.0.1"

  image_os_type    = "Windows-Server"
  image_os_version = "2019"
  image_channel    = "latest"
  image_prefix     = "beta"
}

module "ec2_instance-windows" {
  source = "terraform-aws-modules/ec2-instance/aws"

  name = "demo-instance-windows"

  instance_type          = "t3.medium"
  monitoring             = true
  ami                    = module.ec2-latest-ami-windows.ami_id
  vpc_security_group_ids = [data.terraform_remote_state.infrastructure_reliant_sandbox.outputs.vpc_default_security_group_id]
  subnet_id              = values(data.terraform_remote_state.infrastructure_reliant_sandbox.outputs.core_app_subnets)[0]
  key_name               = "reliant-sandbox-app"

  tags = local.common_tags
}
 */