####################
# Get reference to AMI
####################
data "aws_ami" "utility_node_ami_data" {
  owners = local.resolved_app_tier_ami_owners

  filter {
    name   = "image-id"
    values = [local.sitecore_utility_node_autoscale_config.ami]
  }
}

####################
# Create User-Data Template File for NRG Sitecore Content Management Server
####################
data "template_file" "sitecore_utility_node_userdata" {
  template = file("${path.module}/scripts/user-data-script.ps1")
  vars = {
    AD_DOMAIN                     = data.terraform_remote_state.nrg_shared_wintel_workspace.outputs.nrg_active_directory.domain_name
    AD_DOMAIN_SHORTNAME           = data.terraform_remote_state.nrg_shared_wintel_workspace.outputs.nrg_active_directory.domain_shortname
    OU_PATH                       = data.terraform_remote_state.nrg_shared_wintel_workspace.outputs.nrg_active_directory.organizational_unit_distinguished_name
    AWS_SECRET_AD_SERVICE_ACCOUNT = data.terraform_remote_state.nrg_shared_wintel_workspace.outputs.nrg_aws_ad_service_account_secret_arn
    HOSTNAME                      = local.sitecore_utility_node_autoscale_config.hostname
    WSUS_AD_GROUP                 = data.terraform_remote_state.nrg_shared_wintel_workspace.outputs.nrg_active_directory.wsus_ad_group
    LAPS_AD_GROUP                 = data.terraform_remote_state.nrg_shared_wintel_workspace.outputs.nrg_active_directory.laps_ad_group
  }
}

####################
# Create NIC to assign to Sitecore Utility server in AZ1
####################
resource "aws_network_interface" "nrg_sitecore_utility1" {
  # Return subnet ID for us-east-1a from list
  subnet_id       = element(values(data.terraform_remote_state.nrg_dev_infrastructure_workspace.outputs.sitecore_app_subnets), 0)
  private_ips     = [local.sitecore_utility_node_autoscale_config.ip_az1]
  security_groups = [aws_security_group.sitecore_app_sg.id]

  tags = merge(
    local.common_tags,
    {
      Name           = "${local.common_name_prefix}-utility-node-eni-az1"
      OWResourceName = "${local.ccoe_naming_standards.cloud_provider}-${local.common_name_prefix}-utility-node-eni-az1"
    }
  )
}

####################
# Create Launch Template for NRG Sitecore Utility server
####################
resource "aws_launch_template" "nrg_sitecore_utility_node_asg_template" {
  name_prefix   = "${local.common_name_prefix}-utility-node-template"
  image_id      = local.sitecore_utility_node_autoscale_config.ami
  instance_type = local.sitecore_utility_node_autoscale_config.instance_type
  key_name      = local.sitecore_utility_node_autoscale_config.keypair_name

  block_device_mappings {
    device_name = data.aws_ami.utility_node_ami_data.root_device_name

    # Currently unable to look up the default volume size from the aws_ami data source, due to being in a nested set.
    # Refs:
    #  - https://github.com/terraform-providers/terraform-provider-aws/pull/2114
    #  - https://github.com/hashicorp/terraform/issues/19574
    ebs {
      volume_size = local.sitecore_utility_node_autoscale_config.root_volume_size
      encrypted   = local.sitecore_utility_node_autoscale_config.encrypt_ebs
      kms_key_id  = null
    }
  }

  iam_instance_profile {
    arn = aws_iam_instance_profile.sitecore_app.arn
  }

  monitoring {
    enabled = local.sitecore_utility_node_autoscale_config.detailed_monitoring
  }

  network_interfaces {
    device_index         = 0
    network_interface_id = aws_network_interface.nrg_sitecore_utility1.id
  }

  user_data = base64encode(data.template_file.sitecore_utility_node_userdata.rendered)

  tag_specifications {
    resource_type = "instance"
    tags = merge(
      local.common_tags,
      {
        Name           = "${local.common_name_prefix}-utility-node-instance"
        OWResourceName = "${local.ccoe_naming_standards.cloud_provider}-${local.common_name_prefix}-utility-node-instance"
      }
    )
  }

  tag_specifications {
    resource_type = "volume"
    tags = merge(
      local.common_tags,
      {
        Name           = "${local.common_name_prefix}-utility-node-volume"
        OWResourceName = "${local.ccoe_naming_standards.cloud_provider}-${local.common_name_prefix}-utility-node-volume"
      }
    )
  }
}

####################
# Create Auto Scaling Group for NRG Sitecore Project Utility servers
####################
resource "aws_autoscaling_group" "nrg_sitecore_utility_node_asg" {
  name_prefix        = "${local.common_name_prefix}-utility-node-asg"
  availability_zones = local.sitecore_utility_node_autoscale_config.availability_zone
  desired_capacity   = local.sitecore_utility_node_autoscale_config.instance_count
  max_size           = local.sitecore_utility_node_autoscale_config.max_size
  min_size           = local.sitecore_utility_node_autoscale_config.instance_count
  health_check_type  = local.sitecore_utility_node_autoscale_config.asg_health_check_type

  launch_template {
    id      = aws_launch_template.nrg_sitecore_utility_node_asg_template.id
    version = "$Latest"
  }

  # TODO: aws_autoscaling_group requires an array of maps (one element for each tag) 
  # so it is incompatible with the map-based tags we use elsewhere. Skipping this for
  # now to avoid the substantial complexity of trying to compose this array.
  # Because we are using launch templates, the instances/volumes deployed will still 
  # have tags propagated to them, so it's minimal impact. Ideally we want tags on the ASG
  # itself as well (for Terraform metadata, cost allocation, etc.) Terraform 0.12 will make
  # this substantially easier by allowing for list comprehensions
  # See docs: https://www.terraform.io/docs/providers/aws/r/autoscaling_group.html#tag-and-tags
  # tags = "${merge(local.common_tags, map("Name", "${local.common_name_prefix}-web-asg"))}"

  # The FSx Fileshare must be created before we create autoscale group which triggers instance creation
  # depends_on = [
  #   aws_fsx_windows_file_system.fileshare
  # ]
}
