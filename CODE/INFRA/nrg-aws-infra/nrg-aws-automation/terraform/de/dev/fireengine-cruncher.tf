####################
# Create Application Load Balancer Fireengine Cruncher
####################
/*resource "aws_alb" "fireengine_cruncher_lb" {
  name               = "${local.common_name_prefix}-fe-cruncher-lb"
  internal           = true
  load_balancer_type = "application"
  security_groups    = [aws_security_group.fireengine_app_alb_sg.id]
  subnets            = slice(values(data.terraform_remote_state.infrastructure_de.outputs.alb_subnets), 0, local.fireengine_cruncher.autoscale_config.availability_zone_count)

  enable_deletion_protection = true

  tags = merge(
    local.common_tags,
    {
      Name           = "${local.common_name_prefix}-fireengine-cruncher-lb"
      OWResourceName = "${local.ccoe_naming_standards.cloud_provider}-${local.common_name_prefix}-fireengine-cruncher-lb"
    }
  )
}*/

####################
# Create Application Load Balancer Target Group Fireengine Cruncher 
####################
/*resource "aws_lb_target_group" "fireengine_cruncher_tg" {
  name                 = "${local.common_name_prefix}-fe-cruncher-tg"
  deregistration_delay = local.fireengine_cruncher.autoscale_config.deregistration_delay
  port                 = local.fireengine_cruncher.autoscale_config.web_port_http
  protocol             = "HTTP"
  target_type          = local.fireengine_cruncher.autoscale_config.target_type
  vpc_id               = data.aws_vpc.de_vpc.id

  tags = merge(
    local.common_tags,
    {
      Name           = "${local.common_name_prefix}-fireengine-cruncher-tg"
      OWResourceName = "${local.ccoe_naming_standards.cloud_provider}-${local.common_name_prefix}-fireengine-cruncher-tg"
    }
  )

  health_check {
    interval = local.fireengine_cruncher.autoscale_config.health_check_interval
    path     = local.fireengine_cruncher.autoscale_config.health_check_path
    port     = local.fireengine_cruncher.autoscale_config.web_port_http
    protocol = "HTTP"
  }
}*/
####################
# Get reference to AMI
####################
data "aws_ami" "fireengine_cruncher_ami_data" {
  owners = local.resolved_fireengine_ami_owners

  filter {
    name   = "image-id"
    values = [local.fireengine_cruncher.autoscale_config.ami]
  }
}

####################
# Create Launch Template for Fireengine Cruncher Servers in AZ1
####################
resource "aws_launch_template" "fireengine_cruncher_template" {
  name                   = "${local.common_name_prefix}-fireengine-cruncher"
  image_id               = local.fireengine_cruncher.autoscale_config.ami
  instance_type          = local.fireengine_cruncher.autoscale_config.instance_type
  vpc_security_group_ids = [aws_security_group.fireengine_app_sg.id]
  key_name               = local.fireengine_cruncher.autoscale_config.keypair_name

  block_device_mappings {
    device_name = data.aws_ami.fireengine_cruncher_ami_data.root_device_name
     
    ebs {
      volume_size = local.fireengine_cruncher.autoscale_config.root_volume_size
      encrypted   = local.fireengine_cruncher.autoscale_config.encrypt_ebs
      kms_key_id  = null
    }
  }

  iam_instance_profile {
    arn = aws_iam_instance_profile.fireengine_app.arn
  }

  monitoring {
    enabled = local.fireengine_cruncher.autoscale_config.detailed_monitoring
  }

  # Set the User-Data & Cloud-Init
  user_data = data.template_cloudinit_config.rhel9_fireengine_cruncher_image_init.rendered 

  tag_specifications {
    resource_type = "instance"
    tags = merge(local.common_tags, {
      Name = "${local.common_name_prefix}-fireengine-cruncher-instance"
    })
  }

  tag_specifications {
    resource_type = "volume"
    tags = merge(local.common_tags, {
      Name = "${local.common_name_prefix}-fireengine-cruncher-volume"
    })
  }
}

####################
# Create Auto Scaling Group for Fireengine Cruncher servers in AZ1
####################
resource "aws_autoscaling_group" "fireengine_cruncher_asg" {
  name = "${local.common_name_prefix}-fireengine-cruncher-asg"
  vpc_zone_identifier = slice(values(data.terraform_remote_state.infrastructure_de.outputs.app_subnets), 0, 1)
  desired_capacity   = local.fireengine_cruncher.autoscale_config.desired_capacity
  max_size           = local.fireengine_cruncher.autoscale_config.max_size
  min_size           = local.fireengine_cruncher.autoscale_config.min_size
  health_check_type  = local.fireengine_cruncher.autoscale_config.asg_health_check_type
  launch_template {
    id      = aws_launch_template.fireengine_cruncher_template.id
    version = "$Latest"
  }
}

####################
# Create fireengine cruncher cloud-init script to be passed as user-data in AZ2
#
# Note: The executable scripts are executed in alphabetical order so when writing scripts in cloud-init, preface filename
#       with number to force sort order for execution
####################
data "template_cloudinit_config" "rhel9_fireengine_cruncher_image_init" {
  gzip          = true
  base64_encode = true

  part {
    content_type = "text/cloud-config"
    content = <<EOF
#cloud-config

package_update: true
package_upgrade: true

packages:
  - logrotate
  
runcmd:
  - mkdir -p /var/log/fireengine
  - chown webops:webops /var/log/fireengine
  - update-ca-trust extract
EOF
  }

  part {
    filename     = "1.download_fireengine_cruncher_resources.sh"
    content_type = "text/x-shellscript"
    content = templatefile("${path.module}/scripts/download_fireengine_cruncher_resources.sh.tftpl", {
      logs_directory   = local.logs_directory
      s3_bucket = module.de_application.s3_sam_bucket_id
      s3_prefix = local.s3_fireengine_config_path
      FEEnvironment = local.FEEnvironment
      CIEnvironment = local.CIEnvironment
      log_file  = "1.download_fireengine_cruncher_resources.log"
    })
  }
   # Run script to install Dynatrace OneAgent
  part {
   filename     = "2.install_dynatrace_one_agent.sh"
   content_type = "text/x-shellscript"
   content = templatefile("${path.module}/scripts/install_dynatrace_one_agent.sh.tftpl",
    {
      network_zone        = local.fireengine_cruncher.dynatrace_oneagent_config.network_zone
      host_group          = local.fireengine_cruncher.dynatrace_oneagent_config.host_group
      installation_script = local.fireengine_cruncher.dynatrace_oneagent_config.installation_script
      api_token           = local.fireengine_cruncher.dynatrace_oneagent_config.api_token
      dt_ca_cert_url      = local.fireengine_cruncher.dynatrace_oneagent_config.dt_ca_cert_url
      download_dir        = local.download_directory
      logs_directory      = local.logs_directory
    })
  }
}