####################
# ALB target group for ECS service
####################
resource "aws_lb_target_group" "nrg_nrgp_oam_stage_ecs_alb_target_group" {
  for_each             = toset(local.application_names)
  # Removed local.common_name_prefix from a target group name due to its length limit
  name                 = each.key
  target_type          = "ip"
  port                 = local.ecs_container_port
  protocol             = "HTTP"
  vpc_id               = data.terraform_remote_state.infrastructure_homeprotection_stage.outputs.vpc_id
  deregistration_delay = 5

  health_check {
    enabled             = local.application_services[each.key].healthcheck.enabled
    interval            = local.application_services[each.key].healthcheck.interval
    path                = local.application_services[each.key].healthcheck.path
    timeout             = local.application_services[each.key].healthcheck.timeout
    healthy_threshold   = 5
    unhealthy_threshold = 2
    matcher             = local.application_services[each.key].healthcheck.http_codes
    protocol            = "HTTP"
  }

  stickiness {
    enabled         = true
    type            = "lb_cookie"
    cookie_duration = 86400
  }

  tags = merge(
    local.common_tags,
    {
      Name = "${local.common_name_prefix}-${each.key}"
      OWResourceName = "${local.resource_name_prefix}-ecs-alb-target-group-${each.key}"
    }
  )
}

####################
# Application load balancer HTTP listener for ECS services
####################
resource "aws_lb_listener" "nrg_nrgp_oam_stage_ecs_alb_http_listener" {
  port              = 80
  protocol          = "HTTP"
  load_balancer_arn = aws_lb.nrg_nrgp_oam_stage_ecs_alb.arn

  default_action {
    type = "fixed-response"

    fixed_response {
      content_type = "text/plain"
      message_body = "403 Forbidden"
      status_code  = 403
    }
  }

  tags = merge(
    local.common_tags,
    {
      Name = "${local.common_name_prefix}-ecs-alb-http"
      OWResourceName = "${local.resource_name_prefix}-ecs-alb-http-listener"
    }
  )
}

####################
# Application load balancer HTTPS listener for ECS services
####################
resource "aws_lb_listener" "nrg_nrgp_oam_stage_ecs_alb_https_listener" {
  port              = 443
  protocol          = "HTTPS"
  ssl_policy        = "ELBSecurityPolicy-TLS-1-2-Ext-2018-06"
  load_balancer_arn = aws_lb.nrg_nrgp_oam_stage_ecs_alb.arn
  certificate_arn   = aws_acm_certificate.nrg_nrgp_oam_stage_ecs_alb_certificate[local.application_names[0]].arn

  default_action {
    type         = "fixed-response"

    fixed_response {
      content_type = "text/plain"
      message_body = "403 Forbidden"
      status_code  = 403
    }
  }

  tags = merge(
    local.common_tags,
    {
      Name = "${local.common_name_prefix}-ecs-alb-https"
      OWResourceName = "${local.resource_name_prefix}-ecs-alb-https-listener"
    }
  )
}

####################
# Application load balancer HTTP listener rules for ECS services, implementing path-based routing
####################
resource "aws_lb_listener_rule" "nrg_nrgp_oam_stage_ecs_alb_http_listener_rule" {
  for_each     = toset(local.application_names)
  listener_arn = aws_lb_listener.nrg_nrgp_oam_stage_ecs_alb_http_listener.arn

  condition {
    host_header {
      values = [aws_route53_record.nrg_nrgp_oam_stage_ecs_alb_r53_record[each.key].fqdn]
    }
  }

  action {
    type = "redirect"

    redirect {
      port = 443
      protocol = "HTTPS"
      status_code = "HTTP_301"
    }
  }

  tags = merge(
    local.common_tags,
    {
      Name = "${local.common_name_prefix}-http-${each.key}"
      OWResourceName = "${local.resource_name_prefix}-ecs-alb-listener-rule-http-${each.key}"
    }
  )
}

