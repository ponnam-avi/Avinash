 
####################
# Application Load Balancer for ECS Fargate Cluster
####################
resource "aws_lb" "digital_marketing_alb" {
  name               = "${local.ccoe_naming_standards.site}-alb-${local.environment}-${local.brand}-digi-mkt"
  internal           = false
  load_balancer_type = "application"
  security_groups    = [aws_security_group.digital_marketing_applb_sg.id]
  subnets = slice(values(data.terraform_remote_state.infrastructure_nrg_digital_marketing_stage.outputs.alb_subnets), 0, local.digital_marketing_svc.autoscale_config.availability_zone_count) 

  enable_deletion_protection = true
  
  tags = merge(
    local.common_tags,
    {
      Name           = "${local.common_name_prefix}-alb"
      OWResourceName = "${local.ccoe_naming_standards.cloud_provider}-${local.common_name_prefix}-alb"
    }
  )
}

####################
# Application Load Balancer Target Group for ECS Fargate Cluster
####################
resource "aws_lb_target_group" "digital_marketing_tg" {

  for_each    = local.target_group_config
  name        = each.value.tg_name
  port        = each.value.port
  protocol    = each.value.protocol
  target_type = each.value.target_type
  vpc_id      = data.terraform_remote_state.infrastructure_nrg_digital_marketing_stage.outputs.vpc_id

  tags = merge(
    local.common_tags,
    {
      Name           = "${local.common_name_prefix}-${each.key}"
      OWResourceName = "${local.ccoe_naming_standards.cloud_provider}-${local.common_name_prefix}-${each.key}"
    }
  )

  health_check {
    healthy_threshold   = each.value.health_check.healthy_threshold
    unhealthy_threshold = each.value.health_check.unhealthy_threshold
    interval            = each.value.health_check.interval
    path                = each.value.health_check.path
    port                = each.value.health_check.port
    protocol            = each.value.health_check.protocol
    matcher             = each.value.health_check.matcher
    timeout             = each.value.health_check.timeout
  }
  
   lifecycle {
    create_before_destroy = true
  }
}

####################
# Create Application Load Balancer HTTP Listener for ECS Fargate Cluster
####################
resource "aws_lb_listener" "digital_marketing_http_listener" {
  load_balancer_arn = aws_lb.digital_marketing_alb.arn
  port              = local.digital_marketing_svc.autoscale_config.web_port_http
  protocol          = "HTTP"

  default_action {
    type = "redirect"

    redirect {
      port        = local.digital_marketing_svc.autoscale_config.web_port_https
      protocol    = "HTTPS"
      status_code = "HTTP_301"
    }
  }
}

####################
# Create Application Load Balancer HTTPS Listener for ECS Fargate Cluster
####################
resource "aws_lb_listener" "digital_marketing_https_listener" {
  load_balancer_arn = aws_lb.digital_marketing_alb.arn
  port              = local.digital_marketing_svc.autoscale_config.web_port_https
  protocol          = "HTTPS"
  ssl_policy        = local.digital_marketing_svc.autoscale_config.ssl_policy

  certificate_arn   = aws_acm_certificate.stg_leads_nrg_com_cert.arn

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
# Attach Second Certificate via Listener Certificate Resource
####################
resource "aws_lb_listener_certificate" "Wheelock_additional_cert" {
  listener_arn    = aws_lb_listener.digital_marketing_https_listener.arn
  certificate_arn = aws_acm_certificate.stg_wheelock_nrg_com_cert.arn
}

####################
# Create ALB Listener Rule to Forward Traffic to the Respective TGs
####################
resource "aws_lb_listener_rule" "forward_to_respective_tg" {
  for_each     = local.target_group_config
  listener_arn = aws_lb_listener.digital_marketing_https_listener.arn
  priority     = each.value.priority

  action {
    type             = "forward"
    target_group_arn = aws_lb_target_group.digital_marketing_tg[each.key].arn
  }

  condition {
    host_header {
      values = [each.key]
    }
  }

  depends_on = [
    aws_lb.digital_marketing_alb,
    aws_lb_target_group.digital_marketing_tg,
    aws_lb_listener.digital_marketing_http_listener,
    aws_lb_listener.digital_marketing_https_listener
  ]
}
