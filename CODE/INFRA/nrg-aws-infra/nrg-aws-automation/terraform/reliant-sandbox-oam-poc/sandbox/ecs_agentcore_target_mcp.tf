locals {

  agentcore_alb_security_group_map = {
    http = {
      port        = 80
      protocol    = "tcp"
      description = "Allow HTTP traffic"
    },
    https = {
      port        = 443
      protocol    = "tcp"
      description = "Allow HTTPS traffic"
    }
  }

  container_port = 8080


}

# ===================================================================
# IAM Roles and Policies
# ===================================================================

resource "aws_iam_role" "ecs_task_execution_role" {
  name = "${local.common_name_prefix}-agentcore-poc-ecs-task-execution-role"

  assume_role_policy = jsonencode({
    Version = "2012-10-17"
    Statement = [
      {
        Action = "sts:AssumeRole"
        Effect = "Allow"
        Principal = {
          Service = "ecs-tasks.amazonaws.com"
        }
      }
    ]
  })

  tags = merge(
    local.common_tags,
    {
      Name           = "${local.common_name_prefix}-agentcore-poc-ecs-task-execution-role"
      OWResourceName = "${local.ccoe_naming_standards.cloud_provider}-${local.common_name_prefix}-agentcore-poc-ecs-task-execution-role"
    }
  )
}

resource "aws_iam_role_policy_attachment" "ecs_task_execution_role_policy" {
  role       = aws_iam_role.ecs_task_execution_role.name
  policy_arn = "arn:aws:iam::aws:policy/service-role/AmazonECSTaskExecutionRolePolicy"
}

resource "aws_iam_role_policy" "ecs_task_execution_ecr_policy" {
  name = "${local.common_name_prefix}-agentcore-poc-ecs-task-execution-ecr-policy"
  role = aws_iam_role.ecs_task_execution_role.id

  policy = jsonencode({
    Version = "2012-10-17"
    Statement = [
      {
        Effect = "Allow"
        Action = [
          "ecr:BatchCheckLayerAvailability",
          "ecr:GetDownloadUrlForLayer",
          "ecr:BatchGetImage",
          "ecr:GetAuthorizationToken"
        ]
        Resource = "*"
      }
    ]
  })
}

resource "aws_iam_role" "ecs_task_role" {
  name = "${local.common_name_prefix}-agentcore-poc-ecs-task-role"

  assume_role_policy = jsonencode({
    Version = "2012-10-17"
    Statement = [
      {
        Action = "sts:AssumeRole"
        Effect = "Allow"
        Principal = {
          Service = "ecs-tasks.amazonaws.com"
        }
      }
    ]
  })

  tags = merge(
    local.common_tags,
    {
      Name           = "${local.common_name_prefix}-agentcore-poc-ecs-task-role"
      OWResourceName = "${local.ccoe_naming_standards.cloud_provider}-${local.common_name_prefix}-agentcore-poc-ecs-task-role"
    }
  )
}

# ===================================================================
# CloudWatch Log Group
# ===================================================================

resource "aws_cloudwatch_log_group" "ecs_log_group" {
  name              = "/ecs/agentcore-poc"
  retention_in_days = 7

  tags = merge(
    local.common_tags,
    {
      Name           = "${local.common_name_prefix}-agentcore-poc-log-group"
      OWResourceName = "${local.ccoe_naming_standards.cloud_provider}-${local.common_name_prefix}-agentcore-poc-log-group"
    }
  )
}

####################
# Create App Security Group 
####################
resource "aws_security_group" "agentcore_poc_applb_sg" {
  name   = "${local.common_name_prefix}-agentcore-poc-applb-sg"
  vpc_id = data.terraform_remote_state.infrastructure_reliant_sandbox.outputs.vpc_id


  dynamic "ingress" {
    for_each = local.agentcore_alb_security_group_map

    content {
      description = ingress.key
      from_port   = ingress.value.port
      to_port     = ingress.value.port
      protocol    = ingress.value.protocol
      cidr_blocks = [
        "10.0.0.0/8"
      ]
    }
  }
  egress {
    protocol    = "-1"
    cidr_blocks = ["0.0.0.0/0"]
    from_port   = 0
    to_port     = 0
  }

  tags = merge(local.common_tags, {
    Name           = "${local.common_name_prefix}-agentcore-poc-applb-sg"
    OWResourceName = "${local.ccoe_naming_standards.cloud_provider}-${local.common_name_prefix}-agentcore-poc-applb-sg"
  })

  lifecycle {
    create_before_destroy = true
  }
}

