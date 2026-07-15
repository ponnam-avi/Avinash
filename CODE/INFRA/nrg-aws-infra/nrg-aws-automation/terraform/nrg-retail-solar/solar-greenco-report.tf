####################
# Get reference to AMI
####################
data "aws_ami" "solar_greenco_node_ami_data" {
  owners = local.resolved_app_tier_ami_owners

  filter {
    name   = "image-id"
    values = [local.solar_greenco_report_autoscale_config.ami]
  }
}

####################
# Get reference to Existing security groups
####################

data "aws_security_group" "greenco_sales_force_ipv4_networks_sg" {
  id = local.greenco_sales_force_ipv4_networks_sg_id
}

data "aws_security_group" "greenco_nrg_access_sg" {
  id = local.greenco_nrg_access_sg_id
}


####################
# Create User-Data Template File for Solar greenco reporting server
####################
# data "template_file" "solar_greenco_node_userdata" {
#   template = file("${path.module}/scripts/user-data-script.ps1")
#   vars = {
#     AD_DOMAIN                     = data.terraform_remote_state.nrg_shared_wintel_workspace.outputs.nrg_active_directory.domain_name
#     AD_DOMAIN_SHORTNAME           = data.terraform_remote_state.nrg_shared_wintel_workspace.outputs.nrg_active_directory.domain_shortname
#     OU_PATH                       = data.terraform_remote_state.nrg_shared_wintel_workspace.outputs.nrg_active_directory.organizational_unit_distinguished_name
#     AWS_SECRET_AD_SERVICE_ACCOUNT = data.terraform_remote_state.nrg_shared_wintel_workspace.outputs.nrg_aws_ad_service_account_secret_arn
#     HOSTNAME                      = local.solar_greenco_report_autoscale_config.hostname
#     WSUS_AD_GROUP                 = data.terraform_remote_state.nrg_shared_wintel_workspace.outputs.nrg_active_directory.wsus_ad_group
#     LAPS_AD_GROUP                 = data.terraform_remote_state.nrg_shared_wintel_workspace.outputs.nrg_active_directory.laps_ad_group
#   }
# }

####################
# Create Instance Profile
####################
resource "aws_iam_instance_profile" "solar_greenco_report" {
  name = "${local.common_name_prefix}-instance-profile"
  role = module.solar_ec2_iam_role_dev.role_name
}

####################
# Create NIC to assign to solar greenco reporting server in us-west AZ1
####################
resource "aws_network_interface" "solar_greenco_report_eni" {
  # Return subnet ID for us-west-2a from list
  subnet_id       = local.greenco_subnet
  private_ips     = [local.solar_greenco_report_autoscale_config.ip_az1]
  security_groups = [ 
    data.aws_security_group.greenco_sales_force_ipv4_networks_sg.id, 
    data.aws_security_group.greenco_nrg_access_sg.id,
    aws_security_group.greenco_report_nrg_sg.id
  ]

  tags = merge(
    local.common_tags,
    {
      Name           = "${local.common_name_prefix}-solar-greenco-report-eni-az1"
      OWResourceName = "${local.ccoe_naming_standards.cloud_provider}-${local.common_name_prefix}-solar-greenco-report-eni-az1"
    }
  )
}

####################
# Create Launch Template for Solar Retail Project Reporting server
####################
resource "aws_launch_template" "solar_greenco_report_asg_template" {
  name_prefix   = "${local.common_name_prefix}-solar-greenco-report-template"
  image_id      = local.solar_greenco_report_autoscale_config.ami
  instance_type = local.solar_greenco_report_autoscale_config.instance_type
  key_name      = local.solar_greenco_report_autoscale_config.keypair_name

  # block_device_mappings {
  #   device_name = data.aws_ami.solar_greenco_node_ami_data.root_device_name

  #   # Currently unable to look up the default volume size from the aws_ami data source, due to being in a nested set.
  #   # Refs:
  #   #  - https://github.com/terraform-providers/terraform-provider-aws/pull/2114
  #   #  - https://github.com/hashicorp/terraform/issues/19574
  #   ebs {
  #     volume_size = local.solar_greenco_report_autoscale_config.root_volume_size
  #     encrypted   = local.solar_greenco_report_autoscale_config.encrypt_ebs
  #     kms_key_id  = null
  #   }
  # }

  dynamic "block_device_mappings" {
    for_each = local.solar_greenco_sql_additional_volumes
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
    arn = aws_iam_instance_profile.solar_greenco_report.arn
  }

  monitoring {
    enabled = local.solar_greenco_report_autoscale_config.detailed_monitoring
  }

  network_interfaces {
    device_index         = 0
    network_interface_id = aws_network_interface.solar_greenco_report_eni.id
    # security_groups = [ 
    #   data.aws_security_group.greenco_sales_force_ipv4_networks_sg.id,
    #   data.aws_security_group.greenco_nrg_access_sg.id
    #   ]
  }

  # user_data = base64encode(data.template_file.solar_greenco_node_userdata.rendered)

  tag_specifications {
    resource_type = "instance"
    tags = merge(
      local.common_tags,
      {
        Name           = "${local.common_name_prefix}-solar-greenco-report-instance"
        OWResourceName = "${local.ccoe_naming_standards.cloud_provider}-${local.common_name_prefix}-solar-greenco-report-instance"
      }
    )
  }

  tag_specifications {
    resource_type = "volume"
    tags = merge(
      local.common_tags,
      {
        Name           = "${local.common_name_prefix}-solar-greenco-report-volume"
        OWResourceName = "${local.ccoe_naming_standards.cloud_provider}-${local.common_name_prefix}-solar-greenco-report-volume"
      }
    )
  }
}

####################
# Create Auto Scaling Group for Solar Retail Project Reporting servers
####################
resource "aws_autoscaling_group" "nrg_solar_greenco_report_asg" {
  name_prefix        = "${local.common_name_prefix}-solar-greenco-report-asg"
  availability_zones = local.solar_greenco_report_autoscale_config.availability_zone
  desired_capacity   = local.solar_greenco_report_autoscale_config.instance_count
  max_size           = local.solar_greenco_report_autoscale_config.max_size
  min_size           = local.solar_greenco_report_autoscale_config.instance_count
  health_check_type  = local.solar_greenco_report_autoscale_config.asg_health_check_type

  launch_template {
    id      = aws_launch_template.solar_greenco_report_asg_template.id
    version = "$Latest"
  }
}