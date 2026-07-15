####################
# Create Application Load Balancer NRG Sitecore Content Delivery Server - Public Sites
####################
resource "aws_alb" "nrg_dev_content_delivery_external_sites_lb" {
  name               = "${local.common_name_prefix}-cd-ext-lb"
  internal           = false
  load_balancer_type = "application"
  security_groups    = [aws_security_group.sitecore_dmz_sg.id]
  subnets            = slice(values(data.terraform_remote_state.nrg_dev_infrastructure_workspace.outputs.sitecore_dmz_subnets), 0, local.sitecore_content_delivery_autoscale_config.availability_zone_count)

  enable_deletion_protection = true

  tags = merge(
    local.common_tags,
    {
      Name           = "${local.common_name_prefix}-content-delivery-ext-lb"
      OWResourceName = "${local.ccoe_naming_standards.cloud_provider}-${local.common_name_prefix}-content-delivery-lb"
    }
  )
}

####################
# Create Application Load Balancer NRG Sitecore Content Delivery Server - Internal Sites
####################
resource "aws_alb" "nrg_dev_content_delivery_internal_sites_lb" {
  name               = "${local.common_name_prefix}-cd-int-lb"
  internal           = true
  load_balancer_type = "application"
  security_groups    = [aws_security_group.sitecore_app_alb_sg.id]
  subnets            = slice(values(data.terraform_remote_state.nrg_dev_infrastructure_workspace.outputs.sitecore_app_subnets), 0, local.sitecore_content_delivery_autoscale_config.availability_zone_count)

  enable_deletion_protection = true

  tags = merge(
    local.common_tags,
    {
      Name           = "${local.common_name_prefix}-content-delivery-int-lb"
      OWResourceName = "${local.ccoe_naming_standards.cloud_provider}-${local.common_name_prefix}-content-delivery-int-lb"
    }
  )
}

####################
# Create Application Load Balancer Target Group for NRG Sitecore Content Delivery Server - Public Sites
####################
resource "aws_lb_target_group" "content_delivery_tg" {
  name        = "${local.common_name_prefix}-cd-tg"
  port        = local.sitecore_content_delivery_autoscale_config.web_port_https
  protocol    = "HTTPS"
  target_type = local.sitecore_content_delivery_autoscale_config.target_type
  vpc_id      = data.terraform_remote_state.nrg_dev_infrastructure_workspace.outputs.vpc_id

  tags = merge(
    local.common_tags,
    {
      Name           = "${local.common_name_prefix}-content-delivery-tg"
      OWResourceName = "${local.ccoe_naming_standards.cloud_provider}-${local.common_name_prefix}-content-delivery-tg"
    }
  )

  health_check {
    interval = local.sitecore_content_delivery_autoscale_config.health_check_interval
    path     = local.sitecore_content_delivery_autoscale_config.health_check_path
    port     = local.sitecore_content_delivery_autoscale_config.web_port_http
    protocol = "HTTP"
  }
}

####################
# Create Application Load Balancer Target Group for NRG Sitecore Content Delivery Server - Internal Sites
####################
resource "aws_lb_target_group" "content_delivery_internal_sites_tg" {
  name        = "${local.common_name_prefix}-int-tg"
  port        = local.sitecore_content_delivery_autoscale_config.web_port_https
  protocol    = "HTTPS"
  target_type = local.sitecore_content_delivery_autoscale_config.target_type
  vpc_id      = data.terraform_remote_state.nrg_dev_infrastructure_workspace.outputs.vpc_id

  tags = merge(
    local.common_tags,
    {
      Name           = "${local.common_name_prefix}-content-delivery-int-sites-tg"
      OWResourceName = "${local.ccoe_naming_standards.cloud_provider}-${local.common_name_prefix}-content-delivery-int-sites-tg"
    }
  )

  health_check {
    interval = local.sitecore_content_delivery_autoscale_config.health_check_interval
    path     = local.sitecore_content_delivery_autoscale_config.health_check_path
    port     = local.sitecore_content_delivery_autoscale_config.web_port_http
    protocol = "HTTP"
  }
}