resource "aws_security_group" "ecs_tasks_sg" {
  name_prefix = "${local.common_name_prefix}-agentcore-poc-ecs-tasks-sg"
  vpc_id      = data.terraform_remote_state.infrastructure_reliant_sandbox.outputs.vpc_id
  description = "Security group for ECS tasks"

  ingress {
    description     = "Traffic from ALB"
    from_port       = local.container_port
    to_port         = local.container_port
    protocol        = "tcp"
    security_groups = [aws_security_group.agentcore_poc_applb_sg.id]
  }

  egress {
    description = "All outbound traffic"
    from_port   = 0
    to_port     = 0
    protocol    = "-1"
    cidr_blocks = ["0.0.0.0/0"]
  }

  tags = merge(local.common_tags, {
    Name           = "${local.common_name_prefix}-agentcore-poc-ecs-tasks-sg"
    OWResourceName = "${local.ccoe_naming_standards.cloud_provider}-${local.common_name_prefix}-agentcore-poc-ecs-tasks-sg"
  })

  lifecycle {
    create_before_destroy = true
  }
}


# ===================================================================
# Application Load Balancer
# ===================================================================

resource "aws_lb" "agentcore_poc_alb" {
  name               = "${local.common_name_prefix}-ac-poc-alb"
  internal           = true
  load_balancer_type = "application"
  security_groups    = [aws_security_group.agentcore_poc_applb_sg.id]
  subnets            = slice(values(data.terraform_remote_state.infrastructure_reliant_sandbox.outputs.core_app_subnets), 0, 2)

  enable_deletion_protection = true

  tags = merge(
    local.common_tags,
    {
      Name           = "${local.common_name_prefix}-agentcore-poc-lb"
      OWResourceName = "${local.ccoe_naming_standards.cloud_provider}-${local.common_name_prefix}-agentcore-poc-lb"
    }
  )
}

resource "aws_lb_target_group" "agentcore_poc_alb_tg" {
  name        = "${local.common_name_prefix}-poc-alb-tg"
  port        = local.container_port
  protocol    = "HTTP"
  vpc_id      = data.terraform_remote_state.infrastructure_reliant_sandbox.outputs.vpc_id
  target_type = "ip"

  health_check {
    enabled             = true
    healthy_threshold   = 2
    interval            = 30
    matcher             = "200"
    path                = "/health"
    port                = local.container_port
    protocol            = "HTTP"
    timeout             = 5
    unhealthy_threshold = 2
  }

  tags = merge(local.common_tags, {
    Name           = "${local.common_name_prefix}-agentcore-poc-alb-tg"
    OWResourceName = "${local.ccoe_naming_standards.cloud_provider}-${local.common_name_prefix}-agentcore-poc-alb-tg"
  })

  lifecycle {
    create_before_destroy = true
  }
}

resource "aws_lb_listener" "agentcore_poc_alb_listener" {
  load_balancer_arn = aws_lb.agentcore_poc_alb.arn
  port              = "80"
  protocol          = "HTTP"

  default_action {
    type             = "forward"
    target_group_arn = aws_lb_target_group.agentcore_poc_alb_tg.arn
  }

  tags = merge(local.common_tags, {
    Name           = "${local.common_name_prefix}-agentcore-poc-alb-listener"
    OWResourceName = "${local.ccoe_naming_standards.cloud_provider}-${local.common_name_prefix}-agentcore-poc-alb-listener"
  })

}

resource "aws_lb_listener" "agentcore_poc_alb_https_listener" {
  load_balancer_arn = aws_lb.agentcore_poc_alb.arn
  port              = "443"
  protocol          = "HTTPS"
  certificate_arn   = aws_acm_certificate.nrg_sb_gw_lb_cert.arn
  default_action {
    type             = "forward"
    target_group_arn = aws_lb_target_group.agentcore_poc_alb_tg.arn
  }

  tags = merge(local.common_tags, {
    Name           = "${local.common_name_prefix}-agentcore-poc-alb-listener"
    OWResourceName = "${local.ccoe_naming_standards.cloud_provider}-${local.common_name_prefix}-agentcore-poc-alb-listener"
  })

}

