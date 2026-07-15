####################
# Get reference to AMI
####################
data "aws_ami" "dynatrace_activegate_ami_data" {
  owners = local.resolved_app_tier_ami_owners

  filter {
    name   = "image-id"
    values = [local.dynatrace_activegate_host_configs.autoscale_config.ami]
  }
}

####################
# ActiveGate1
####################

####################
# Create Dynatrace ActiveGate cloud-init script to be passed as user-data
#
# Note: The executable scripts are executed in alphabetical order so when writing scripts in cloud-init, preface filename
#       with number to force sort order for execution
####################
data "template_cloudinit_config" "dynatrace_activegate1_init" {
  gzip          = true
  base64_encode = true

  # Write cloud config & config files to instance
  part {
    content_type = "text/cloud-config"
    content = <<EOF
#cloud-config
runcmd:
  - update-ca-trust extract
  - sudo /opt/aws/amazon-cloudwatch-agent/bin/amazon-cloudwatch-agent-ctl -a fetch-config -m ec2 -s -c file:config.json
hostname: ${local.dynatrace_activegate_host_configs.hostname_ag1_az1}
preserve_hostname: false
prefer_fqdn_over_hostname: true
fqdn: ${local.dynatrace_activegate_host_configs.hostname_ag1_az1}.${local.zone_prefix}.${local.root_domain}
EOF    
}
# Run script to create Route 53 records
part {
  filename     = "1.create_route53_record.sh"
  content_type = "text/x-shellscript"
  content = templatefile("../../nrg-digital-commons/scripts/create_route53_record.sh.tftpl",
    {
      hosted_zone_domain = "${local.zone_prefix}.${local.root_domain}."
      logs_directory     = local.logs_directory
  })
}
# Run script to install Dynatrace ActiveGate
part {
  filename     = "2.install_dynatrace_active_gate.sh"
  content_type = "text/x-shellscript"
  content = templatefile("../../nrg-digital-commons/scripts/install_dynatrace_active_gate.sh.tftpl",
    {
      network_zone       = local.dynatrace_activegate_config.network_zone
      installation_script= local.dynatrace_activegate_config.installation_script
      installation_url   = local.dynatrace_activegate_config.installation_url
      api_token          = local.dynatrace_activegate_config.api_token
      dt_ca_cert_url     = local.dynatrace_activegate_config.dt_ca_cert_url
      download_dir       = local.download_directory
      logs_directory     = local.logs_directory
  })
}
}

####################
# Create Launch Template for NRG AWS Dynatrace ActiveGate servers1 in AZ1
####################
resource "aws_launch_template" "dynatrace_activegate1_asg_template" {
  name          = "${local.common_name_prefix}-dynatrace-activegate1-template"
  image_id      = local.dynatrace_activegate_host_configs.autoscale_config.ami
  instance_type = local.dynatrace_activegate_host_configs.autoscale_config.instance_type
  key_name      = local.dynatrace_activegate_host_configs.autoscale_config.keypair_name

  block_device_mappings {
    device_name = data.aws_ami.dynatrace_activegate_ami_data.root_device_name

    # Currently unable to look up the default volume size from the aws_ami data source, due to being in a nested set.
    # Refs:
    #  - https://github.com/terraform-providers/terraform-provider-aws/pull/2114
    #  - https://github.com/hashicorp/terraform/issues/19574
    ebs {
      volume_size = local.dynatrace_activegate_host_configs.autoscale_config.root_volume_size
      encrypted   = local.dynatrace_activegate_host_configs.autoscale_config.encrypt_ebs
      kms_key_id  = null
    }
  }

  iam_instance_profile {
    arn = aws_iam_instance_profile.dynatrace_activegate_instance_profile.arn
  }

  monitoring {
    enabled = local.dynatrace_activegate_host_configs.autoscale_config.detailed_monitoring
  }

  network_interfaces {
    security_groups = [aws_security_group.dynatrace_activegate_alb_sg.id]
    subnet_id       = element(values(data.terraform_remote_state.pci_prelive_infrastructure_workspace.outputs.apm_subnets), 0)
  }

  # Set the User-Data & Cloud-Init
  user_data = data.template_cloudinit_config.dynatrace_activegate1_init.rendered

  tag_specifications {
    resource_type = "instance"
    tags = merge(local.common_tags, {
      Name = "${local.common_name_prefix}-dynatrace-activegate1-instance"
      OWResourceName = "${local.common_name_prefix}-dynatrace-activegate1-instance"
    })
  }

  tag_specifications {
    resource_type = "volume"
    tags = merge(local.common_tags, {
      Name = "${local.common_name_prefix}-dynatrace-activegate1-volume"
      OWResourceName = "${local.common_name_prefix}-dynatrace-activegate1-volume"
    })
  }
}

####################
# Create Auto Scaling Group for NRG AWS Dynatrace ActiveGate servers1 in AZ1
####################
resource "aws_autoscaling_group" "dynatrace_activegate1_asg" {
  name                = "${local.common_name_prefix}-dynatrace-activegate1-asg"
  vpc_zone_identifier = [element(values(data.terraform_remote_state.pci_prelive_infrastructure_workspace.outputs.apm_subnets), 0)]
  desired_capacity    = local.dynatrace_activegate_host_configs.autoscale_config.desired_capacity
  max_size            = local.dynatrace_activegate_host_configs.autoscale_config.max_size
  min_size            = local.dynatrace_activegate_host_configs.autoscale_config.min_size
  health_check_type   = local.dynatrace_activegate_host_configs.autoscale_config.asg_health_check_type

  launch_template {
    id      = aws_launch_template.dynatrace_activegate1_asg_template.id
    version = "$Latest"
  }
}


