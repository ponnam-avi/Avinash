resource "aws_codedeploy_app" "de_fireengine_web" {
  name              = "${local.common_name_prefix}-fireengine-web-codedeploy"
  compute_platform  = local.fireengine_codedeploy.compute_platform
  tags              = merge(
    local.common_tags,
    {
      Name           = "${local.common_name_prefix}-fireengine-web-codedeploy"
      OWResourceName = "${local.ccoe_naming_standards.cloud_provider}-${local.common_name_prefix}-fireengine-web-codedeploy"
    }
  )
}

resource "aws_codedeploy_deployment_group" "fireengine_web_deployment_group" {
  app_name              = aws_codedeploy_app.de_fireengine_web.name
  deployment_group_name = "${local.common_name_prefix}-fireengine-de-web"
  service_role_arn      = module.de_codedeploy_role.role_arn
  deployment_config_name = local.fireengine_codedeploy.deployment_config_name

  # deployment_style {
  #   deployment_option = local.fireengine_codedeploy.deployment_option
  #   deployment_type   = local.fireengine_codedeploy.deployment_type
  # }

  auto_rollback_configuration {
    enabled = true
    events  = local.fireengine_codedeploy.rollback_events 
  }

  autoscaling_groups = [
    aws_autoscaling_group.fireengine_web_asg.id
  ]
  
  load_balancer_info {
    target_group_info {
      name = aws_lb_target_group.fireengine_web_tg.name
    }
  }
}

resource "aws_codedeploy_deployment_group" "fireengine_cruncher_deployment_group" {
  app_name               = aws_codedeploy_app.de_fireengine_web.name
  deployment_group_name  = "${local.common_name_prefix}-fireengine-de-cruncher"
  service_role_arn       = module.de_codedeploy_role.role_arn
  deployment_config_name = local.fireengine_codedeploy.deployment_config_name
  auto_rollback_configuration {
    enabled = true
    events  = local.fireengine_codedeploy.rollback_events 
  }
  autoscaling_groups = [
    aws_autoscaling_group.fireengine_cruncher_asg.id 
  ]
}