####################
# Create AWS Certificate Manager for NRG AEM Author Dispatcher server (CMS)
####################
resource "aws_acm_certificate" "nrg_sb_gw_lb_cert" {
  domain_name       = "sb-test-gw.${local.zone_prefix}.${local.root_domain}"
  validation_method = "DNS"

  tags = merge(
    local.common_tags,
    {
      Name           = "${local.common_name_prefix}-nrg-agentcore-poc-gw-cert"
      OWResourceName = "${local.ccoe_naming_standards.cloud_provider}-${local.common_name_prefix}-nrg-agentcore-poc-gw-cert"
    }
  )

  lifecycle {
    create_before_destroy = true
  }
}

####################
# Create AWS Certificate Validation for NRG AEM Author Dispatcher server
####################
resource "aws_acm_certificate_validation" "nrg_sb_gw_lb_cert_validation" {
  certificate_arn = aws_acm_certificate.nrg_sb_gw_lb_cert.arn

  timeouts {
    create = "5m"
  }
}

####################
# Create AWS Route 53 Zone Record for gw domain
####################
resource "aws_route53_record" "nrg_sb_gw_lb_cert_domain" {
  zone_id         = data.terraform_remote_state.nrg_shared_network_infrastructure_workspace.outputs.reliant_sandbox_private_zone_id
  name            = "sb-test-gw"
  type            = "A"
  allow_overwrite = true

  alias {
    name                   = aws_lb.agentcore_poc_alb.dns_name
    zone_id                = aws_lb.agentcore_poc_alb.zone_id
    evaluate_target_health = true
  }
}


# ===================================================================
# ECS Cluster
# ===================================================================

resource "aws_ecs_cluster" "agentcore_poc_ecs_cluster" {
  name = "${local.common_name_prefix}-agentcore-poc-ecs-cluster"

  configuration {
    execute_command_configuration {
      logging = "OVERRIDE"

      log_configuration {
        cloud_watch_log_group_name = aws_cloudwatch_log_group.ecs_log_group.name
      }
    }
  }

  setting {
    name  = "containerInsights"
    value = "enabled"
  }

  tags = merge(local.common_tags, {
    Name           = "${local.common_name_prefix}-agentcore-poc-ecs-cluster"
    OWResourceName = "${local.ccoe_naming_standards.cloud_provider}-${local.common_name_prefix}-agentcore-poc-ecs-cluster"
  })
}

resource "aws_ecs_cluster_capacity_providers" "agentcore_poc_ecs_cluster_capacity_providers" {
  cluster_name = aws_ecs_cluster.agentcore_poc_ecs_cluster.name

  capacity_providers = ["FARGATE", "FARGATE_SPOT"]

  default_capacity_provider_strategy {
    base              = 1
    weight            = 100
    capacity_provider = "FARGATE"
  }
}

# ===================================================================
# ECS Task Definition
# ===================================================================

resource "aws_ecs_task_definition" "agentcore_poc_ecs_task" {
  family                   = "${local.common_name_prefix}-agentcore-poc-ecs-task"
  network_mode             = "awsvpc"
  requires_compatibilities = ["FARGATE"]
  cpu                      = 256
  memory                   = 512
  execution_role_arn       = aws_iam_role.ecs_task_execution_role.arn
  task_role_arn            = aws_iam_role.ecs_task_role.arn

  container_definitions = jsonencode([
    {
      name  = "${local.common_name_prefix}-agentcore-poc-container"
      image = "750089980934.dkr.ecr.us-east-1.amazonaws.com/digital-home/poc:latest"

      portMappings = [
        {
          containerPort = local.container_port
          protocol      = "tcp"
        }
      ]

      logConfiguration = {
        logDriver = "awslogs"
        options = {
          "awslogs-group"         = aws_cloudwatch_log_group.ecs_log_group.name
          "awslogs-region"        = local.aws_region
          "awslogs-stream-prefix" = "ecs"
        }
      }

      environment = [

        {
          name  = "BACKEND_CONFIG_JSON"
          value = local.agentcore_secrets_kv
        }

      ]

      healthCheck = {
        command     = ["CMD-SHELL", "curl -f http://localhost:${local.container_port}/health || exit 1"]
        interval    = 30
        timeout     = 5
        retries     = 3
        startPeriod = 60
      }

      essential = true
    }
  ])

  tags = merge(local.common_tags, {
    Name           = "${local.common_name_prefix}-agentcore-poc-ecs-task"
    OWResourceName = "${local.ccoe_naming_standards.cloud_provider}-${local.common_name_prefix}-agentcore-poc-ecs-task"
  })
}

