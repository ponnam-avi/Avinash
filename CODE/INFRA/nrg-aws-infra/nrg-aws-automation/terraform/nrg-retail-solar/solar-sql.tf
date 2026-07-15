####################
# Get reference to AMI
####################
data "aws_ami" "solar_sql_node_ami_data" {
  owners = local.resolved_app_tier_ami_owners

  filter {
    name   = "image-id"
    values = [local.solar_sql_server_autoscale_config.ami]
  }
}

####################
# Get reference to Existing security groups
####################

data "aws_security_group" "solar_awsaccess_sg" {
  id = local.solar_awsaccess_sg_id
}

data "aws_security_group" "solar_NHSGardenOaks_sg" {
  id = local.solar_NHSGardenOaks_sg_id
}

data "aws_security_group" "solar_websvc_to_sql_sg" {
  id = local.solar_websvc_to_sql_sg_id
}

####################
# Create User-Data Template File for Solar sql server
####################
# data "template_file" "solar_sql_node_userdata" {
#   template = file("${path.module}/scripts/user-data-script.ps1")
#   vars = {
#     AD_DOMAIN                     = data.terraform_remote_state.nrg_shared_wintel_workspace.outputs.nrg_active_directory.domain_name
#     AD_DOMAIN_SHORTNAME           = data.terraform_remote_state.nrg_shared_wintel_workspace.outputs.nrg_active_directory.domain_shortname
#     OU_PATH                       = data.terraform_remote_state.nrg_shared_wintel_workspace.outputs.nrg_active_directory.organizational_unit_distinguished_name
#     AWS_SECRET_AD_SERVICE_ACCOUNT = data.terraform_remote_state.nrg_shared_wintel_workspace.outputs.nrg_aws_ad_service_account_secret_arn
#     HOSTNAME                      = local.solar_sql_server_autoscale_config.hostname
#     WSUS_AD_GROUP                 = data.terraform_remote_state.nrg_shared_wintel_workspace.outputs.nrg_active_directory.wsus_ad_group
#     LAPS_AD_GROUP                 = data.terraform_remote_state.nrg_shared_wintel_workspace.outputs.nrg_active_directory.laps_ad_group
#   }
# }

####################
# Create Instance Profile
####################
resource "aws_iam_instance_profile" "solar_sql_server" {
  name = "${local.common_name_prefix}-sql-instance-profile"
  role = module.solar_ec2_iam_role_dev.role_name
}

###################
# Reference to an existing Elastic IP
###################
data "aws_eip" "solar_sql_eip" {
  id = "eipalloc-3c4a505b"
}

####################
# Create NIC to assign to solar sql server in us-west2 AZ1
####################
resource "aws_network_interface" "solar_sql_server_eni" {
  # Return subnet ID for us-west-2a from list
  subnet_id       = local.solar_sql_subnet_2a
  private_ips     = [local.solar_sql_server_autoscale_config.ip_az1]
  security_groups = [ 
    data.aws_security_group.solar_awsaccess_sg.id, 
    data.aws_security_group.solar_NHSGardenOaks_sg.id, 
    data.aws_security_group.solar_websvc_to_sql_sg.id,
    aws_security_group.solar_sql_nrg_sg.id 
  ]

  tags = merge(
    local.common_tags,
    {
      Name           = "${local.common_name_prefix}-solar-sql-server-eni-az1"
      OWResourceName = "${local.ccoe_naming_standards.cloud_provider}-${local.common_name_prefix}-solar-sql-server-eni-az1"
    }
  )
}

####################
# Create Launch Template for Solar Retail Project server
####################
resource "aws_launch_template" "solar_sql_server_asg_template" {
  name_prefix   = "${local.common_name_prefix}-solar-sql-server-template"
  image_id      = local.solar_sql_server_autoscale_config.ami
  instance_type = local.solar_sql_server_autoscale_config.instance_type
  key_name      = local.solar_sql_server_autoscale_config.keypair_name

  dynamic "block_device_mappings" {
    for_each = local.solar_sql_additional_volumes
    content {
      device_name = block_device_mappings.value.device_name
      ebs {
        delete_on_termination = block_device_mappings.value.delete_on_termination
        encrypted = block_device_mappings.value.encrypted
        volume_size = block_device_mappings.value.volume_size
        volume_type = block_device_mappings.value.volume_type
      }
    }
  }

  metadata_options {
    http_tokens = "required"
    http_endpoint = "enabled"
  }

  iam_instance_profile {
    arn = aws_iam_instance_profile.solar_sql_server.arn
  }

  monitoring {
    enabled = local.solar_sql_server_autoscale_config.detailed_monitoring
  }

  network_interfaces {
    device_index         = 0
    associate_public_ip_address = true
    network_interface_id = aws_network_interface.solar_sql_server_eni.id
  }

  # user_data = base64encode(data.template_file.solar_sql_node_userdata.rendered)

  tag_specifications {
    resource_type = "instance"
    tags = merge(
      local.common_tags,
      {
        Name           = "${local.common_name_prefix}-solar-sql-server-instance"
        OWResourceName = "${local.ccoe_naming_standards.cloud_provider}-${local.common_name_prefix}-solar-sql-server-instance"
      }
    )
  }

  tag_specifications {
    resource_type = "volume"
    tags = merge(
      local.common_tags,
      {
        Name           = "${local.common_name_prefix}-solar-sql-server-volume"
        OWResourceName = "${local.ccoe_naming_standards.cloud_provider}-${local.common_name_prefix}-solar-sql-server-volume"
      }
    )
  }
}

####################
# Create Auto Scaling Group for Solar Retail Project Reporting servers
####################
resource "aws_autoscaling_group" "nrg_solar_sql_report_asg" {
  name_prefix        = "${local.common_name_prefix}-solar-sql-report-asg"
  availability_zones = local.solar_sql_server_autoscale_config.availability_zone
  desired_capacity   = local.solar_sql_server_autoscale_config.instance_count
  max_size           = local.solar_sql_server_autoscale_config.max_size
  min_size           = local.solar_sql_server_autoscale_config.instance_count
  health_check_type  = local.solar_sql_server_autoscale_config.asg_health_check_type

  launch_template {
    id      = aws_launch_template.solar_sql_server_asg_template.id
    version = "$Latest"
  #   user_data = << EOF
  #     #!/bin/bash
  #     aws ec2 associate-address --instance-id $(curl http://169.254.169.254/latest/meta-data/instance-id) --allocation-id ${aws_eip.solar_sql_eip.allocation_id} --allow-reassociation
  #   EOF
  # 
}
}