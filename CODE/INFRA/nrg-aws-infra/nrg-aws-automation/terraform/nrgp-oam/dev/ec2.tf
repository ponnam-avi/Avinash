resource "aws_key_pair" "nrg_nrgp_oam_dev_ec2_ado_agent_key" {
  key_name   = "${local.common_name_prefix}-key-ado-agent"
  public_key = file("ssh-keys/ado_agent.pub")

  tags = merge(
    local.common_tags,
    {
      Name = "${local.common_name_prefix}-key-ado-agent"
      OWResourceName = "${local.resource_name_prefix}-key-ado-agent"
    }
  )
}

resource "aws_route53_record" "nrg_nrgp_oam_dev_ec2_ado_agent_dns" {
  zone_id = data.terraform_remote_state.nrg_shared_network_infrastructure_workspace_dev.outputs.homeprotection_dev_private_zone_id
  name    = local.ado_agent_instance.domain_name
  type    = "A"
  ttl     = 300

  records = [aws_instance.nrg_nrgp_oam_dev_ec2_ado_agent.private_ip]
}

resource "aws_instance" "nrg_nrgp_oam_dev_ec2_ado_agent" {
  ami                    = local.ado_agent_instance.ami
  instance_type          = local.ado_agent_instance.type
  vpc_security_group_ids = [aws_security_group.nrg_nrgp_oam_dev_ec2_ado_agent_sg.id]
  subnet_id              = data.terraform_remote_state.infrastructure_homeprotection_dev.outputs.nrgp_hpwl_lambda_subnets[local.ado_agent_instance.az]
  availability_zone      = local.ado_agent_instance.az
  key_name               = aws_key_pair.nrg_nrgp_oam_dev_ec2_ado_agent_key.key_name

  root_block_device {
    volume_size = local.ado_agent_instance.storage
    volume_type = "gp2"
  }

  tags = merge(
    local.common_tags,
    {
      Name = "${local.common_name_prefix}-ec2-ado-agent"
      OWResourceName = "${local.resource_name_prefix}-ec2-ado-agent"
    }
  )
}