# ===================================================================
# ECS Service
# ===================================================================

resource "aws_ecs_service" "agentcore_poc_ecs_service" {
  name            = "${local.common_name_prefix}-agentcore-poc-ecs-service"
  cluster         = aws_ecs_cluster.agentcore_poc_ecs_cluster.id
  task_definition = aws_ecs_task_definition.agentcore_poc_ecs_task.arn
  desired_count   = 1
  launch_type     = "FARGATE"

  network_configuration {
    security_groups  = [aws_security_group.ecs_tasks_sg.id]
    subnets         = slice(values(data.terraform_remote_state.infrastructure_reliant_sandbox.outputs.core_app_subnets), 0, 2)
    assign_public_ip = false
  }

  load_balancer {
    target_group_arn = aws_lb_target_group.agentcore_poc_alb_tg.arn
    container_name   = "${local.common_name_prefix}-agentcore-poc-container"
    container_port   = local.container_port
  }

  depends_on = [aws_lb_listener.agentcore_poc_alb_listener]

  deployment_circuit_breaker {
    enable   = true
    rollback = true
  }

  enable_execute_command = true

  tags = merge(local.common_tags, {
    Name           = "${local.common_name_prefix}-agentcore-poc-ecs-service"
    OWResourceName = "${local.ccoe_naming_standards.cloud_provider}-${local.common_name_prefix}-agentcore-poc-ecs-service"
  })

  lifecycle {
    ignore_changes = [desired_count]
  }
}

# ===================================================================
# Auto Scaling
# ===================================================================

resource "aws_appautoscaling_target" "agentcore_poc_ecs_target" {
  max_capacity       = 10
  min_capacity       = 1
  resource_id        = "service/${aws_ecs_cluster.agentcore_poc_ecs_cluster.name}/${aws_ecs_service.agentcore_poc_ecs_service.name}"
  scalable_dimension = "ecs:service:DesiredCount"
  service_namespace  = "ecs"

  tags = merge(local.common_tags, {
    Name           = "${local.common_name_prefix}-agentcore-poc-ecs-target"
    OWResourceName = "${local.ccoe_naming_standards.cloud_provider}-${local.common_name_prefix}-agentcore-poc-ecs-target"
  })
}

resource "aws_appautoscaling_policy" "agentcore_poc_ecs_policy_up" {
  name               = "${local.common_name_prefix}-agentcore-poc-ecs-scale-up"
  policy_type        = "TargetTrackingScaling"
  resource_id        = aws_appautoscaling_target.agentcore_poc_ecs_target.resource_id
  scalable_dimension = aws_appautoscaling_target.agentcore_poc_ecs_target.scalable_dimension
  service_namespace  = aws_appautoscaling_target.agentcore_poc_ecs_target.service_namespace

  target_tracking_scaling_policy_configuration {
    predefined_metric_specification {
      predefined_metric_type = "ECSServiceAverageCPUUtilization"
    }
    target_value       = 70.0
    scale_in_cooldown  = 300
    scale_out_cooldown = 300
  }
}

resource "aws_appautoscaling_policy" "ecs_policy_memory" {
  name               = "${local.common_name_prefix}-agentcore-poc-ecs-scale-memory"
  policy_type        = "TargetTrackingScaling"
  resource_id        = aws_appautoscaling_target.agentcore_poc_ecs_target.resource_id
  scalable_dimension = aws_appautoscaling_target.agentcore_poc_ecs_target.scalable_dimension
  service_namespace  = aws_appautoscaling_target.agentcore_poc_ecs_target.service_namespace
  target_tracking_scaling_policy_configuration {
    predefined_metric_specification {
      predefined_metric_type = "ECSServiceAverageMemoryUtilization"
    }
    target_value       = 80.0
    scale_in_cooldown  = 300
    scale_out_cooldown = 300
  }
}