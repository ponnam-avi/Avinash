####################
# Create Application Load Balancer NRG AEM Author Dispatcher
####################
resource "aws_alb" "nrg_csi_author_dispatcher_lb" {
  name               = "${local.common_name_prefix}-csi-athdsp-lb"
  internal           = false
  load_balancer_type = "application"
  security_groups    = [aws_security_group.aem_dmz_sg.id]
  subnets            = slice(values(data.terraform_remote_state.nrg_stage_infrastructure_workspace.outputs.aem_dmz_subnets), 0, local.aem_author_dispatcher.autoscale_config.availability_zone_count)

  enable_deletion_protection = true

  tags = merge(
    local.common_tags,
    {
      Name           = "${local.common_name_prefix}-csi-author-disp-lb"
      OWResourceName = "${local.ccoe_naming_standards.cloud_provider}-${local.common_name_prefix}-csi-author-disp-lb"
    }
  )
}

####################
# Create Application Load Balancer Target Group for NRG AEM Author Dispatcher
####################
resource "aws_lb_target_group" "nrg_csi_author_dispatcher_tg" {
  name                 = "${local.common_name_prefix}-csi-athdsp-tg"
  deregistration_delay = local.aem_author_dispatcher.autoscale_config.deregistration_delay
  port                 = local.aem_author_dispatcher.autoscale_config.web_port_http
  protocol             = "HTTP"
  target_type          = local.aem_author_dispatcher.autoscale_config.target_type
  vpc_id               = data.aws_vpc.nrg_stage_vpc.id

  tags = merge(
    local.common_tags,
    {
      Name           = "${local.common_name_prefix}-csi-athdsp-tg"
      OWResourceName = "${local.ccoe_naming_standards.cloud_provider}-${local.common_name_prefix}-csi-athdsp-tg"
    }
  )

  health_check {
    interval = local.aem_author_dispatcher.autoscale_config.health_check_interval
    path     = local.aem_author_dispatcher.autoscale_config.health_check_path
    port     = local.aem_author_dispatcher.autoscale_config.web_port_http
    protocol = "HTTP"
  }
}

####################
# Create Application Load Balancer HTTP Listener for NRG AEM Author Dispatcher
####################
resource "aws_lb_listener" "nrg_csi_author_dispatcher_http_listener" {
  load_balancer_arn = aws_alb.nrg_csi_author_dispatcher_lb.arn
  port              = local.aem_author_dispatcher.autoscale_config.web_port_http
  protocol          = "HTTP"

  default_action {
    type = "redirect"

    redirect {
      port        = local.aem_author_dispatcher.autoscale_config.web_port_https
      protocol    = "HTTPS"
      status_code = "HTTP_301"
    }
  }
}

####################
# Create Application Load Balancer HTTPS Listener for NRG AEM Author Dispatcher (CMS)
####################
resource "aws_lb_listener" "nrg_csi_author_dispatcher_https_listener" {
  load_balancer_arn = aws_alb.nrg_csi_author_dispatcher_lb.arn
  port              = local.aem_author_dispatcher.autoscale_config.web_port_https
  protocol          = "HTTPS"
  ssl_policy        = local.aem_author_dispatcher.autoscale_config.ssl_policy
  certificate_arn   = aws_acm_certificate_validation.nrg_aem_csi_author_disp_cert.certificate_arn

  default_action {
    type = "fixed-response"
    fixed_response {
      content_type = "text/plain"
      message_body = "Forbidden"
      status_code  = "403"
    }
  }
}

####################
# Add external SSL cert to load balancer to enable Cloudfront to connect to origin via SSL - CSI WWW
####################
resource "aws_lb_listener_certificate" "nrg_csi_author_dispatcher_https_listener_cert" {
  listener_arn    = aws_lb_listener.nrg_csi_author_dispatcher_https_listener.arn
  #certificate_arn = aws_acm_certificate.nrg_stage_aem_premium_csi_cert.arn
  certificate_arn = aws_acm_certificate_validation.certs["stg_csi_pb_nrg"].certificate_arn
}

####################
# Create Application Load Balancer HTTPS Listener rule for NRG AEM WWW Dispatcher
####################

resource "aws_lb_listener_rule" "aem_pb_csi_x_custom_header_https" {
  listener_arn = aws_lb_listener.nrg_csi_author_dispatcher_https_listener.arn
  priority     = 200

  action {
    type             = "forward"
    target_group_arn = aws_lb_target_group.nrg_csi_author_dispatcher_tg.arn
  }

  condition {
    http_header {
      http_header_name = jsondecode(local.nrg_aem_pb_custom_header_kv).headername
      values           = [jsondecode(local.nrg_aem_pb_custom_header_kv).headervalue]
    }
  }
}


####################
# Create AWS Certificate Manager for NRG AEM Author Dispatcher server (CMS)
####################
resource "aws_acm_certificate" "nrg_aem_csi_author_disp_cert" {
  domain_name       = "${local.csi_domain_name}"
  validation_method = "DNS"

  tags = merge(
    local.common_tags,
    {
      Name           = "${local.common_name_prefix}-nrg-aem-csi-author-disp-cert"
      OWResourceName = "${local.ccoe_naming_standards.cloud_provider}-${local.common_name_prefix}-nrg-aem-csi-author-disp-cert"
    }
  )

  lifecycle {
    create_before_destroy = true
  }
}

####################
# Create AWS Certificate Validation for NRG AEM Author Dispatcher server
####################
resource "aws_acm_certificate_validation" "nrg_aem_csi_author_disp_cert" {
  certificate_arn = aws_acm_certificate.nrg_aem_csi_author_disp_cert.arn

  timeouts {
    create = "5m"
  }
}

####################
# Create AWS Route 53 Zone Record for AEM CMS
####################
resource "aws_route53_record" "nrg_aem_csi_author_disp_cert" {
  zone_id         = data.terraform_remote_state.nrg_shared_network_infrastructure_workspace.outputs.nrg_stage_private_zone_id
  name            = "${local.project}-csi"
  type            = "A"
  allow_overwrite = true

  alias {
    name                   = aws_alb.nrg_csi_author_dispatcher_lb.dns_name
    zone_id                = aws_alb.nrg_csi_author_dispatcher_lb.zone_id
    evaluate_target_health = true
  }
}