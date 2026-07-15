####################
# 1. New Network Load Balancer for NLB-to-ALB Bridge
####################
resource "aws_lb" "spec_nlb" {
  name               = "${local.common_name_prefix}-spec-nlb"
  internal           = true
  load_balancer_type = "network"
  security_groups    = [aws_security_group.app_sg.id]
  subnets            = slice(values(data.terraform_remote_state.nrg_infrastructure_workspace.outputs.api_app_subnets), 0, local.nrg_spec_svc.autoscale_config.availability_zone_count)

  enable_deletion_protection = true

  tags = merge(local.common_tags, {
    Name           = "${local.common_name_prefix}-spec-nlb"
    OWResourceName = "${local.ccoe_naming_standards.cloud_provider}-${local.common_name_prefix}-spec-nlb"
  })
}

####################
# 2. Target Group pointing to the internal ALB
####################
resource "aws_lb_target_group" "spec_nlb_tg" {
  name        = "${local.common_name_prefix}-spcnlbtg"
  port        = 80
  protocol    = "TCP" # NLB operates at Layer 4 (TCP)
  vpc_id      = data.aws_vpc.nrg_vpc.id
  target_type = "alb"

  # Health check points to the ALB's health check endpoint
  health_check {
    enabled             = true
    protocol            = "HTTP"
    path                = "/" # Ensure this matches your ECS app health check path
    matcher             = "200-399"
    interval            = 30
    healthy_threshold   = 3
    unhealthy_threshold = 3
  }

  tags = merge(local.common_tags, {
    Name           = "${local.common_name_prefix}-spc-nlb-tg"
    OWResourceName = "${local.ccoe_naming_standards.cloud_provider}-${local.common_name_prefix}-spc-nlb-tg"
  })
}

####################
# 3. Attach the existing ALB to the NLB Target Group
####################
resource "aws_lb_target_group_attachment" "spec_nlb_attachment" {
  target_group_arn = aws_lb_target_group.spec_nlb_tg.arn
  target_id        = aws_alb.nrg_spec_alb.arn # Referencing ALB from alb.tf
  port             = 80
}

####################
# 4. Add a TCP Listener to the new NLB
####################
resource "aws_lb_listener" "spec_nlb_tcp_listener" {
  load_balancer_arn = aws_lb.spec_nlb.arn # Reference the NEW NLB
  port              = 80
  protocol          = "TCP"

  default_action {
    type             = "forward"
    target_group_arn = aws_lb_target_group.spec_nlb_tg.arn
  }
}

# ####################
# # 5. Create the PrivateLink Service (VPC Endpoint Service)
# ####################
# resource "aws_vpc_endpoint_service" "nrg_spec_svc_privatelink" {
#   count                      = length(local.private_api_gateways) > 0 ? 1 : 0
#   acceptance_required        = false
#   network_load_balancer_arns = [aws_lb.spec_nlb.arn] # Reference the NEW NLB

#   tags = merge(local.common_tags, {
#     Name           = "${local.common_name_prefix}-spec-privatelink"
#     OWResourceName = "${local.ccoe_naming_standards.cloud_provider}-${local.common_name_prefix}-spec-privatelink"
#   })
# }

####################
# 6. API Gateway VPC Link (REST API / v1) - Internal Test
####################
resource "aws_api_gateway_vpc_link" "nrg_spec_alb_vpc_link" {
  name        = "${local.common_name_prefix}-spc-nlb-vpc-link"
  # Point this to the NEW NLB
  target_arns = [aws_lb.spec_nlb.arn] 
 
  tags = merge(local.common_tags, {
    Name           = "${local.common_name_prefix}-spec-nlb-vpc-link"
    OWResourceName = "${local.ccoe_naming_standards.cloud_provider}-${local.common_name_prefix}-spec-nlb-vpc-link"
  })
}
 

# # Authorize the Reliant-Dev Account (Account A) to access this service
# resource "aws_vpc_endpoint_service_allowed_principal" "reliant_dev_access" {
#   count                  = length(local.private_api_gateways) > 0 ? 1 : 0
#   vpc_endpoint_service_id = aws_vpc_endpoint_service.nrg_spec_svc_privatelink[0].id
#   principal_arn           = "arn:aws:iam::${local.aws_account_id.reliant}:root" # Reliant-Dev Account ID
# }