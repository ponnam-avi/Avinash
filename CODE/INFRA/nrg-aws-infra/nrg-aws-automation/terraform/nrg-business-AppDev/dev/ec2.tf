data "hcp_packer_artifact" "NRG-Ubuntu-22-beta" {
  bucket_name   = "NRG-Ubuntu-22-beta"
  channel_name  = "latest"
  platform      = "aws"
  region        = "us-east-1"
}

/*resource "aws_instance" "nrg-demand-response-ems" {
  ami                     = "ami-025dc437757836459"
  instance_type           = "m5.xlarge"
  subnet_id               = "subnet-03f5c6ef3f16f719e"
  availability_zone       = "us-east-1a"
  # iam_instance_profile    = "UbuntuInstanceRole"  
  vpc_security_group_ids  = ["sg-05ecfbbb59f9bad74"]

  tags = {
    "Name"                = "EMS-Terraform-Clone",
    "nrg:Component"       = "instance"
    "appDev:Application"  = "EMS"
  }
}
*/

