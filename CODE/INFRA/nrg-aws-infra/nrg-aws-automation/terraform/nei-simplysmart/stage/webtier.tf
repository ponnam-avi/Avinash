####################
# Get reference to AMI
####################
data "aws_ami" "web_tier_ami_data" {
  owners = local.resolved_web_tier_ami_owners

  filter {
    name   = "image-id"
    values = [local.web_autoscale_config.web_tier_ami]
  }
}

####################
# Create Instance Profile
####################
resource "aws_iam_instance_profile" "nei_web" {
  name = "${local.common_name_prefix}-instance-profile"
  role = module.simplysmart_ec2_iam_role_stage.role_name
}

####################
# Create NIC to assign to NEI Web server in AZ1
####################
resource "aws_network_interface" "nei_web1" {
  subnet_id       = local.web_autoscale_config.subnet_us_east_1a
  private_ips     = [local.web_autoscale_config.web1_ip_az1]
  security_groups = [aws_security_group.simplysmart_app_sg.id]
}

####################
# Create Launch Template for NEI Web server in AZ1
####################
resource "aws_launch_template" "nei_web_asg_template_az1" {
  name_prefix   = "${local.common_name_prefix}-web1-template"
  image_id      = local.web_autoscale_config.web_tier_ami
  instance_type = local.web_autoscale_config.instance_type
  key_name      = local.web_autoscale_config.keypair_name

  block_device_mappings {
    device_name = data.aws_ami.web_tier_ami_data.root_device_name

    # Currently unable to look up the default volume size from the aws_ami data source, due to being in a nested set.
    # Refs:
    #  - https://github.com/terraform-providers/terraform-provider-aws/pull/2114
    #  - https://github.com/hashicorp/terraform/issues/19574
    ebs {
      volume_size = local.web_autoscale_config.root_volume_size
      encrypted   = local.web_autoscale_config.encrypt_ebs
      kms_key_id  = null
    }
  }

  iam_instance_profile {
    arn = aws_iam_instance_profile.nei_web.arn
  }

  monitoring {
    enabled = local.web_autoscale_config.detailed_monitoring
  }

  network_interfaces {
    device_index         = 0
    network_interface_id = aws_network_interface.nei_web1.id
  }

  # The IAM Instance Profile must be created before we create AWS Launch Template
  depends_on = [
    aws_iam_instance_profile.nei_web
  ]

  tag_specifications {
    resource_type = "instance"

    tags = merge(
      local.common_tags,
      {
        Name           = "${local.common_name_prefix}-web1-instance"
        OWResourceName = "${local.ccoe_naming_standards.cloud_provider}-${local.common_name_prefix}-web1-instance"
      }
    )
  }

  tag_specifications {
    resource_type = "volume"

    tags = merge(
      local.common_tags,
      {
        Name           = "${local.common_name_prefix}-web1-volume"
        OWResourceName = "${local.ccoe_naming_standards.cloud_provider}-${local.common_name_prefix}-web1-volume"
      }
    )
  }
}

