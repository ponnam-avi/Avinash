####################
# Create NIC to assign to AWS Datasync Agent1 in AZ1
####################
resource "aws_network_interface" "aws_datasync_agent1" {
  # Return subnet ID for us-east-1a from list
  subnet_id       = element(values(data.terraform_remote_state.infrastructure_workspace.outputs.pci_app_subnets), 0)
  private_ips     = [local.aws_datasync_ami_data_host_configs.autoscale_config.datasync_agent1_ip_az1]
  security_groups = [aws_security_group.aws_datasync_agent_sg.id]
}

####################
# Create NIC to assign to AWS Datasync Agent1 in AZ1
####################
resource "aws_network_interface" "aws_datasync_agent2" {
  # Return subnet ID for us-east-1a from list
  subnet_id       = element(values(data.terraform_remote_state.infrastructure_workspace.outputs.pci_app_subnets), 0)
  private_ips     = [local.aws_datasync_ami_data_host_configs.autoscale_config.datasync_agent2_ip_az1]
  security_groups = [aws_security_group.aws_datasync_agent_sg.id]
}

####################
# Create Launch Template for AWS Datasync Agent instance in AZ1
####################
resource "aws_launch_template" "nrg_pci_prod_aws_datasync_agent1_asg_template" {
  name          = "${local.common_name_prefix}-aws-datasync-agent1-template"
  image_id      = local.aws_datasync_ami_data_host_configs.autoscale_config.ami
  instance_type = local.aws_datasync_ami_data_host_configs.autoscale_config.instance_type
  key_name      = local.aws_datasync_ami_data_host_configs.autoscale_config.keypair_name  

  iam_instance_profile {
    arn = aws_iam_instance_profile.aws_datasync_agent_instance_profile.arn
  }

  monitoring {
    enabled = local.aws_datasync_ami_data_host_configs.autoscale_config.detailed_monitoring
  }

  network_interfaces {
      device_index         = 0
      network_interface_id = aws_network_interface.aws_datasync_agent1.id
  }

  # The IAM Instance Profile must be created before we create AWS Launch Template
  depends_on = [
    aws_iam_instance_profile.aws_datasync_agent_instance_profile
  ]

  tag_specifications {
    resource_type = "instance"
    tags = merge(local.common_tags, {
      Name = "${local.common_name_prefix}-aws-datasync-agent1-instance"
      OWResourceName = "${local.common_name_prefix}-aws-datasync-agent1-instance"
    })
  }

}

####################
# Create Launch Template for AWS Datasync Agent2 instance in AZ1
####################
resource "aws_launch_template" "nrg_pci_prod_aws_datasync_agent2_asg_template" {
  name          = "${local.common_name_prefix}-aws-datasync-agent2-template"
  image_id      = local.aws_datasync_ami_data_host_configs.autoscale_config.ami
  instance_type = local.aws_datasync_ami_data_host_configs.autoscale_config.instance_type
  key_name      = local.aws_datasync_ami_data_host_configs.autoscale_config.keypair_name  

  iam_instance_profile {
    arn = aws_iam_instance_profile.aws_datasync_agent_instance_profile.arn
  }

  monitoring {
    enabled = local.aws_datasync_ami_data_host_configs.autoscale_config.detailed_monitoring
  }

  network_interfaces {
      device_index         = 0
      network_interface_id = aws_network_interface.aws_datasync_agent2.id
  }

  # The IAM Instance Profile must be created before we create AWS Launch Template
  depends_on = [
    aws_iam_instance_profile.aws_datasync_agent_instance_profile
  ]

  tag_specifications {
    resource_type = "instance"
    tags = merge(local.common_tags, {
      Name = "${local.common_name_prefix}-aws-datasync-agent2-instance"
      OWResourceName = "${local.common_name_prefix}-aws-datasync-agent2-instance"
    })
  }

}

####################
# Create Auto Scaling Group for NRG AWS Datasync Agent instance in AZ1
####################
resource "aws_autoscaling_group" "nrg_pci_prod_aws_datasync_agent1_asg" {
  name                = "${local.common_name_prefix}-aws-datasync-agent1-asg"
#  vpc_zone_identifier = [element(values(data.terraform_remote_state.infrastructure_workspace.outputs.app_subnets), 0)]
  availability_zones  = [element(keys(data.terraform_remote_state.infrastructure_workspace.outputs.pci_app_subnets), 0)]
  desired_capacity    = local.aws_datasync_ami_data_host_configs.autoscale_config.desired_capacity
  max_size            = local.aws_datasync_ami_data_host_configs.autoscale_config.max_size
  min_size            = local.aws_datasync_ami_data_host_configs.autoscale_config.min_size
  health_check_type   = local.aws_datasync_ami_data_host_configs.autoscale_config.asg_health_check_type
  
  launch_template {
    id      = aws_launch_template.nrg_pci_prod_aws_datasync_agent1_asg_template.id
    version = "$Latest"
  }
}

####################
# Create Auto Scaling Group for NRG AWS Datasync Agent2 instance in AZ1
####################
resource "aws_autoscaling_group" "nrg_pci_prod_aws_datasync_agent2_asg" {
  name                = "${local.common_name_prefix}-aws-datasync-agent2-asg"
#  vpc_zone_identifier = [element(values(data.terraform_remote_state.infrastructure_workspace.outputs.app_subnets), 0)]
  availability_zones  = [element(keys(data.terraform_remote_state.infrastructure_workspace.outputs.pci_app_subnets), 0)]
  desired_capacity    = local.aws_datasync_ami_data_host_configs.autoscale_config.desired_capacity
  max_size            = local.aws_datasync_ami_data_host_configs.autoscale_config.max_size
  min_size            = local.aws_datasync_ami_data_host_configs.autoscale_config.min_size
  health_check_type   = local.aws_datasync_ami_data_host_configs.autoscale_config.asg_health_check_type
  
  launch_template {
    id      = aws_launch_template.nrg_pci_prod_aws_datasync_agent2_asg_template.id
    version = "$Latest"
  }
}
