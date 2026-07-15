####################
# ECS cluster
####################
resource "aws_ecs_cluster" "nrg_nrgp_oam_dev_ecs_cluster" {
  for_each = toset(local.application_stacks)
  name     = "${local.common_name_prefix}-${each.key}"

  tags = merge(
    local.common_tags,
    {
      Name = "${local.common_name_prefix}-${each.key}"
      OWResourceName = "${local.resource_name_prefix}-ecs-cluster-${each.key}"
    }
  )
}

####################
# ECR repository
####################
resource "aws_ecr_repository" "nrg_nrgp_oam_dev_ecr_repository" {
  for_each             = toset(local.ecr_repositories)
  name                 = "${local.common_name_prefix}-${each.key}"
  image_tag_mutability = "MUTABLE"
  force_delete         = true

  image_scanning_configuration {
    scan_on_push = true
  }

  tags = merge(
    local.common_tags,
    {
      Name = "${local.common_name_prefix}-${each.key}"
      OWResourceName = "${local.resource_name_prefix}-ecr-repository-${each.key}"
    }
  )
}

####################
# Lifecycle policy for ECR repositores
####################
resource "aws_ecr_lifecycle_policy" "nrg_nrgp_oam_dev_ecr_lifecycle_policy" {
  for_each   = toset(local.ecr_repositories)
  repository = aws_ecr_repository.nrg_nrgp_oam_dev_ecr_repository[each.key].name

  policy = jsonencode({
    rules = [
      {
        rulePriority = 1
        description  = "Keep one untagged image"
        selection    = {
          tagStatus   = "untagged"
          countType   = "imageCountMoreThan"
          countNumber = 1
        }
        action       = {
          type = "expire"
        }
      }
    ]
  })
}

####################
# ECS service definitions
####################
resource "aws_ecs_service" "nrg_nrgp_oam_dev_ecs_service" {
  for_each            = local.application_instances
  name                = "${local.common_name_prefix}-${each.key}"
  cluster             = aws_ecs_cluster.nrg_nrgp_oam_dev_ecs_cluster[each.value.stack].id
  launch_type         = "FARGATE"
  task_definition     = aws_ecs_task_definition.nrg_nrgp_oam_dev_ecs_task[each.key].arn
  scheduling_strategy = "REPLICA"
  desired_count       = local.application_services[each.key].replicas

  network_configuration {
    subnets = values(data.terraform_remote_state.infrastructure_homeprotection_dev.outputs.nrgp_hpwl_ecs_subnets)
    security_groups = [aws_security_group.nrg_nrgp_oam_dev_ecs_service_sg.id]
  }

  load_balancer {
    target_group_arn = aws_lb_target_group.nrg_nrgp_oam_dev_ecs_alb_target_group[each.key].arn
    container_name   = "${local.common_name_prefix}-${each.key}"
    container_port   = local.ecs_container_port
  }

  tags = merge(
    local.common_tags,
    {
      Name = "${local.common_name_prefix}-${each.key}"
      OWResourceName = "${local.resource_name_prefix}-ecs-service-${each.key}"
    }
  )
}

####################
# ECS task definitions
####################
resource "aws_ecs_task_definition" "nrg_nrgp_oam_dev_ecs_task" {
  for_each                 = local.application_instances
  family                   = "${local.common_name_prefix}-${each.key}"
  requires_compatibilities = ["FARGATE"]
  cpu                      = local.application_services[each.key].cpu
  memory                   = local.application_services[each.key].memory
  network_mode             = "awsvpc"
  task_role_arn            = aws_iam_role.nrg_nrgp_oam_dev_ecs_task_role.arn
  execution_role_arn       = aws_iam_role.nrg_nrgp_oam_dev_ecs_task_execution_role.arn

  runtime_platform {
    operating_system_family = "LINUX"
    cpu_architecture        = "X86_64"
  }

  container_definitions = jsonencode([
    {
      name         = "${local.common_name_prefix}-${each.key}"
      image        = format("%s:%s", aws_ecr_repository.nrg_nrgp_oam_dev_ecr_repository[local.application_services[each.key].repository].repository_url, local.application_services[each.key].tag)
      cpu          = local.application_services[each.key].cpu
      memory       = local.application_services[each.key].memory
      essential    = true
      portMappings = [
        {
          containerPort = local.ecs_container_port
          hostPort      = local.ecs_container_port
        }
      ]
      secrets      = [for parameter in each.value.parameters: {
        name      =  upper(parameter)
        valueFrom = "arn:aws:ssm:${local.aws_region}:${local.aws_account_id.homeprotection_dev}:parameter/${local.parameter_prefix}/${local.project}/ecs/${each.key}/${parameter}"
      }]
      logConfiguration = {
        logDriver = "awslogs"
        options = {
          awslogs-group = aws_cloudwatch_log_group.nrg_nrgp_oam_dev_ecs_task_logs[each.key].name
          awslogs-region = local.aws_region
          awslogs-stream-prefix = each.key
        }
      }
    }
  ])

  tags = merge(
    local.common_tags,
    {
      Name = "${local.common_name_prefix}-${each.key}"
      OWResourceName = "${local.resource_name_prefix}-ecs-task-${each.key}"
    }
  )
}

####################
# CloudWatch log groups for ECS tasks
####################
resource "aws_cloudwatch_log_group" "nrg_nrgp_oam_dev_ecs_task_logs" {
  for_each          = local.application_instances
  name              = "${local.common_name_prefix}-ecs-task-${each.key}"
  retention_in_days = 90

  tags = merge(
    local.common_tags,
    {
      Name = "${local.common_name_prefix}-ecs-task-${each.key}"
      OWResourceName = "${local.resource_name_prefix}-ecs-task-log-group-${each.key}"
    }
  )
}
