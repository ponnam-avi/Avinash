####################
# Create Application Load Balancer for Spec Svc ECS Fargate Cluster
####################
resource "aws_alb" "nrg_spec_alb" {
  name               = "${local.common_name_prefix}-spec-alb"
  internal           = true
  load_balancer_type = "application"
  security_groups    = [aws_security_group.app_sg.id]
  subnets            = slice(values(data.terraform_remote_state.nrg_infrastructure_workspace.outputs.api_app_subnets), 0, local.nrg_spec_svc.autoscale_config.availability_zone_count)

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
resource "aws_lb_target_group" "nrg_spec_tg" {
  name        = "${local.common_name_prefix}-spec-tg"
  port        = local.nrg_spec_svc.autoscale_config.web_port_http
  protocol    = "HTTP"
  target_type = local.nrg_spec_svc.autoscale_config.target_type
  vpc_id      = data.aws_vpc.nrg_vpc.id

  tags = merge(
    local.common_tags,
    {
      Name           = "${local.common_name_prefix}-spec-svc-tg"
      OWResourceName = "${local.ccoe_naming_standards.cloud_provider}-${local.common_name_prefix}-spec-svc-tg"
    }
  )

  health_check {
    healthy_threshold   = local.nrg_spec_svc.autoscale_config.healthy_threshold
    unhealthy_threshold = local.nrg_spec_svc.autoscale_config.unhealthy_threshold
    interval            = local.nrg_spec_svc.autoscale_config.health_check_interval
    path                = local.nrg_spec_svc.autoscale_config.health_check_path
    port                = local.nrg_spec_svc.autoscale_config.web_port_http
    protocol            = "HTTP"
    matcher             = "200"
    timeout             = "3"
  }
}

####################
# Create Application Load Balancer HTTP Listener for Spec Svc ECS Fargate Cluster
####################
resource "aws_lb_listener" "nrg_spec_svc_http_listener" {
  load_balancer_arn = aws_alb.nrg_spec_alb.arn
  port              = local.nrg_spec_svc.autoscale_config.web_port_http
  protocol          = "HTTP"

  default_action {
    type             = "forward"
    target_group_arn = aws_lb_target_group.nrg_spec_tg.arn
  }
}

####################
# Create Target Groups for All The Spec Services
####################
resource "aws_lb_target_group" "nrg_spec_svcs_tg" {
  for_each    = local.target_group_config
  name        = each.key
  port        = each.value.port
  protocol    = each.value.protocol
  target_type = each.value.target_type
  vpc_id      = data.aws_vpc.nrg_vpc.id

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
  listener_arn = aws_lb_listener.nrg_spec_svc_http_listener.arn
  priority     = each.value.listener_rules.priority

  action {
    type             = "forward"
    target_group_arn = aws_lb_target_group.nrg_spec_svcs_tg[each.key].arn
  }

  condition {
    path_pattern {
      values = [each.value.listener_rules.path_pattern]
    }
  }
  depends_on = [
    aws_alb.nrg_spec_alb,
    aws_lb_target_group.nrg_spec_svcs_tg,
    aws_lb_listener.nrg_spec_svc_http_listener
  ]
}

#####################
# Create AWS Route 53 Zone Record for NRG Spec ALB Domain name
####################
resource "aws_route53_record" "nrg_spec_alb_domain" {
  zone_id = data.terraform_remote_state.nrg_shared_network_infrastructure_workspace.outputs.nrg_dev_private_zone_id
  name    = "common-spec"
  type    = "A"
  alias {
    name                   = aws_alb.nrg_spec_alb.dns_name
    zone_id                = aws_alb.nrg_spec_alb.zone_id
    evaluate_target_health = true
  }
}

####################
# Create API Gateway VPC Link for Spec Svc ECS Fargate Cluster
####################
# # resource "aws_apigatewayv2_vpc_link" "nrg_spec_alb_vpc_link" {
# resource "aws_apigatewayv2_vpc_link" "nrg_spec_alb_vpc_link" {
#   name               = "${local.common_name_prefix}-spec-alb-vpc-link"
#   security_group_ids    = [aws_security_group.app_sg.id]
#   subnet_ids            = slice(values(data.terraform_remote_state.nrg_infrastructure_workspace.outputs.api_app_subnets), 0, local.nrg_spec_svc.autoscale_config.availability_zone_count)

#   tags = merge(local.common_tags,
#     {
#       Name           = "${local.common_name_prefix}-spec-svc-lb-vpc-link"
#       OWResourceName = "${local.ccoe_naming_standards.cloud_provider}-${local.common_name_prefix}-spec-svc-lb-vpc-link"
#     }
#   )
# }

# # resource "aws_apigatewayv2_integration" "nrg_spec_alb" {
# resource "aws_api_gateway_integration" "nrg_spec_alb" {

#   # api_id           = aws_api_gateway_rest_api.digital_private_api_gateways["oam-api"].id
#   api_id           = aws_api_gateway_rest_api.oam_api.id
#   description      = "VPC Link Integration for connection between OAM API Gateway and ECS cluster"
#   integration_type = "HTTP_PROXY"
#   integration_uri  = aws_lb_listener.nrg_spec_svc_http_listener.arn

#   integration_method = "ANY"
#   connection_type    = "VPC_LINK"
#   connection_id      = aws_apigatewayv2_vpc_link.nrg_spec_alb_vpc_link.id
# }

####################
# API Gateway VPC Link (REST API / v1)
####################
/*
resource "aws_api_gateway_vpc_link" "nrg_spec_alb_vpc_link" {
  name        = "${local.common_name_prefix}-spec-alb-vpc-link"
  target_arns = [aws_alb.nrg_spec_alb.arn]

  tags = merge(local.common_tags, {
    Name           = "${local.common_name_prefix}-spec-svc-lb-vpc-link"
    OWResourceName = "${local.ccoe_naming_standards.cloud_provider}-${local.common_name_prefix}-spec-svc-lb-vpc-link"
  })
}
*/

/*resource "aws_api_gateway_vpc_link" "nrg_spec_alb" {
  name               = "${local.common_name_prefix}-spec-alb-vpc-link"
  description        = "VPC Link for connection between OAM API Gateway and ECS cluster "
  target_arns        = [aws_alb.nrg_spec_alb.arn]
}*/