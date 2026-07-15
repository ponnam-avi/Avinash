####################
# Create Internal Application Load Balancer NRG Sitecore Content Management Server
####################
resource "aws_alb" "nrg_sandbox_content_mgmt_lb" {
  name               = "${local.common_name_prefix}-cms-lb"
  internal           = true
  load_balancer_type = "application"
  security_groups    = [aws_security_group.sitecore_app_alb_sg.id]
  subnets            = slice(values(data.terraform_remote_state.nrg_sandbox_infrastructure_workspace.outputs.sitecore_app_subnets), 0, local.sitecore_content_mgmt_autoscale_config.availability_zone_count)

  enable_deletion_protection = false

  tags = merge(
    local.common_tags,
    {
      Name           = "${local.common_name_prefix}-cms-lb"
      OWResourceName = "${local.ccoe_naming_standards.cloud_provider}-${local.common_name_prefix}-cms-lb"
    }
  )
}

####################
# Create Application Load Balancer Target Group for NRG Sitecore Content Management Server
####################
resource "aws_lb_target_group" "content_mgmt_tg" {
  name        = "${local.common_name_prefix}-cms-tg"
  port        = local.sitecore_content_mgmt_autoscale_config.web_port_https
  protocol    = "HTTPS"
  target_type = local.sitecore_content_mgmt_autoscale_config.target_type
  vpc_id      = data.terraform_remote_state.nrg_sandbox_infrastructure_workspace.outputs.vpc_id

  tags = merge(
    local.common_tags,
    {
      Name           = "${local.common_name_prefix}-cms-tg"
      OWResourceName = "${local.ccoe_naming_standards.cloud_provider}-${local.common_name_prefix}-cms-tg"
    }
  )

  health_check {
    interval = local.sitecore_content_mgmt_autoscale_config.health_check_interval
    path     = local.sitecore_content_mgmt_autoscale_config.health_check_path
    port     = local.sitecore_content_mgmt_autoscale_config.web_port_http
    protocol = "HTTP"
  }
}

####################
# Create Application Load Balancer HTTP Listener for NRG Sitecore Content Management Server
####################
resource "aws_lb_listener" "content_mgmt_http_listener" {
  load_balancer_arn = aws_alb.nrg_sandbox_content_mgmt_lb.arn
  port              = local.sitecore_content_mgmt_autoscale_config.web_port_http
  protocol          = "HTTP"

  default_action {
    type = "redirect"

    redirect {
      port        = local.sitecore_content_mgmt_autoscale_config.web_port_https
      protocol    = "HTTPS"
      status_code = "HTTP_301"
    }
  }
}

####################
# Create Application Load Balancer HTTPS Listener for NRG Sitecore Content Management Server
####################
resource "aws_lb_listener" "content_mgmt_https_listener" {
  load_balancer_arn = aws_alb.nrg_sandbox_content_mgmt_lb.arn
  port              = local.sitecore_content_mgmt_autoscale_config.web_port_https
  protocol          = "HTTPS"
  ssl_policy        = local.sitecore_content_mgmt_autoscale_config.ssl_policy
  certificate_arn   = aws_acm_certificate_validation.nrg_sitecore_content_mgmt_sandbox_cert_arn.certificate_arn

  default_action {
    type             = "forward"
    target_group_arn = aws_lb_target_group.content_mgmt_tg.arn
  }
}

####################
# Attach certificate for Sitecore Identity Server to ALB
####################
resource "aws_lb_listener_certificate" "nrg_sitecore_identity" {
  listener_arn    = aws_lb_listener.content_mgmt_https_listener.arn
  certificate_arn = aws_acm_certificate_validation.nrg_sitecore_identity_sandbox_cert_arn.certificate_arn
}

####################
# Create Application Load Balancer HTTPS Listener Rule for NRG Sitecore Internal Sites
####################
resource "aws_lb_listener_rule" "nrg_sitecore_internal_sites" {
  listener_arn = aws_lb_listener.content_mgmt_https_listener.arn
  priority     = 1

  action {
    type             = "forward"
    target_group_arn = aws_lb_target_group.content_delivery_internal_sites_tg.arn
  }

  condition {
    host_header {
      values = formatlist("%s.${local.zone_prefix}.${local.root_domain}", local.sitecore_internal_domains)
    }
  }
}

####################
# Get reference to AMI
####################
data "aws_ami" "content_mgmt_ami_data" {
  owners = local.resolved_app_tier_ami_owners

  filter {
    name   = "image-id"
    values = [local.sitecore_content_mgmt_autoscale_config.ami]
  }
}

