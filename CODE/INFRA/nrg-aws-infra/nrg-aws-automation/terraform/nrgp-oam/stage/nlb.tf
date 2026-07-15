####################
# NLB target group for ECS service
####################
resource "aws_lb_target_group" "nrg_nrgp_oam_stage_ecs_nlb_target_group" {
  name                 = "ecs-nlb-public"
  target_type          = "alb"
  port                 = 443
  protocol             = "TCP"
  preserve_client_ip   = true
  vpc_id               = data.terraform_remote_state.infrastructure_homeprotection_stage.outputs.vpc_id

  health_check {
    enabled  = true
    protocol = "HTTPS"
    path     = "/"
    matcher  = "200-499"
  }

  tags = merge(
    local.common_tags,
    {
      Name = "${local.common_name_prefix}-ecs-nlb-public"
      OWResourceName = "${local.resource_name_prefix}-ecs-nlb-target-group-public"
    }
  )
}

####################
# NLB target group to ALB attachment for ECS service
####################
resource "aws_lb_target_group_attachment" "nrg_nrgp_oam_stage_ecs_nlb_alb_attachement" {
  target_group_arn = aws_lb_target_group.nrg_nrgp_oam_stage_ecs_nlb_target_group.arn
  target_id        = aws_lb.nrg_nrgp_oam_stage_ecs_alb.arn
  port             = 443
}

####################
# NLB listener for ECS service
####################
resource "aws_lb_listener" "nrg_nrgp_oam_stage_ecs_nlb_listener" {
  load_balancer_arn = aws_lb.nrg_nrgp_oam_stage_ecs_nlb.arn
  protocol          = "TCP"
  port              = 443

  default_action {
    type             = "forward"
    target_group_arn = aws_lb_target_group.nrg_nrgp_oam_stage_ecs_nlb_target_group.arn
  }
}

####################
# Network load balancer for ECS services
####################
resource "aws_lb" "nrg_nrgp_oam_stage_ecs_nlb" {
  name               = "${local.common_name_prefix}-ecs-public"
  internal           = false
  load_balancer_type = "network"
  subnets            = values(data.terraform_remote_state.infrastructure_homeprotection_stage.outputs.nrgp_hpwl_public_subnets)

  tags = merge(
    local.common_tags,
    {
      Name = "${local.common_name_prefix}-ecs-public"
      OWResourceName = "${local.resource_name_prefix}-ecs-nlb-public"
    }
  )
}
