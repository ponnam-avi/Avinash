####################
# Create Application Load Balancer for Spec Svc ECS Fargate Cluster
####################
resource "aws_alb" "de_canada_prelive_nrg_spec_alb" {
  name               = "${local.common_name_prefix}-spec-alb"
  internal           = true
  load_balancer_type = "application"
  security_groups    = [aws_security_group.de_canada_applb_sg.id]
  subnets            = slice(values(data.terraform_remote_state.infrastructure_de_canada_prelive.outputs.privatealb_subnets), 0, local.de_canada_prelive_nrg_spec_svc.autoscale_config.availability_zone_count)

  enable_deletion_protection = true

  tags = merge(
    local.common_tags,
    {
      Name           = "${local.common_name_prefix}-spec-svc-lb"
      OWResourceName = "${local.ccoe_naming_standards.cloud_provider}-${local.common_name_prefix}-spec-svc-lb"
    }
  )
}


####################
# Create Application Load Balancer Target Group for Spec Svc ECS Fargate Cluster
####################
resource "aws_lb_target_group" "de_canada_prelive_nrg_spec_tg" {
  name        = "${local.common_name_prefix}-spec-tg"
  port        = local.de_canada_prelive_nrg_spec_svc.autoscale_config.web_port_http
  protocol    = "HTTP"
  target_type = local.de_canada_prelive_nrg_spec_svc.autoscale_config.target_type
  vpc_id      = data.aws_vpc.de_canada_prelive_vpc.id

  tags = merge(
    local.common_tags,
    {
      Name           = "${local.common_name_prefix}-spec-svc-tg"
      OWResourceName = "${local.ccoe_naming_standards.cloud_provider}-${local.common_name_prefix}-spec-svc-tg"
    }
  )

  health_check {
    healthy_threshold   = local.de_canada_prelive_nrg_spec_svc.autoscale_config.healthy_threshold
    unhealthy_threshold = local.de_canada_prelive_nrg_spec_svc.autoscale_config.unhealthy_threshold
    interval            = local.de_canada_prelive_nrg_spec_svc.autoscale_config.health_check_interval
    path                = local.de_canada_prelive_nrg_spec_svc.autoscale_config.health_check_path
    port                = local.de_canada_prelive_nrg_spec_svc.autoscale_config.web_port_http
    protocol            = "HTTP"
    matcher             = "200"
    timeout             = "3"
  }
}

####################
# Create Application Load Balancer HTTP Listener for Spec Svc ECS Fargate Cluster
####################
resource "aws_lb_listener" "de_canada_prelive_nrg_spec_svc_http_listener" {
  load_balancer_arn = aws_alb.de_canada_prelive_nrg_spec_alb.arn
  port              = local.de_canada_prelive_nrg_spec_svc.autoscale_config.web_port_http
  protocol          = "HTTP"

  default_action {
    type             = "forward"
    target_group_arn = aws_lb_target_group.de_canada_prelive_nrg_spec_tg.arn
  }
}

####################
# Create Target Groups for All The Spec Services
####################
resource "aws_lb_target_group" "de_canada_prelive_nrg_spec_svcs_tg" {
  for_each    = local.target_group_config
  name        = each.key
  port        = each.value.port
  protocol    = each.value.protocol
  target_type = each.value.target_type
  vpc_id      = data.aws_vpc.de_canada_prelive_vpc.id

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
}

####################
# Create ALB Listener Rule to Forward Traffic to the Respective TGs of Spec Services
####################
resource "aws_lb_listener_rule" "forward_to_respective_spec_svc_tg" {
  for_each     = local.target_group_config
  listener_arn = aws_lb_listener.de_canada_prelive_nrg_spec_svc_http_listener.arn
  priority     = each.value.listener_rules.priority

  action {
    type             = "forward"
    target_group_arn = aws_lb_target_group.de_canada_prelive_nrg_spec_svcs_tg[each.key].arn
  }

  condition {
    path_pattern {
      values = [each.value.listener_rules.path_pattern]
    }
  }
  depends_on = [
    aws_alb.de_canada_prelive_nrg_spec_alb,
    aws_lb_target_group.de_canada_prelive_nrg_spec_svcs_tg,
    aws_lb_listener.de_canada_prelive_nrg_spec_svc_http_listener
  ]
}