####################
# Create Application Load Balancer HTTP Listener for NRG Sitecore Content Delivery Server - Public Sites
####################
resource "aws_lb_listener" "content_delivery_http_listener" {
  load_balancer_arn = aws_alb.nrg_dev_content_delivery_external_sites_lb.arn
  port              = local.sitecore_content_delivery_autoscale_config.web_port_http
  protocol          = "HTTP"

  default_action {
    type = "redirect"

    redirect {
      port        = local.sitecore_content_delivery_autoscale_config.web_port_https
      protocol    = "HTTPS"
      status_code = "HTTP_301"
    }
  }
}

####################
# Create Application Load Balancer HTTP Listener for NRG Sitecore Content Delivery Server - Internal Sites
####################
resource "aws_lb_listener" "content_delivery_http_listener_int_sites" {
  load_balancer_arn = aws_alb.nrg_dev_content_delivery_internal_sites_lb.arn
  port              = local.sitecore_content_delivery_autoscale_config.web_port_http
  protocol          = "HTTP"

  default_action {
    type = "redirect"

    redirect {
      port        = local.sitecore_content_delivery_autoscale_config.web_port_https
      protocol    = "HTTPS"
      status_code = "HTTP_301"
    }
  }
}

####################
# Create Application Load Balancer HTTPS Listener for NRG Sitecore Content Delivery Server - Public Sites
####################
resource "aws_lb_listener" "content_delivery_https_listener" {
  load_balancer_arn = aws_alb.nrg_dev_content_delivery_external_sites_lb.arn
  port              = local.sitecore_content_delivery_autoscale_config.web_port_https
  protocol          = "HTTPS"
  ssl_policy        = local.sitecore_content_delivery_autoscale_config.ssl_policy
  certificate_arn   = aws_acm_certificate_validation.nrg_sitecore_dev_cd_cert.certificate_arn

  default_action {
    type             = "forward"
    target_group_arn = aws_lb_target_group.content_delivery_tg.arn
  }
}

####################
# Create Application Load Balancer HTTPS Listener for NRG Sitecore Content Delivery Server - Internal Sites
####################
resource "aws_lb_listener" "content_delivery_https_listener_int_sites" {
  load_balancer_arn = aws_alb.nrg_dev_content_delivery_internal_sites_lb.arn
  port              = local.sitecore_content_delivery_autoscale_config.web_port_https
  protocol          = "HTTPS"
  ssl_policy        = local.sitecore_content_delivery_autoscale_config.ssl_policy
  # Attach certificate to Sitecore CMS ALB for mod.nrgenergy.com since must define SSL cert for HTTPS listener
  certificate_arn = aws_acm_certificate.nrg_sitecore_mod_nrgenergy_com_cert.arn

  default_action {
    type             = "forward"
    target_group_arn = aws_lb_target_group.content_delivery_internal_sites_tg.arn
  }
}

####################
# Attach certificate to Sitecore CD Internal ALB for dev-brandguide.nrg.com 
####################
resource "aws_lb_listener_certificate" "nrg_sitecore_brandguide_nrg_com_cert" {
  listener_arn    = aws_lb_listener.content_delivery_https_listener_int_sites.arn
  certificate_arn = aws_acm_certificate.nrg_sitecore_brandguide_nrg_com_cert.arn
}

####################
# Attach certificate to Sitecore CD Internal ALB for dev-brand.greenmountain.com 
####################
resource "aws_lb_listener_certificate" "nrg_sitecore_brand_greenmountain_com_cert" {
  listener_arn    = aws_lb_listener.content_delivery_https_listener_int_sites.arn
  certificate_arn = aws_acm_certificate.nrg_sitecore_brand_greenmountain_com_cert.arn
}

