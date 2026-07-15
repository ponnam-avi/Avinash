####################
# Create Application Load Balancer for PCI 4.0 ECS Fargate Cluster
####################
resource "aws_alb" "nrg_pci_alb" {
  name               = "${local.common_name_prefix}-pci-alb"
  internal           = true
  load_balancer_type = "application"
  security_groups    = [aws_security_group.app_sg.id,aws_security_group.nrg_pci_svc_ecs_tasks_sg.id]
  subnets            = slice(values(data.terraform_remote_state.nrg_ccr_stage_infrastructure_workspace.outputs.lambda_subnets), 0, local.nrg_pci.autoscale_config.availability_zone_count)

  enable_deletion_protection = true

  tags = merge(
    local.common_tags,
    {
      Name           = "${local.common_name_prefix}-pci-svc-lb"
      OWResourceName = "${local.ccoe_naming_standards.cloud_provider}-${local.common_name_prefix}-pci-svc-lb"
    }
  )
}


####################
# Create Application Load Balancer Target Group for PCI 4.0 ECS Fargate Cluster
####################
resource "aws_lb_target_group" "nrg_pci_tg" {
  name        = "${local.common_name_prefix}-pci-tg"
  port        = local.nrg_pci.autoscale_config.web_port_http
  protocol    = "HTTP"
  target_type = local.nrg_pci.autoscale_config.target_type
  vpc_id      = data.aws_vpc.nrg_ccr_stage_vpc.id

  tags = merge(
    local.common_tags,
    {
      Name           = "${local.common_name_prefix}-pci-tg"
      OWResourceName = "${local.ccoe_naming_standards.cloud_provider}-${local.common_name_prefix}-pci-tg"
    }
  )

  health_check {
    healthy_threshold   = local.nrg_pci.autoscale_config.healthy_threshold
    unhealthy_threshold = local.nrg_pci.autoscale_config.unhealthy_threshold
    interval            = local.nrg_pci.autoscale_config.health_check_interval
    path                = local.nrg_pci.autoscale_config.health_check_path
    port                = local.nrg_pci.autoscale_config.web_port_http
    protocol            = "HTTP"
    matcher             = "200"
    timeout             = "3"
  }
}

####################
# Create Application Load Balancer HTTP Listener for PCI 4.0 ECS Fargate Cluster
####################
resource "aws_lb_listener" "nrg_pci_http_listener" {
  load_balancer_arn = aws_alb.nrg_pci_alb.arn
  port              = local.nrg_pci.autoscale_config.web_port_http
  protocol          = "HTTP"

  default_action {
    type             = "forward"
    target_group_arn = aws_lb_target_group.nrg_pci_tg.arn
  }
}

####################
# Create Target Groups for All The PCI 4.0 Services
####################
resource "aws_lb_target_group" "nrg_pci_svcs_tg" {
  for_each    = local.target_group_config
  name        = each.key
  port        = each.value.port
  protocol    = each.value.protocol
  target_type = each.value.target_type
  vpc_id      = data.aws_vpc.nrg_ccr_stage_vpc.id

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
# Create ALB Listener Rule to Forward Traffic to the Respective TGs of PCI 4.0 Services
####################
resource "aws_lb_listener_rule" "forward_to_respective_pci_svc_tg" {
  for_each     = local.target_group_config
  listener_arn = aws_lb_listener.nrg_pci_http_listener.arn
  priority     = each.value.listener_rules.priority

  action {
    type             = "forward"
    target_group_arn = aws_lb_target_group.nrg_pci_svcs_tg[each.key].arn
  }

  condition {
    path_pattern {
      values = [each.value.listener_rules.path_pattern]
    }
  }
  depends_on = [
    aws_alb.nrg_pci_alb,
    aws_lb_target_group.nrg_pci_svcs_tg,
    aws_lb_listener.nrg_pci_http_listener
  ]
}

####################
# Create AWS Route 53 Zone Record for NRG CCR CCAAS ALB Domain name
####################
resource "aws_route53_record" "ccr_ccaas_alb_domain" {
  zone_id = data.terraform_remote_state.nrg_shared_network_infrastructure_workspace_stage.outputs.nrg_ccr_stage_private_zone_id
  name    = "cs-proxy"
  type    = "A"

  alias {
    name                   = aws_alb.nrg_pci_alb.dns_name
    zone_id                = aws_alb.nrg_pci_alb.zone_id
    evaluate_target_health = true
  }
}