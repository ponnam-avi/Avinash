####################
# Get reference to AMI
####################
data "aws_ami" "zookeeper_ami_data" {
  owners = local.resolved_app_tier_ami_owners

  filter {
    name   = "image-id"
    values = [local.zookeeper_autoscale_config.ami]
  }
}

####################
# Create Instance Profile
####################
resource "aws_iam_instance_profile" "zookeeper" {
  name = "${local.common_name_prefix}-zookeeper-instance-profile"
  role = module.sitecore_ec2_iam_role_sandbox.role_name
}

####################
# Create Zookeeper init script from Template File to pass to Cloud-Init to write file as part of user-data
####################
data "template_file" "sitecore_zookeeper_config" {
  template = file("${path.module}/zookeeper/zoo.cfg")
  vars = {
    ZK_HOST1 = local.zookeeper_autoscale_config.zookeeper1_ip_az1
    ZK_HOST2 = local.zookeeper_autoscale_config.zookeeper2_ip_az2
    ZK_HOST3 = local.zookeeper_autoscale_config.zookeeper3_ip_az3
  }
}

####################
# Create Zookeeper1 cloud-init script to be passed as user-data
####################
data "template_cloudinit_config" "sitecore_zookeeper1_init" {
  gzip          = false
  base64_encode = true

  # Write Zookeeper configs to instance
  part {
    content_type = "text/cloud-config"
    content      = <<EOF
#cloud-config
write_files:
  - content: |
      ${base64encode(data.template_file.sitecore_zookeeper_config.rendered)}
    encoding: b64
    owner: root:root
    path: /opt/zookeeper/conf/zoo.cfg
    permissions: '0644'
  - content: |
      1
    owner: zookeeper:root
    path: /var/lib/zookeeper/myid
    permissions: '0644'
EOF
  }
}


####################
# Create NIC to assign to NRG Sitcore Zookeeper server in AZ1
####################
resource "aws_network_interface" "nrg_sitecore_zookeeper1" {
  # Return subnet ID for us-east-1a from list
  subnet_id       = element(values(data.terraform_remote_state.nrg_sandbox_infrastructure_workspace.outputs.sitecore_solr_subnets), 0)
  private_ips     = [local.zookeeper_autoscale_config.zookeeper1_ip_az1]
  security_groups = [aws_security_group.sitecore_solr_sg.id]
}

####################
# Create Launch Template for NRG Sitcore Zookeeper server in AZ1
####################
resource "aws_launch_template" "nrg_sitecore_zookeeper_asg_template_az1" {
  name_prefix   = "${local.common_name_prefix}-zookeeper1-template"
  image_id      = local.zookeeper_autoscale_config.ami
  instance_type = local.zookeeper_autoscale_config.instance_type
  key_name      = local.zookeeper_autoscale_config.keypair_name

  block_device_mappings {
    device_name = data.aws_ami.zookeeper_ami_data.root_device_name

    # Currently unable to look up the default volume size from the aws_ami data source, due to being in a nested set.
    # Refs:
    #  - https://github.com/terraform-providers/terraform-provider-aws/pull/2114
    #  - https://github.com/hashicorp/terraform/issues/19574
    ebs {
      volume_size = local.zookeeper_autoscale_config.root_volume_size
      encrypted   = local.zookeeper_autoscale_config.encrypt_ebs
      kms_key_id  = null
    }
  }

  iam_instance_profile {
    arn = aws_iam_instance_profile.zookeeper.arn
  }

  monitoring {
    enabled = local.zookeeper_autoscale_config.detailed_monitoring
  }

  network_interfaces {
    device_index         = 0
    network_interface_id = aws_network_interface.nrg_sitecore_zookeeper1.id
  }

  # Set the User-Data & Cloud-Init
  user_data = data.template_cloudinit_config.sitecore_zookeeper1_init.rendered

  # The IAM Instance Profile must be created before we create AWS Launch Template
  depends_on = [
    aws_iam_instance_profile.zookeeper
  ]

  tag_specifications {
    resource_type = "instance"
    tags = merge(
      local.common_tags,
      {
        Name           = "${local.common_name_prefix}-zookeeper1-instance"
        OWResourceName = "${local.ccoe_naming_standards.cloud_provider}-${local.common_name_prefix}-zookeeper1-instance"
      }
    )
  }

  tag_specifications {
    resource_type = "volume"
    tags = merge(
      local.common_tags,
      {
        Name           = "${local.common_name_prefix}-zookeeper1-volume"
        OWResourceName = "${local.ccoe_naming_standards.cloud_provider}-${local.common_name_prefix}-zookeeper1-volume"
      }
    )
  }
}