####################
# Attach certificate to Sitecore CD Internal ALB for Sitcore Internal/Private Domains
####################
resource "aws_lb_listener_certificate" "internal_sites_https_listener" {
  for_each = toset(local.sitecore_internal_domains)

  listener_arn    = aws_lb_listener.content_delivery_https_listener_int_sites.arn
  certificate_arn = aws_acm_certificate.nrg_sitecore_dev_internal_sites[each.key].arn
}

####################
# Get reference to AMI
####################
data "aws_ami" "content_delivery_ami_data" {
  owners = local.resolved_app_tier_ami_owners

  filter {
    name   = "image-id"
    values = [local.sitecore_content_delivery_autoscale_config.ami]
  }
}

####################
# Create Instance Profile
####################
resource "aws_iam_instance_profile" "sitecore_app" {
  name = "${local.common_name_prefix}-instance-profile"
  role = module.sitecore_ec2_iam_role_dev.role_name
}

####################
# Create User-Data Template File for NRG Sitecore Content Delivery Server
####################
data "template_file" "sitecore_cd_userdata" {
  template = file("${path.module}/scripts/content-delivery-user-data-script-with-fsx.ps1")
  vars = {
    AD_DOMAIN                     = data.terraform_remote_state.nrg_shared_wintel_workspace.outputs.nrg_active_directory.domain_name
    AD_DOMAIN_SHORTNAME           = data.terraform_remote_state.nrg_shared_wintel_workspace.outputs.nrg_active_directory.domain_shortname
    OU_PATH                       = data.terraform_remote_state.nrg_shared_wintel_workspace.outputs.nrg_active_directory.organizational_unit_distinguished_name
    AWS_SECRET_AD_SERVICE_ACCOUNT = data.terraform_remote_state.nrg_shared_wintel_workspace.outputs.nrg_aws_ad_service_account_secret_arn
    HOSTNAME                      = local.sitecore_content_delivery_autoscale_config.hostname_prefix
    WSUS_AD_GROUP                 = data.terraform_remote_state.nrg_shared_wintel_workspace.outputs.nrg_active_directory.wsus_ad_group
    LAPS_AD_GROUP                 = data.terraform_remote_state.nrg_shared_wintel_workspace.outputs.nrg_active_directory.laps_ad_group
  }
}

