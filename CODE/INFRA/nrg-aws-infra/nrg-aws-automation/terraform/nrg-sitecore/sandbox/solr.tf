####################
# Create Internal Application Load Balancer NRG Sitecore Solr Server
####################
resource "aws_alb" "nrg_sandbox_solr_lb" {
  name               = "${local.common_name_prefix}-solr-lb"
  internal           = true
  load_balancer_type = "application"
  security_groups    = [aws_security_group.sitecore_solr_sg.id]
  subnets            = slice(values(data.terraform_remote_state.nrg_sandbox_infrastructure_workspace.outputs.sitecore_app_subnets), 0, local.solr_autoscale_config.availability_zone_count)

  enable_deletion_protection = false

  tags = merge(
    local.common_tags,
    {
      Name           = "${local.common_name_prefix}-solr-lb"
      OWResourceName = "${local.ccoe_naming_standards.cloud_provider}-${local.common_name_prefix}-solr-lb"
    }
  )
}

####################
# Create Application Load Balancer Target Group for NRG Sitecore Solr Servers
####################
resource "aws_lb_target_group" "solr_tg" {
  name        = "${local.common_name_prefix}-solr-tg"
  port        = local.solr_security_group_map.solr.port
  protocol    = "HTTP"
  target_type = local.solr_autoscale_config.target_type
  vpc_id      = data.terraform_remote_state.nrg_sandbox_infrastructure_workspace.outputs.vpc_id

  tags = merge(
    local.common_tags,
    {
      Name           = "${local.common_name_prefix}-solr-tg"
      OWResourceName = "${local.ccoe_naming_standards.cloud_provider}-${local.common_name_prefix}-solr-tg"
    }
  )

  health_check {
    interval = local.solr_autoscale_config.health_check_interval
    path     = local.solr_autoscale_config.health_check_path
    port     = local.solr_security_group_map.solr.port
    protocol = "HTTP"
    matcher  = "200,302"
  }
}

####################
# Create Application Load Balancer HTTPS Listener for NRG Sitecore Solr Servers
####################
resource "aws_lb_listener" "solr_https_listener" {
  load_balancer_arn = aws_alb.nrg_sandbox_solr_lb.arn
  port              = local.solr_security_group_map.solr.port
  protocol          = "HTTPS"
  ssl_policy        = local.solr_autoscale_config.ssl_policy
  certificate_arn   = aws_acm_certificate_validation.nrg_sitecore_sandbox_solr_default_cert.certificate_arn

  default_action {
    type             = "forward"
    target_group_arn = aws_lb_target_group.solr_tg.arn
  }
}

####################
# Get reference to AMI
####################
data "aws_ami" "solr_ami_data" {
  owners = local.resolved_app_tier_ami_owners

  filter {
    name   = "image-id"
    values = [local.solr_autoscale_config.ami]
  }
}

####################
# Create Instance Profile
####################
resource "aws_iam_instance_profile" "solr" {
  name = "${local.common_name_prefix}-solr-instance-profile"
  role = module.sitecore_ec2_iam_role_sandbox.role_name
}

####################
# Create solr init script from Template File to pass to Cloud-Init to write file as part of user-data
####################
data "template_file" "sitecore_solr_config" {
  template = file("${path.module}/solr/solr.in.sh")
  vars = {
    ZK_HOST1 = local.zookeeper_autoscale_config.zookeeper1_ip_az1
    ZK_HOST2 = local.zookeeper_autoscale_config.zookeeper2_ip_az2
    ZK_HOST3 = local.zookeeper_autoscale_config.zookeeper3_ip_az3
  }
}

####################
# Create solr cloud-init script to be passed as user-data
####################
data "template_cloudinit_config" "sitecore_solr_init" {
  gzip          = false
  base64_encode = true

  # Write solr.in.sh to instance
  part {
    content_type = "text/cloud-config"
    content      = <<EOF
#cloud-config
write_files:
  - content: |
      ${base64encode(data.template_file.sitecore_solr_config.rendered)}
    encoding: b64
    owner: root:root
    path: /etc/default/solr.in.sh
    permissions: '0644'
EOF    
  }
  # Runn script to set solr hostname
  part {
    filename     = "set_solr_hostname.sh"
    content_type = "text/x-shellscript"
    content      = templatefile("${path.module}/solr/set_solr_hostname.sh", {})
  }
}