####################
# ActiveGate2
####################

####################
# Create Dynatrace ActiveGate cloud-init script to be passed as user-data
#
# Note: The executable scripts are executed in alphabetical order so when writing scripts in cloud-init, preface filename
#       with number to force sort order for execution
####################
data "template_cloudinit_config" "dynatrace_activegate2_init" {
  gzip          = true
  base64_encode = true

  # Write cloud config & config files to instance
  part {
    content_type = "text/cloud-config"
    content = <<EOF
#cloud-config
runcmd:
  - update-ca-trust extract
  - sudo /opt/aws/amazon-cloudwatch-agent/bin/amazon-cloudwatch-agent-ctl -a fetch-config -m ec2 -s -c file:config.json
hostname: ${local.dynatrace_activegate_host_configs.hostname_ag2_az2}
preserve_hostname: false
prefer_fqdn_over_hostname: true
fqdn: ${local.dynatrace_activegate_host_configs.hostname_ag2_az2}.${local.zone_prefix}.${local.root_domain}
EOF    
}
# Run script to create Route 53 records
part {
  filename     = "1.create_route53_record.sh"
  content_type = "text/x-shellscript"
  content = templatefile("../../nrg-digital-commons/scripts/create_route53_record.sh.tftpl",
    {
      hosted_zone_domain = "${local.zone_prefix}.${local.root_domain}."
      logs_directory     = local.logs_directory
  })
}
# Run script to install Dynatrace ActiveGate
part {
  filename     = "2.install_dynatrace_active_gate.sh"
  content_type = "text/x-shellscript"
  content = templatefile("../../nrg-digital-commons/scripts/install_dynatrace_active_gate.sh.tftpl",
    {
      network_zone       = local.dynatrace_activegate_config.network_zone
      installation_script= local.dynatrace_activegate_config.installation_script
      installation_url   = local.dynatrace_activegate_config.installation_url
      api_token          = local.dynatrace_activegate_config.api_token
      dt_ca_cert_url     = local.dynatrace_activegate_config.dt_ca_cert_url
      download_dir       = local.download_directory
      logs_directory     = local.logs_directory
  })
}
}

####################
# Create Launch Template for NRG AWS Dynatrace ActiveGate servers2 in AZ2
####################
resource "aws_launch_template" "dynatrace_activegate2_asg_template" {
  name          = "${local.common_name_prefix}-dynatrace-activegate2-template"
  image_id      = local.dynatrace_activegate_host_configs.autoscale_config.ami
  instance_type = local.dynatrace_activegate_host_configs.autoscale_config.instance_type
  key_name      = local.dynatrace_activegate_host_configs.autoscale_config.keypair_name

  block_device_mappings {
    device_name = data.aws_ami.dynatrace_activegate_ami_data.root_device_name

    # Currently unable to look up the default volume size from the aws_ami data source, due to being in a nested set.
    # Refs:
    #  - https://github.com/terraform-providers/terraform-provider-aws/pull/2114
    #  - https://github.com/hashicorp/terraform/issues/19574
    ebs {
      volume_size = local.dynatrace_activegate_host_configs.autoscale_config.root_volume_size
      encrypted   = local.dynatrace_activegate_host_configs.autoscale_config.encrypt_ebs
      kms_key_id  = null
    }
  }

  iam_instance_profile {
    arn = aws_iam_instance_profile.dynatrace_activegate_instance_profile.arn
  }

  monitoring {
    enabled = local.dynatrace_activegate_host_configs.autoscale_config.detailed_monitoring
  }

  network_interfaces {
    security_groups = [aws_security_group.dynatrace_activegate_alb_sg.id]
    subnet_id       = element(values(data.terraform_remote_state.pci_prelive_infrastructure_workspace.outputs.apm_subnets), 1)
  }

  # Set the User-Data & Cloud-Init
  user_data = data.template_cloudinit_config.dynatrace_activegate2_init.rendered

  tag_specifications {
    resource_type = "instance"
    tags = merge(local.common_tags, {
      Name = "${local.common_name_prefix}-dynatrace-activegate2-instance"
      OWResourceName = "${local.common_name_prefix}-dynatrace-activegate2-instance"
    })
  }

  tag_specifications {
    resource_type = "volume"
    tags = merge(local.common_tags, {
      Name = "${local.common_name_prefix}-dynatrace-activegate2-volume"
      OWResourceName = "${local.common_name_prefix}-dynatrace-activegate2-volume"
    })
  }
}

####################
# Create Auto Scaling Group for NRG AWS Dynatrace ActiveGate servers2 in AZ2
####################
resource "aws_autoscaling_group" "dynatrace_activegate2_asg" {
  name                = "${local.common_name_prefix}-dynatrace-activegate2-asg"
  vpc_zone_identifier = [element(values(data.terraform_remote_state.pci_prelive_infrastructure_workspace.outputs.apm_subnets), 1)]
  desired_capacity    = local.dynatrace_activegate_host_configs.autoscale_config.desired_capacity
  max_size            = local.dynatrace_activegate_host_configs.autoscale_config.max_size
  min_size            = local.dynatrace_activegate_host_configs.autoscale_config.min_size
  health_check_type   = local.dynatrace_activegate_host_configs.autoscale_config.asg_health_check_type

  launch_template {
    id      = aws_launch_template.dynatrace_activegate2_asg_template.id
    version = "$Latest"
  }
}