####################
# Application load balancer HTTPS listener rules for ECS services, implementing path-based routing
####################
resource "aws_lb_listener_rule" "nrg_nrgp_oam_stage_ecs_alb_https_listener_rule" {
  for_each = toset(local.application_names)
  listener_arn = aws_lb_listener.nrg_nrgp_oam_stage_ecs_alb_https_listener.arn

  condition {
    host_header {
      values = [aws_route53_record.nrg_nrgp_oam_stage_ecs_alb_r53_record[each.key].fqdn]
    }
  }

  action {
    type             = "forward"
    target_group_arn = aws_lb_target_group.nrg_nrgp_oam_stage_ecs_alb_target_group[each.key].arn
  }

  tags = merge(
    local.common_tags,
    {
      Name = "${local.common_name_prefix}-https-${each.key}"
      OWResourceName = "${local.resource_name_prefix}-ecs-alb-listener-rule-https-${each.key}"
    }
  )
}

####################
# Application load balancer for ECS services
####################
resource "aws_lb" "nrg_nrgp_oam_stage_ecs_alb" {
  name               = "${local.common_name_prefix}-ecs"
  internal           = true
  load_balancer_type = "application"
  security_groups    = [aws_security_group.nrg_nrgp_oam_stage_ecs_alb_sg.id]
  subnets            = values(data.terraform_remote_state.infrastructure_homeprotection_stage.outputs.nrgp_hpwl_privatealb_subnets)

  tags = merge(
    local.common_tags,
    {
      Name = "${local.common_name_prefix}-ecs"
      OWResourceName = "${local.resource_name_prefix}-ecs-alb"
    }
  )
}

####################
# Private Route53 zones for ECS services
####################
resource "aws_route53_record" "nrg_nrgp_oam_stage_ecs_alb_r53_record" {
  for_each        = toset(local.application_names)
  zone_id         = data.terraform_remote_state.nrg_shared_network_infrastructure_workspace_stage.outputs.homeprotection_stage_private_zone_id
  name            = local.application_services[each.key].domain_name
  type            = "A"
  allow_overwrite = true

  alias {
    name                   = aws_lb.nrg_nrgp_oam_stage_ecs_alb.dns_name
    zone_id                = aws_lb.nrg_nrgp_oam_stage_ecs_alb.zone_id
    evaluate_target_health = true
  }
}

####################
# AWS TLS certificate attachement
####################
resource "aws_lb_listener_certificate" "nrg_nrgp_oam_stage_ecs_alb_https_listener_certificate" {
  for_each        = toset([for name in local.application_names: name if name != local.application_names[0]])
  listener_arn    = aws_lb_listener.nrg_nrgp_oam_stage_ecs_alb_https_listener.arn
  certificate_arn = aws_acm_certificate.nrg_nrgp_oam_stage_ecs_alb_certificate[each.key].arn
}

####################
# AWS TLS certificate for the private Route53 zone of the ECS load balancer
####################
resource "aws_acm_certificate" "nrg_nrgp_oam_stage_ecs_alb_certificate" {
  for_each          = toset(local.application_names)
  domain_name       = aws_route53_record.nrg_nrgp_oam_stage_ecs_alb_r53_record[each.key].fqdn
  validation_method = "DNS"

  lifecycle {
    create_before_destroy = true
  }

  tags = merge(
    local.common_tags,
    {
      Name = "${local.common_name_prefix}-ecs-alb-${each.key}"
      OWResourceName = "${local.resource_name_prefix}-ecs-alb-certificate-${each.key}"
    }
  )
}

####################
# AWS TLS certificate validation for the private Route53 zone of the ECS load balancer
####################
resource "aws_acm_certificate_validation" "nrg_nrgp_oam_stage_ecs_alb_certificate_validation" {
  for_each        = toset(local.application_names)
  certificate_arn = aws_acm_certificate.nrg_nrgp_oam_stage_ecs_alb_certificate[each.key].arn

  timeouts {
    create = "5m"
  }
}