####################
# Create Auto Scaling Group for NEI Web server in AZ1
####################
resource "aws_autoscaling_group" "nei_web_asg_az1" {
  name_prefix        = "${local.common_name_prefix}-web1-asg"
  availability_zones = ["us-east-1a"]
  desired_capacity   = 1
  max_size           = 1
  min_size           = 1
  health_check_type  = local.web_autoscale_config.asg_health_check_type

  launch_template {
    id      = aws_launch_template.nei_web_asg_template_az1.id
    version = aws_launch_template.nei_web_asg_template_az1.latest_version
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
}

####################
# Create NIC to assign to NEI Web server in AZ2
####################
resource "aws_network_interface" "nei_web2" {
  subnet_id       = local.web_autoscale_config.subnet_us_east_1b
  private_ips     = [local.web_autoscale_config.web2_ip_az2]
  security_groups = [aws_security_group.simplysmart_app_sg.id]
}

####################
# Create Launch Template for NEI Web server in AZ2
####################
resource "aws_launch_template" "nei_web_asg_template_az2" {
  name_prefix   = "${local.common_name_prefix}-web2-template"
  image_id      = local.web_autoscale_config.web_tier_ami
  instance_type = local.web_autoscale_config.instance_type
  key_name      = local.web_autoscale_config.keypair_name

  block_device_mappings {
    device_name = data.aws_ami.web_tier_ami_data.root_device_name

    # Currently unable to look up the default volume size from the aws_ami data source, due to being in a nested set.
    # Refs:
    #  - https://github.com/terraform-providers/terraform-provider-aws/pull/2114
    #  - https://github.com/hashicorp/terraform/issues/19574
    ebs {
      volume_size = local.web_autoscale_config.root_volume_size
      encrypted   = local.web_autoscale_config.encrypt_ebs
      kms_key_id  = null
    }
  }

  iam_instance_profile {
    arn = aws_iam_instance_profile.nei_web.arn
  }

  monitoring {
    enabled = local.web_autoscale_config.detailed_monitoring
  }

  network_interfaces {
    device_index         = 0
    network_interface_id = aws_network_interface.nei_web2.id
  }

  # The IAM Instance Profile must be created before we create AWS Launch Template
  depends_on = [
    aws_iam_instance_profile.nei_web
  ]

  tag_specifications {
    resource_type = "instance"

    tags = merge(
      local.common_tags,
      {
        Name           = "${local.common_name_prefix}-web2-instance"
        OWResourceName = "${local.ccoe_naming_standards.cloud_provider}-${local.common_name_prefix}-web2-instance"
      }
    )
  }

  tag_specifications {
    resource_type = "volume"

    tags = merge(
      local.common_tags,
      {
        Name           = "${local.common_name_prefix}-web2-volume"
        OWResourceName = "${local.ccoe_naming_standards.cloud_provider}-${local.common_name_prefix}-web2-volume"
      }
    )
  }
}

####################
# Create Auto Scaling Group for NEI Web server in AZ2
####################
resource "aws_autoscaling_group" "nei_web_asg_az2" {
  name_prefix        = "${local.common_name_prefix}-web2-asg"
  availability_zones = ["us-east-1b"]
  desired_capacity   = 1
  max_size           = 1
  min_size           = 1
  health_check_type  = local.web_autoscale_config.asg_health_check_type

  launch_template {
    id      = aws_launch_template.nei_web_asg_template_az2.id
    version = aws_launch_template.nei_web_asg_template_az2.latest_version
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
}

####################
# Create NIC to assign to NEI Web server in AZ3
####################
resource "aws_network_interface" "nei_web3" {
  subnet_id       = local.web_autoscale_config.subnet_us_east_1c
  private_ips     = [local.web_autoscale_config.web3_ip_az3]
  security_groups = [aws_security_group.simplysmart_app_sg.id]
}

####################
# Create Launch Template for NEI Web server in AZ3
####################
resource "aws_launch_template" "nei_web_asg_template_az3" {
  name_prefix   = "${local.common_name_prefix}-web3-template"
  image_id      = local.web_autoscale_config.web_tier_ami
  instance_type = local.web_autoscale_config.instance_type
  key_name      = local.web_autoscale_config.keypair_name

  block_device_mappings {
    device_name = data.aws_ami.web_tier_ami_data.root_device_name

    # Currently unable to look up the default volume size from the aws_ami data source, due to being in a nested set.
    # Refs:
    #  - https://github.com/terraform-providers/terraform-provider-aws/pull/2114
    #  - https://github.com/hashicorp/terraform/issues/19574
    ebs {
      volume_size = local.web_autoscale_config.root_volume_size
      encrypted   = local.web_autoscale_config.encrypt_ebs
      kms_key_id  = null
    }
  }

  iam_instance_profile {
    arn = aws_iam_instance_profile.nei_web.arn
  }

  monitoring {
    enabled = local.web_autoscale_config.detailed_monitoring
  }

  network_interfaces {
    device_index         = 0
    network_interface_id = aws_network_interface.nei_web3.id
  }

  # The IAM Instance Profile must be created before we create AWS Launch Template
  depends_on = [
    aws_iam_instance_profile.nei_web
  ]

  tag_specifications {
    resource_type = "instance"

    tags = merge(
      local.common_tags,
      {
        Name           = "${local.common_name_prefix}-web3-instance"
        OWResourceName = "${local.ccoe_naming_standards.cloud_provider}-${local.common_name_prefix}-web3-instance"
      }
    )
  }
   

  tag_specifications {
    resource_type = "volume"

    tags = merge(
      local.common_tags,
      {
        Name           = "${local.common_name_prefix}-web3-volume"
        OWResourceName = "${local.ccoe_naming_standards.cloud_provider}-${local.common_name_prefix}-web3-volume"
      }
    )
  }
}

####################
# Create Auto Scaling Group for NEI Web server in AZ3
####################
resource "aws_autoscaling_group" "nei_web_asg_az3" {
  name_prefix        = "${local.common_name_prefix}-web3-asg"
  availability_zones = ["us-east-1c"]
  desired_capacity   = 1
  max_size           = 1
  min_size           = 1
  health_check_type  = local.web_autoscale_config.asg_health_check_type

  launch_template {
    id      = aws_launch_template.nei_web_asg_template_az3.id
    version = aws_launch_template.nei_web_asg_template_az3.latest_version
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
}

####################
# Create NIC to assign to NEI Web server in AZ4
####################
resource "aws_network_interface" "nei_web4" {
  subnet_id       = local.web_autoscale_config.subnet_us_east_1d
  private_ips     = [local.web_autoscale_config.web4_ip_az4]
  security_groups = [aws_security_group.simplysmart_app_sg.id]
}

####################
# Create Launch Template for NEI Web server in AZ4
####################
resource "aws_launch_template" "nei_web_asg_template_az4" {
  name_prefix   = "${local.common_name_prefix}-web4-template"
  image_id      = local.web_autoscale_config.web_tier_ami
  instance_type = local.web_autoscale_config.instance_type
  key_name      = local.web_autoscale_config.keypair_name

  block_device_mappings {
    device_name = data.aws_ami.web_tier_ami_data.root_device_name

    # Currently unable to look up the default volume size from the aws_ami data source, due to being in a nested set.
    # Refs:
    #  - https://github.com/terraform-providers/terraform-provider-aws/pull/2114
    #  - https://github.com/hashicorp/terraform/issues/19574
    ebs {
      volume_size = local.web_autoscale_config.root_volume_size
      encrypted   = local.web_autoscale_config.encrypt_ebs
      kms_key_id  = null
    }
  }

  iam_instance_profile {
    arn = aws_iam_instance_profile.nei_web.arn
  }

  monitoring {
    enabled = local.web_autoscale_config.detailed_monitoring
  }

  network_interfaces {
    device_index         = 0
    network_interface_id = aws_network_interface.nei_web4.id
  }

  # The IAM Instance Profile must be created before we create AWS Launch Template
  depends_on = [
    aws_iam_instance_profile.nei_web
  ]

  tag_specifications {
    resource_type = "instance"

    tags = merge(
      local.common_tags,
      {
        Name           = "${local.common_name_prefix}-web4-instance"
        OWResourceName = "${local.ccoe_naming_standards.cloud_provider}-${local.common_name_prefix}-web4-instance"
      }
    )
  }
  tag_specifications {
    resource_type = "volume"

    tags = merge(
      local.common_tags,
      {
        Name           = "${local.common_name_prefix}-web4-volume"
        OWResourceName = "${local.ccoe_naming_standards.cloud_provider}-${local.common_name_prefix}-web4-volume"
      }
    )
  }
}

####################
# Create Auto Scaling Group for NEI Web server in AZ4
####################
resource "aws_autoscaling_group" "nei_web_asg_az4" {
  name_prefix        = "${local.common_name_prefix}-web4-asg"
  availability_zones = ["us-east-1d"]
  desired_capacity   = 1
  max_size           = 1
  min_size           = 1
  health_check_type  = local.web_autoscale_config.asg_health_check_type

  launch_template {
    id      = aws_launch_template.nei_web_asg_template_az4.id
    version = aws_launch_template.nei_web_asg_template_az4.latest_version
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
}
