####################
# Get reference to AMI
####################
data "aws_ami" "content_delivery_standalone_ami_data" {
  owners = local.resolved_app_tier_ami_owners

  filter {
    name   = "image-id"
    values = [local.sitecore_standalone_image_ami.delivery]
  }
}

####################
# Create User-Data Template File for NRG Sitecore Content Delivery Server
####################
data "template_file" "sitecore_cd_standalone_image_userdata" {
  template = file("${path.module}/scripts/content-delivery-user-data-script-with-fsx.ps1")
  vars = {
    AD_DOMAIN                     = data.terraform_remote_state.nrg_shared_wintel_workspace.outputs.nrg_active_directory.domain_name
    AD_DOMAIN_SHORTNAME           = data.terraform_remote_state.nrg_shared_wintel_workspace.outputs.nrg_active_directory.domain_shortname
    OU_PATH                       = data.terraform_remote_state.nrg_shared_wintel_workspace.outputs.nrg_active_directory.organizational_unit_distinguished_name
    AWS_SECRET_AD_SERVICE_ACCOUNT = data.terraform_remote_state.nrg_shared_wintel_workspace.outputs.nrg_aws_ad_service_account_secret_arn
    HOSTNAME                      = local.sitecore_content_delivery_autoscale_config.hostname_prefix
    WSUS_AD_GROUP                 = local.active_directory.wsus_ad_group
    LAPS_AD_GROUP                 = local.active_directory.laps_ad_group
  }
}

####################
# Create Launch Template for NRG Sitecore Project Content Delivery servers
####################
resource "aws_launch_template" "nrg_sitecore_content_delivery_standalone_image_template" {
  name_prefix            = "${local.common_name_prefix}-content-delivery-standalone-template"
  image_id               = local.sitecore_content_delivery_autoscale_config.ami
  instance_type          = local.sitecore_content_delivery_autoscale_config.instance_type
  key_name               = local.sitecore_content_delivery_autoscale_config.keypair_name

  block_device_mappings {
    device_name = data.aws_ami.content_delivery_standalone_ami_data.root_device_name

    # Currently unable to look up the default volume size from the aws_ami data source, due to being in a nested set.
    # Refs:
    #  - https://github.com/terraform-providers/terraform-provider-aws/pull/2114
    #  - https://github.com/hashicorp/terraform/issues/19574
    ebs {
      volume_size = local.sitecore_content_delivery_autoscale_config.root_volume_size
      encrypted   = local.sitecore_content_delivery_autoscale_config.encrypt_ebs
      kms_key_id  = null
    }
  }

  iam_instance_profile {
    arn = aws_iam_instance_profile.sitecore_app.arn
  }

  monitoring {
    enabled = local.sitecore_content_delivery_autoscale_config.detailed_monitoring
  }

  network_interfaces {
    security_groups = [aws_security_group.sitecore_app_sg.id]
    subnet_id       = element(values(data.terraform_remote_state.nrg_prod_infrastructure_workspace.outputs.sitecore_app_subnets), 0)
  }

  user_data = base64encode(data.template_file.sitecore_cd_standalone_image_userdata.rendered)

  tag_specifications {
    resource_type = "instance"
    tags = merge(
      local.common_tags,
      {
        Name           = "${local.common_name_prefix}-content-delivery-instance"
        OWResourceName = "${local.ccoe_naming_standards.cloud_provider}-${local.common_name_prefix}-content-delivery-instance"
      }
    )
  }

  tag_specifications {
    resource_type = "volume"
    tags = merge(
      local.common_tags,
      {
        Name           = "${local.common_name_prefix}-content-delivery-volume"
        OWResourceName = "${local.ccoe_naming_standards.cloud_provider}-${local.common_name_prefix}-content-delivery-volume"
      }
    )
  }
}