####################
# Create Auto Scaling Group for NRG Sitecore Zookeeper server in AZ1
####################
resource "aws_autoscaling_group" "nrg_sitecore_zookeeper_asg_az1" {
  name_prefix        = "${local.common_name_prefix}-zookeeper1-asg"
  availability_zones = ["us-east-1a"]
  desired_capacity   = local.zookeeper_autoscale_config.desired_capacity
  max_size           = local.zookeeper_autoscale_config.max_size
  min_size           = local.zookeeper_autoscale_config.min_size
  health_check_type  = local.zookeeper_autoscale_config.asg_health_check_type

  launch_template {
    id      = aws_launch_template.nrg_sitecore_zookeeper_asg_template_az1.id
    version = aws_launch_template.nrg_sitecore_zookeeper_asg_template_az1.latest_version
  }

  # TODO: aws_autoscaling_group requires an array of maps (one element for each tag) 
  # so it is incompatible with the map-based tags we use elsewhere. Skipping this for
  # now to avoid the substantial complexity of trying to compose this array.
  # Because we are using launch templates, the instances/volumes deployed will still 
  # have tags propagated to them, so it's minimal impact. Ideally we want tags on the ASG
  # itself as well (for Terraform metadata, cost allocation, etc.) Terraform 0.12 will make
  # this substantially easier by allowing for list comprehensions
  # See docs: https://www.terraform.io/docs/providers/aws/r/autoscaling_group.html#tag-and-tags
  # tags = "${merge(local.common_tags, map("Name", "${local.common_name_prefix}-zookeeper-asg"))}"
}

####################
# Create Zookeeper2 cloud-init script to be passed as user-data
####################
data "template_cloudinit_config" "sitecore_zookeeper2_init" {
  gzip          = false
  base64_encode = true

  # Write Zookeeper configs to instance
  part {
    content_type = "text/cloud-config"
    content      = <<EOF
#cloud-config
write_files:
  - content: |
      ${base64encode(data.template_file.sitecore_zookeeper_config.rendered)}
    encoding: b64
    owner: root:root
    path: /opt/zookeeper/conf/zoo.cfg
    permissions: '0644'
  - content: |
      2
    owner: zookeeper:root
    path: /var/lib/zookeeper/myid
    permissions: '0644'
EOF
  }
}

####################
# Create NIC to assign to NRG Sitcore Zookeeper server in AZ2
####################
resource "aws_network_interface" "nrg_sitecore_zookeeper2" {
  # Return subnet ID for us-east-1b from list
  subnet_id       = element(values(data.terraform_remote_state.nrg_sandbox_infrastructure_workspace.outputs.sitecore_solr_subnets), 1)
  private_ips     = [local.zookeeper_autoscale_config.zookeeper2_ip_az2]
  security_groups = [aws_security_group.sitecore_solr_sg.id]
}