####################
# Create Launch Template for NRG Sitcore Solr servers
####################
resource "aws_launch_template" "nrg_sitecore_solr_asg_template" {
  name_prefix            = "${local.common_name_prefix}-solr-template"
  image_id               = local.solr_autoscale_config.ami
  instance_type          = local.solr_autoscale_config.instance_type
  key_name               = local.solr_autoscale_config.keypair_name
  vpc_security_group_ids = [aws_security_group.sitecore_solr_sg.id]

  block_device_mappings {
    device_name = data.aws_ami.solr_ami_data.root_device_name

    # Currently unable to look up the default volume size from the aws_ami data source, due to being in a nested set.
    # Refs:
    #  - https://github.com/terraform-providers/terraform-provider-aws/pull/2114
    #  - https://github.com/hashicorp/terraform/issues/19574
    ebs {
      volume_size = local.solr_autoscale_config.root_volume_size
      encrypted   = local.solr_autoscale_config.encrypt_ebs
      kms_key_id  = null
    }
  }

  iam_instance_profile {
    arn = aws_iam_instance_profile.solr.arn
  }

  monitoring {
    enabled = local.solr_autoscale_config.detailed_monitoring
  }

  # Set the User-Data & Cloud-Init
  user_data = data.template_cloudinit_config.sitecore_solr_init.rendered

  # The IAM Instance Profile must be created before we create AWS Launch Template
  depends_on = [
    aws_iam_instance_profile.solr
  ]

  tag_specifications {
    resource_type = "instance"
    tags = merge(
      local.common_tags,
      {
        Name           = "${local.common_name_prefix}-solr-instance"
        OWResourceName = "${local.ccoe_naming_standards.cloud_provider}-${local.common_name_prefix}-solr-instance"
      }
    )
  }

  tag_specifications {
    resource_type = "volume"
    tags = merge(
      local.common_tags,
      {
        Name           = "${local.common_name_prefix}-solr-volume"
        OWResourceName = "${local.ccoe_naming_standards.cloud_provider}-${local.common_name_prefix}-solr-volume"
      }
    )
  }
}

####################
# Create Auto Scaling Group for NRG Sitecore Solr servers
####################
resource "aws_autoscaling_group" "nrg_sitecore_solr_asg" {
  name_prefix         = "${local.common_name_prefix}-solr-asg"
  vpc_zone_identifier = slice(values(data.terraform_remote_state.nrg_sandbox_infrastructure_workspace.outputs.sitecore_solr_subnets), 0, local.solr_autoscale_config.availability_zone_count)
  desired_capacity    = local.solr_autoscale_config.desired_capacity
  max_size            = local.solr_autoscale_config.max_size
  min_size            = local.solr_autoscale_config.min_size
  health_check_type   = local.solr_autoscale_config.asg_health_check_type
  target_group_arns   = [aws_lb_target_group.solr_tg.arn]

  launch_template {
    id      = aws_launch_template.nrg_sitecore_solr_asg_template.id
    version = aws_launch_template.nrg_sitecore_solr_asg_template.latest_version
  }

  # TODO: aws_autoscaling_group requires an array of maps (one element for each tag) 
  # so it is incompatible with the map-based tags we use elsewhere. Skipping this for
  # now to avoid the substantial complexity of trying to compose this array.
  # Because we are using launch templates, the instances/volumes deployed will still 
  # have tags propagated to them, so it's minimal impact. Ideally we want tags on the ASG
  # itself as well (for Terraform metadata, cost allocation, etc.) Terraform 0.12 will make
  # this substantially easier by allowing for list comprehensions
  # See docs: https://www.terraform.io/docs/providers/aws/r/autoscaling_group.html#tag-and-tags
  # tags = "${merge(local.common_tags, map("Name", "${local.common_name_prefix}-solr-asg"))}"
}

####################
# Create AWS Certificate Manager for NRG Sitecore Project - Solr
####################
resource "aws_acm_certificate" "nrg_sitecore_sandbox_solr_default_cert" {
  domain_name       = "${local.sitecore_solr_domain}.${local.zone_prefix}.${local.root_domain}"
  validation_method = "DNS"

  tags = merge(
    local.common_tags,
    {
      Name           = "${local.common_name_prefix}-nrg-sitecore-solr-cert"
      OWResourceName = "${local.ccoe_naming_standards.cloud_provider}-${local.common_name_prefix}-nrg-sitecore-solr-cert"
    }
  )

  lifecycle {
    create_before_destroy = true
  }
}

####################
# Create AWS Certificate Validation for NRG Sitecore Project - Solr
####################
resource "aws_acm_certificate_validation" "nrg_sitecore_sandbox_solr_default_cert" {
  certificate_arn = aws_acm_certificate.nrg_sitecore_sandbox_solr_default_cert.arn

  timeouts {
    create = "5m"
  }
}

####################
# Create AWS Route 53 Zone Record for Sitecore Solr
####################
resource "aws_route53_record" "nrg_sitecore_solr_sandbox" {
  zone_id         = data.terraform_remote_state.nrg_shared_network_infrastructure_workspace.outputs.nrg_sandbox_private_zone_id
  name            = "sitecore-solr"
  type            = "A"
  allow_overwrite = true

  alias {
    name                   = aws_alb.nrg_sandbox_solr_lb.dns_name
    zone_id                = aws_alb.nrg_sandbox_solr_lb.zone_id
    evaluate_target_health = true
  }
}
