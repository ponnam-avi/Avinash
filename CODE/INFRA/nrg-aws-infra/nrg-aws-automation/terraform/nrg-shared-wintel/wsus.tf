####################
# Get reference to AMI
####################
data "aws_ami" "wsus_ami_data" {
  owners = local.resolved_app_tier_ami_owners

  filter {
    name   = "image-id"
    values = [local.wsus.ami]
  }
}
####################
# Create Instance Profile
####################
resource "aws_iam_instance_profile" "wsus_app" {
  name = "${local.common_name_prefix}-instance-profile"
  role = module.nrg_shared_wintel_ec2_iam_role_prod.role_name
}

####################
# Create User-Data Template File for NRG WSUS server
####################
data "template_file" "wsus_userdata" {
  template = file("${path.module}/scripts/user-data-script.ps1")
  vars = {
    AD_DOMAIN                     = local.active_directory.domain_name
    AD_DOMAIN_SHORTNAME           = local.active_directory.domain_shortname
    OU_PATH                       = local.active_directory.organizational_unit_distinguished_name
    AWS_SECRET_AD_SERVICE_ACCOUNT = aws_secretsmanager_secret.aws_ad_svc_acct_secret.name
    WSUS_HOSTNAME                 = local.wsus.hostname
  }
}

####################
# Create Launch Template for NRG WSUS server
####################
resource "aws_launch_template" "nrg_shared_wintel_wsus_asg_template" {
  name_prefix            = "${local.common_name_prefix}-wsus-template"
  image_id               = local.wsus.ami
  instance_type          = local.wsus.instance_type
  vpc_security_group_ids = [aws_security_group.nrg_shared_app_sg.id]
  key_name               = local.wsus.keypair_name

  block_device_mappings {
    device_name = data.aws_ami.wsus_ami_data.root_device_name

    # Currently unable to look up the default volume size from the aws_ami data source, due to being in a nested set.
    # Refs:
    #  - https://github.com/terraform-providers/terraform-provider-aws/pull/2114
    #  - https://github.com/hashicorp/terraform/issues/19574
    ebs {
      volume_size = local.wsus.root_volume_size
      encrypted   = local.wsus.encrypt_ebs
      kms_key_id  = null
    }
  }

  iam_instance_profile {
    arn = aws_iam_instance_profile.wsus_app.arn
  }

  monitoring {
    enabled = local.wsus.detailed_monitoring
  }

  user_data = base64encode(data.template_file.wsus_userdata.rendered)

  tag_specifications {
    resource_type = "instance"
    tags = merge(
      local.common_tags,
      {
        Name = "${local.common_name_prefix}-wsus-instance"
      },
      {
        OWResourceName = "${local.ccoe_naming_standards.cloud_provider}-${local.common_name_prefix}-wsus-instance"
      }
    )
  }

  tag_specifications {
    resource_type = "volume"
    tags = merge(
      local.common_tags,
      {
        Name = "${local.common_name_prefix}-wsus-volume"
      },
      {
        OWResourceName = "${local.ccoe_naming_standards.cloud_provider}-${local.common_name_prefix}-wsus-volume"
      }
    )
  }
}

####################
# Create Auto Scaling Group for NRG WSUS servers
####################
#### 09/07/2023 : Commenting out the aws_autoscaling_group for INC0307487

/* resource "aws_autoscaling_group" "nrg_shared_wintel_wsus_asg" {
  name_prefix         = "${local.common_name_prefix}-wsus-asg"
  vpc_zone_identifier = slice(values(data.terraform_remote_state.nrg_shared_network_infrastructure_workspace.outputs.nrg_app_subnets), 0, local.wsus.availability_zone_count)
  desired_capacity    = local.wsus.instance_count
  max_size            = local.wsus.max_size
  min_size            = local.wsus.instance_count
  health_check_type   = local.wsus.asg_health_check_type

  launch_template {
    id      = aws_launch_template.nrg_shared_wintel_wsus_asg_template.id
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
}*/