####################
# Create Launch Template for NRG Sitecore Project Content Delivery servers
####################
resource "aws_launch_template" "nrg_sitecore_content_delivery_asg_template" {
  name_prefix            = "${local.common_name_prefix}-content-delivery-template"
  image_id               = local.sitecore_content_delivery_autoscale_config.ami
  instance_type          = local.sitecore_content_delivery_autoscale_config.instance_type
  vpc_security_group_ids = [aws_security_group.sitecore_app_sg.id]
  key_name               = local.sitecore_content_delivery_autoscale_config.keypair_name

  block_device_mappings {
    device_name = data.aws_ami.content_delivery_ami_data.root_device_name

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

  user_data = base64encode(data.template_file.sitecore_cd_userdata.rendered)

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

####################
# Create Auto Scaling Group for NRG Sitecore Project Content Delivery servers
####################
resource "aws_autoscaling_group" "nrg_sitecore_content_delivery_asg" {
  name_prefix         = "${local.common_name_prefix}-content-delivery-asg"
  vpc_zone_identifier = slice(values(data.terraform_remote_state.nrg_dev_infrastructure_workspace.outputs.sitecore_app_subnets), 0, local.sitecore_content_delivery_autoscale_config.availability_zone_count)
  desired_capacity    = local.sitecore_content_delivery_autoscale_config.instance_count
  max_size            = local.sitecore_content_delivery_autoscale_config.max_size
  min_size            = local.sitecore_content_delivery_autoscale_config.instance_count
  health_check_type   = local.sitecore_content_delivery_autoscale_config.asg_health_check_type
  target_group_arns = [
    aws_lb_target_group.content_delivery_tg.arn,
    aws_lb_target_group.content_delivery_internal_sites_tg.arn
  ]

  launch_template {
    id      = aws_launch_template.nrg_sitecore_content_delivery_asg_template.id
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
# Create AWS Certificate Manager for NRG Sitecore Project Content Delivery server
####################
resource "aws_acm_certificate" "nrg_sitecore_dev_cd_cert" {
  domain_name       = "${local.project}-cd.${local.zone_prefix}.${local.root_domain}"
  validation_method = "DNS"

  tags = merge(
    local.common_tags,
    {
      Name           = "${local.common_name_prefix}-nrg-sitecore-cd-cert"
      OWResourceName = "${local.ccoe_naming_standards.cloud_provider}-${local.common_name_prefix}-nrg-sitecore-cd-cert"
    }
  )

  lifecycle {
    create_before_destroy = true
  }
}

####################
# Create AWS Certificate Validation for NRG Sitecore Project Content Delivery server
####################
resource "aws_acm_certificate_validation" "nrg_sitecore_dev_cd_cert" {
  certificate_arn = aws_acm_certificate.nrg_sitecore_dev_cd_cert.arn

  timeouts {
    create = "5m"
  }
}

####################
# Create AWS Certificate Manager for NRG Sitecore Managed WWW Public Sites
####################
resource "aws_acm_certificate" "nrg_sitecore_dev_public_sites" {
  for_each = toset(local.sitecore_public_domains)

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
# Create AWS Certificate Validation for NRG Sitecore Managed WWW Public Sites
####################
resource "aws_acm_certificate_validation" "nrg_sitecore_dev_public_sites" {
  for_each = toset(local.sitecore_public_domains)

  certificate_arn = aws_acm_certificate.nrg_sitecore_dev_public_sites[each.key].arn

  timeouts {
    create = "5m"
  }
}

####################
# Attach certificate to Sitecore CD External ALB for WWW Public Sites 
####################
resource "aws_lb_listener_certificate" "web_https_listener" {
  for_each = toset(local.sitecore_public_domains)

  listener_arn    = aws_lb_listener.content_delivery_https_listener.arn
  certificate_arn = aws_acm_certificate.nrg_sitecore_dev_public_sites[each.key].arn
}

####################
# Create AWS Route 53 Zone Record for Sitecore WWW Default Site
####################
resource "aws_route53_record" "nrg_sitecore_dev_default_www" {
  zone_id         = data.terraform_remote_state.nrg_shared_network_infrastructure_workspace.outputs.nrg_dev_private_zone_id
  name            = "${local.project}-cd.${local.zone_prefix}.${local.root_domain}"
  type            = "A"
  allow_overwrite = true

  alias {
    name                   = aws_alb.nrg_dev_content_delivery_external_sites_lb.dns_name
    zone_id                = aws_alb.nrg_dev_content_delivery_external_sites_lb.zone_id
    evaluate_target_health = true
  }
}

####################
# Create AWS Route 53 Zone Record for Sitecore WWW Public Sites
####################
resource "aws_route53_record" "nrg_sitecore_dev_public_sites" {
  for_each = toset(local.sitecore_public_domains)

  zone_id         = data.terraform_remote_state.nrg_shared_network_infrastructure_workspace.outputs.nrg_dev_private_zone_id
  name            = each.key
  type            = "A"
  allow_overwrite = true

  alias {
    name                   = aws_alb.nrg_dev_content_delivery_external_sites_lb.dns_name
    zone_id                = aws_alb.nrg_dev_content_delivery_external_sites_lb.zone_id
    evaluate_target_health = true
  }
}

####################
# Create AWS Route 53 Zone Record for Sitecore Private/Internal Sites
####################
resource "aws_route53_record" "nrg_sitecore_internal_sites_dev" {
  for_each = toset(local.sitecore_internal_domains)

  zone_id         = data.terraform_remote_state.nrg_shared_network_infrastructure_workspace.outputs.nrg_dev_private_zone_id
  name            = each.key
  type            = "A"
  allow_overwrite = true

  alias {
    name                   = aws_alb.nrg_dev_content_delivery_internal_sites_lb.dns_name
    zone_id                = aws_alb.nrg_dev_content_delivery_internal_sites_lb.zone_id
    evaluate_target_health = true
  }
}