####################
# Create Launch Template for NRG Sitcore Zookeeper server in AZ2
####################
resource "aws_launch_template" "nrg_sitecore_zookeeper_asg_template_az2" {
  name_prefix   = "${local.common_name_prefix}-zookeeper2-template"
  image_id      = local.zookeeper_autoscale_config.ami
  instance_type = local.zookeeper_autoscale_config.instance_type
  key_name      = local.zookeeper_autoscale_config.keypair_name

  block_device_mappings {
    device_name = data.aws_ami.zookeeper_ami_data.root_device_name

    # Currently unable to look up the default volume size from the aws_ami data source, due to being in a nested set.
    # Refs:
    #  - https://github.com/terraform-providers/terraform-provider-aws/pull/2114
    #  - https://github.com/hashicorp/terraform/issues/19574
    ebs {
      volume_size = local.zookeeper_autoscale_config.root_volume_size
      encrypted   = local.zookeeper_autoscale_config.encrypt_ebs
      kms_key_id  = null
    }
  }

  iam_instance_profile {
    arn = aws_iam_instance_profile.zookeeper.arn
  }

  monitoring {
    enabled = local.zookeeper_autoscale_config.detailed_monitoring
  }

  network_interfaces {
    device_index         = 0
    network_interface_id = aws_network_interface.nrg_sitecore_zookeeper2.id
  }

  # The IAM Instance Profile must be created before we create AWS Launch Template
  depends_on = [
    aws_iam_instance_profile.zookeeper
  ]

  # Set the User-Data & Cloud-Init
  user_data = data.template_cloudinit_config.sitecore_zookeeper2_init.rendered

  tag_specifications {
    resource_type = "instance"
    tags = merge(
      local.common_tags,
      {
        Name           = "${local.common_name_prefix}-zookeeper2-instance"
        OWResourceName = "${local.ccoe_naming_standards.cloud_provider}-${local.common_name_prefix}-zookeeper2-instance"
      }
    )
  }

  tag_specifications {
    resource_type = "volume"
    tags = merge(
      local.common_tags,
      {
        Name           = "${local.common_name_prefix}-zookeeper2-volume"
        OWResourceName = "${local.ccoe_naming_standards.cloud_provider}-${local.common_name_prefix}-zookeeper2-volume"
      }
    )
  }
}

####################
# Create Auto Scaling Group for NRG Sitcore Zookeeper server in AZ2
####################
resource "aws_autoscaling_group" "nrg_sitecore_zookeeper_asg_az2" {
  name_prefix        = "${local.common_name_prefix}-zookeeper2-asg"
  availability_zones = ["us-east-1b"]
  desired_capacity   = 1
  max_size           = 1
  min_size           = 1
  health_check_type  = local.zookeeper_autoscale_config.asg_health_check_type

  launch_template {
    id      = aws_launch_template.nrg_sitecore_zookeeper_asg_template_az2.id
    version = aws_launch_template.nrg_sitecore_zookeeper_asg_template_az2.latest_version
  }

  # TODO: aws_autoscaling_group requires an array of maps (one element for each tag) 
  # so it is incompatible with the map-based tags we use elsewhere. Skipping this for
  # now to avoid the substantial complexity of trying to compose this array.
  # Because we are using launch templates, the instances/volumes deployed will still 
  # have tags propagated to them, so it's minimal impact. Ideally we want tags on the ASG
  # itself as well (for Terraform metadata, cost allocation, etc.) Terraform 0.12 will make
  # this substantially easier by allowing for list comprehensions
  # See docs: https://www.terraform.io/docs/providers/aws/r/autoscaling_group.html#tag-and-tags
  # tags = "${merge(local.common_tags, map("Name", "${local.common_name_prefix}-zookeeper-asg"))}"
}

####################
# Create Zookeeper3 cloud-init script to be passed as user-data
####################
data "template_cloudinit_config" "sitecore_zookeeper3_init" {
  gzip          = false
  base64_encode = true

  # Write Zookeeper configs to instance
  part {
    content_type = "text/cloud-config"
    content      = <<EOF
#cloud-config
write_files:
  - content: |
      ${base64encode(data.template_file.sitecore_zookeeper_config.rendered)}
    encoding: b64
    owner: root:root
    path: /opt/zookeeper/conf/zoo.cfg
    permissions: '0644'
  - content: |
      3
    owner: zookeeper:root
    path: /var/lib/zookeeper/myid
    permissions: '0644'
EOF
  }
}

####################
# Create NIC to assign to NRG Sitcore Zookeeper server in AZ3
####################
resource "aws_network_interface" "nrg_sitecore_zookeeper3" {
  # Return subnet ID for us-east-1a from list
  subnet_id       = element(values(data.terraform_remote_state.nrg_sandbox_infrastructure_workspace.outputs.sitecore_solr_subnets), 2)
  private_ips     = [local.zookeeper_autoscale_config.zookeeper3_ip_az3]
  security_groups = [aws_security_group.sitecore_solr_sg.id]
}