####################
# Create User-Data Template File for NRG Sitecore Content Management Server
####################
data "template_file" "sitecore_cm_userdata" {
  template = file("${path.module}/scripts/content-mgmt-user-data-script-with-fsx.ps1")
  vars = {
    AD_DOMAIN                     = data.terraform_remote_state.nrg_shared_wintel_workspace.outputs.nrg_active_directory.domain_name
    AD_DOMAIN_SHORTNAME           = data.terraform_remote_state.nrg_shared_wintel_workspace.outputs.nrg_active_directory.domain_shortname
    OU_PATH                       = data.terraform_remote_state.nrg_shared_wintel_workspace.outputs.nrg_active_directory.organizational_unit_distinguished_name
    AWS_SECRET_AD_SERVICE_ACCOUNT = data.terraform_remote_state.nrg_shared_wintel_workspace.outputs.nrg_aws_ad_service_account_secret_arn
    HOSTNAME                      = local.sitecore_content_mgmt_autoscale_config.hostname
    FSX_DNS_NAME                  = aws_fsx_windows_file_system.sitecore_fileshare.dns_name
    WSUS_AD_GROUP                 = local.active_directory.wsus_ad_group
    LAPS_AD_GROUP                 = local.active_directory.laps_ad_group
  }
}

####################
# Create NIC to assign to Sitecore Content Management server in AZ1
####################
resource "aws_network_interface" "nrg_sitecore_cm1" {
  # Return subnet ID for us-east-1a from list
  subnet_id       = element(values(data.terraform_remote_state.nrg_sandbox_infrastructure_workspace.outputs.sitecore_app_subnets), 0)
  private_ips     = [local.sitecore_content_mgmt_autoscale_config.cm1_ip_az1]
  security_groups = [aws_security_group.sitecore_app_sg.id]

  tags = merge(
    local.common_tags,
    {
      Name           = "${local.common_name_prefix}-content-mgmt-eni-az1"
      OWResourceName = "${local.ccoe_naming_standards.cloud_provider}-${local.common_name_prefix}-content-mgmt-eni-az1"
    }
  )
}

####################
# Create Launch Template for NRG Sitecore Project Content Management servers
####################
resource "aws_launch_template" "nrg_sitecore_content_mgmt_asg_template" {
  name_prefix   = "${local.common_name_prefix}-content-mgmt-template"
  image_id      = local.sitecore_content_mgmt_autoscale_config.ami
  instance_type = local.sitecore_content_mgmt_autoscale_config.instance_type
  key_name      = local.sitecore_content_mgmt_autoscale_config.keypair_name

  block_device_mappings {
    device_name = data.aws_ami.content_mgmt_ami_data.root_device_name

    # Currently unable to look up the default volume size from the aws_ami data source, due to being in a nested set.
    # Refs:
    #  - https://github.com/terraform-providers/terraform-provider-aws/pull/2114
    #  - https://github.com/hashicorp/terraform/issues/19574
    ebs {
      volume_size = local.sitecore_content_mgmt_autoscale_config.root_volume_size
      encrypted   = local.sitecore_content_mgmt_autoscale_config.encrypt_ebs
      kms_key_id  = null
    }
  }

  iam_instance_profile {
    arn = aws_iam_instance_profile.sitecore_app.arn
  }

  monitoring {
    enabled = local.sitecore_content_mgmt_autoscale_config.detailed_monitoring
  }

  network_interfaces {
    device_index         = 0
    network_interface_id = aws_network_interface.nrg_sitecore_cm1.id
  }

  user_data = base64encode(data.template_file.sitecore_cm_userdata.rendered)

  tag_specifications {
    resource_type = "instance"
    tags = merge(
      local.common_tags,
      {
        Name           = "${local.common_name_prefix}-content-mgmt-instance"
        OWResourceName = "${local.ccoe_naming_standards.cloud_provider}-${local.common_name_prefix}-content-mgmt-instance"
      }
    )
  }

  tag_specifications {
    resource_type = "volume"
    tags = merge(
      local.common_tags,
      {
        Name           = "${local.common_name_prefix}-content-mgmt-volume"
        OWResourceName = "${local.ccoe_naming_standards.cloud_provider}-${local.common_name_prefix}-content-mgmt-volume"
      }
    )
  }
}