####################
# Create Launch Template for NRG Sitcore Zookeeper server in AZ3
####################
resource "aws_launch_template" "nrg_sitecore_zookeeper_asg_template_az3" {
  name_prefix   = "${local.common_name_prefix}-zookeeper3-template"
  image_id      = local.zookeeper_autoscale_config.ami
  instance_type = local.zookeeper_autoscale_config.instance_type
  key_name      = local.zookeeper_autoscale_config.keypair_name

  block_device_mappings {
    device_name = data.aws_ami.zookeeper_ami_data.root_device_name

    # Currently unable to look up the default volume size from the aws_ami data source, due to being in a nested set.
    # Refs:
    #  - https://github.com/terraform-providers/terraform-provider-aws/pull/2114
    #  - https://github.com/hashicorp/terraform/issues/19574
    ebs {
      volume_size = local.zookeeper_autoscale_config.root_volume_size
      encrypted   = local.zookeeper_autoscale_config.encrypt_ebs
      kms_key_id  = null
    }
  }

  iam_instance_profile {
    arn = aws_iam_instance_profile.zookeeper.arn
  }

  monitoring {
    enabled = local.zookeeper_autoscale_config.detailed_monitoring
  }

  network_interfaces {
    device_index         = 0
    network_interface_id = aws_network_interface.nrg_sitecore_zookeeper3.id
  }

  # The IAM Instance Profile must be created before we create AWS Launch Template
  depends_on = [
    aws_iam_instance_profile.zookeeper
  ]

  # Set the User-Data & Cloud-Init
  user_data = data.template_cloudinit_config.sitecore_zookeeper3_init.rendered

  tag_specifications {
    resource_type = "instance"
    tags = merge(
      local.common_tags,
      {
        Name           = "${local.common_name_prefix}-zookeeper3-instance"
        OWResourceName = "${local.ccoe_naming_standards.cloud_provider}-${local.common_name_prefix}-zookeeper3-instance"
      }
    )
  }

  tag_specifications {
    resource_type = "volume"
    tags = merge(
      local.common_tags,
      {
        Name           = "${local.common_name_prefix}-zookeeper3-volume"
        OWResourceName = "${local.ccoe_naming_standards.cloud_provider}-${local.common_name_prefix}-zookeeper3-volume"
      }
    )
  }
}

####################
# Create Auto Scaling Group for NRG Sitecore Zookeeper server in AZ3
####################
resource "aws_autoscaling_group" "nrg_sitecore_zookeeper_asg_az3" {
  name_prefix        = "${local.common_name_prefix}-zookeeper3-asg"
  availability_zones = ["us-east-1c"]
  desired_capacity   = local.zookeeper_autoscale_config.desired_capacity
  max_size           = local.zookeeper_autoscale_config.max_size
  min_size           = local.zookeeper_autoscale_config.min_size
  health_check_type  = local.zookeeper_autoscale_config.asg_health_check_type

  launch_template {
    id      = aws_launch_template.nrg_sitecore_zookeeper_asg_template_az3.id
    version = aws_launch_template.nrg_sitecore_zookeeper_asg_template_az3.latest_version
  }

  # TODO: aws_autoscaling_group requires an array of maps (one element for each tag) 
  # so it is incompatible with the map-based tags we use elsewhere. Skipping this for
  # now to avoid the substantial complexity of trying to compose this array.
  # Because we are using launch templates, the instances/volumes deployed will still 
  # have tags propagated to them, so it's minimal impact. Ideally we want tags on the ASG
  # itself as well (for Terraform metadata, cost allocation, etc.) Terraform 0.12 will make
  # this substantially easier by allowing for list comprehensions
  # See docs: https://www.terraform.io/docs/providers/aws/r/autoscaling_group.html#tag-and-tags
  # tags = "${merge(local.common_tags, map("Name", "${local.common_name_prefix}-zookeeper-asg"))}"
}