####################
# Create Auto Scaling Group for NRG Sitecore Project Content Management servers
####################
resource "aws_autoscaling_group" "nrg_sitecore_content_mgmt_asg" {
  name_prefix        = "${local.common_name_prefix}-content-mgmt-asg"
  availability_zones = ["us-east-1a"]
  desired_capacity   = local.sitecore_content_mgmt_autoscale_config.instance_count
  max_size           = local.sitecore_content_mgmt_autoscale_config.max_size
  min_size           = local.sitecore_content_mgmt_autoscale_config.instance_count
  health_check_type  = local.sitecore_content_mgmt_autoscale_config.asg_health_check_type
  target_group_arns  = [aws_lb_target_group.content_mgmt_tg.arn]

  launch_template {
    id      = aws_launch_template.nrg_sitecore_content_mgmt_asg_template.id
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

####################
# Create AWS Certificate Manager for NRG Sitecore Project Content Management Server
####################
resource "aws_acm_certificate" "nrg_sitecore_content_mgmt_sandbox_cert" {
  domain_name       = "${local.project}-cms.${local.zone_prefix}.${local.root_domain}"
  validation_method = "DNS"

  tags = merge(
    local.common_tags,
    {
      Name           = "${local.common_name_prefix}-nrg-sitecore-cms-cert"
      OWResourceName = "${local.ccoe_naming_standards.cloud_provider}-${local.common_name_prefix}-nrg-sitecore-cms-cert"
    }
  )

  lifecycle {
    create_before_destroy = true
  }
}

####################
# Create AWS Certificate Validation for NRG Sitecore Project Content Management Server
####################
resource "aws_acm_certificate_validation" "nrg_sitecore_content_mgmt_sandbox_cert_arn" {
  certificate_arn = aws_acm_certificate.nrg_sitecore_content_mgmt_sandbox_cert.arn

  timeouts {
    create = "5m"
  }
}

####################
# Create AWS Certificate Manager for NRG Sitecore Managed Internal Private Sites
####################
resource "aws_acm_certificate" "nrg_sitecore_sandbox_internal_sites" {
  for_each = toset(local.sitecore_internal_domains)

  domain_name       = "${each.key}.${local.zone_prefix}.${local.root_domain}"
  validation_method = "DNS"

  tags = merge(
    local.common_tags,
    {
      Name           = "${local.common_name_prefix}-nrg-sitecore-${each.key}-cert"
      OWResourceName = "${local.ccoe_naming_standards.cloud_provider}-${local.common_name_prefix}-nrg-sitecore-${each.key}-cert"
    }
  )

  lifecycle {
    create_before_destroy = true
  }
}

####################
# Create AWS Certificate Validation for NRG Sitecore Managed Internal Private Sites
####################
resource "aws_acm_certificate_validation" "nrg_sitecore_sandbox_internal_sites" {
  for_each = toset(local.sitecore_internal_domains)

  certificate_arn = aws_acm_certificate.nrg_sitecore_sandbox_internal_sites[each.key].arn

  timeouts {
    create = "5m"
  }
}

####################
# Attach each Sitcore Internal/Private Sites Domain certificates to Internal ALB
####################
resource "aws_lb_listener_certificate" "internal_sites_https_listener" {
  for_each = toset(local.sitecore_internal_domains)

  listener_arn    = aws_lb_listener.content_mgmt_https_listener.arn
  certificate_arn = aws_acm_certificate.nrg_sitecore_sandbox_internal_sites[each.key].arn
}

####################
# Create AWS Certificate Manager for NRG Sitecore Project Identity Server
####################
resource "aws_acm_certificate" "nrg_sitecore_identity_sandbox_cert" {
  domain_name       = "${local.project}-identity.${local.zone_prefix}.${local.root_domain}"
  validation_method = "DNS"

  tags = merge(
    local.common_tags,
    {
      Name           = "${local.common_name_prefix}-nrg-sitecore-identity-cert"
      OWResourceName = "${local.ccoe_naming_standards.cloud_provider}-${local.common_name_prefix}-nrg-sitecore-identity-cert"
    }
  )

  lifecycle {
    create_before_destroy = true
  }
}

####################
# Create AWS Certificate Validation for NRG Sitecore Project Identity Server
####################
resource "aws_acm_certificate_validation" "nrg_sitecore_identity_sandbox_cert_arn" {
  certificate_arn = aws_acm_certificate.nrg_sitecore_identity_sandbox_cert.arn

  timeouts {
    create = "5m"
  }
}

####################
# Create AWS Route 53 Zone Record for Sitecore CMS
####################
resource "aws_route53_record" "nrg_sitecore_content_mgmt_sandbox" {
  zone_id         = data.terraform_remote_state.nrg_shared_network_infrastructure_workspace.outputs.nrg_sandbox_private_zone_id
  name            = "sitecore-cms"
  type            = "A"
  allow_overwrite = true

  alias {
    name                   = aws_alb.nrg_sandbox_content_mgmt_lb.dns_name
    zone_id                = aws_alb.nrg_sandbox_content_mgmt_lb.zone_id
    evaluate_target_health = true
  }
}

####################
# Create AWS Route 53 Zone Record for Sitecore Managed Private/Internal Sites
####################
resource "aws_route53_record" "nrg_sitecore_sandbox_internal_sites" {
  for_each = toset(local.sitecore_internal_domains)

  zone_id         = data.terraform_remote_state.nrg_shared_network_infrastructure_workspace.outputs.nrg_sandbox_private_zone_id
  name            = each.key
  type            = "A"
  allow_overwrite = true

  alias {
    name                   = aws_alb.nrg_sandbox_content_mgmt_lb.dns_name
    zone_id                = aws_alb.nrg_sandbox_content_mgmt_lb.zone_id
    evaluate_target_health = true
  }
}

####################
# Create AWS Route 53 Zone Record for Sitecore Identity
####################
resource "aws_route53_record" "nrg_sitecore_identity_sandbox" {
  zone_id         = data.terraform_remote_state.nrg_shared_network_infrastructure_workspace.outputs.nrg_sandbox_private_zone_id
  name            = "sitecore-identity"
  type            = "A"
  allow_overwrite = true

  alias {
    name                   = aws_alb.nrg_sandbox_content_mgmt_lb.dns_name
    zone_id                = aws_alb.nrg_sandbox_content_mgmt_lb.zone_id
    evaluate_target_health = true
  }
}
