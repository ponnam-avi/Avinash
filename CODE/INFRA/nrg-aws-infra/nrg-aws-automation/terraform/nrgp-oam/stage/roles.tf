####################
# Assume role policy for ECS execution and task roles
####################
data "aws_iam_policy_document" "nrg_nrgp_oam_stage_ecs_tasks_assume_role_policy" {
  statement {
    effect  = "Allow"
    actions = ["sts:AssumeRole"]

    principals {
      type        = "Service"
      identifiers = [
        "ecs-tasks.amazonaws.com"
      ]
    }
  }
}

####################
# ECS task execution role
####################
resource "aws_iam_role" "nrg_nrgp_oam_stage_ecs_task_execution_role" {
  name        = "${local.company}-${local.brand}-${local.project}-ecs-task-execition-role-${local.environment}"
  description = "ECS task execution role"

  assume_role_policy = data.aws_iam_policy_document.nrg_nrgp_oam_stage_ecs_tasks_assume_role_policy.json
}

resource "aws_iam_role_policy_attachment" "nrg_nrgp_oam_stage_ecs_task_execution_role" {
  policy_arn = "arn:aws:iam::aws:policy/service-role/AmazonECSTaskExecutionRolePolicy"
  role       = aws_iam_role.nrg_nrgp_oam_stage_ecs_task_execution_role.id
}

resource "aws_iam_role_policy" "nrg_nrgp_oam_stage_ecs_task_execution_role" {
  name   = "${local.company}-${local.brand}-${local.project}-ecs-task-execition-role-${local.environment}"
  role   = aws_iam_role.nrg_nrgp_oam_stage_ecs_task_execution_role.id
  policy = jsonencode({
    Version   = "2012-10-17"
    Statement = [
      {
        Action   = local.ecs_task_execution_role_ssm_actions
        Effect   = "Allow"
        Resource = "arn:aws:ssm:${local.aws_region}:${local.aws_account_id.homeprotection_stage}:parameter/*"
      }
    ]
  })
}

####################
# ECS task role
####################
resource "aws_iam_role" "nrg_nrgp_oam_stage_ecs_task_role" {
  name        = "${local.company}-${local.brand}-${local.project}-ecs-task-role-${local.environment}"
  description = "ECS task role"

  assume_role_policy = data.aws_iam_policy_document.nrg_nrgp_oam_stage_ecs_tasks_assume_role_policy.json
}

resource "aws_iam_role_policy" "nrg_nrgp_oam_stage_ecs_task_role" {
  name   = "${local.company}-${local.brand}-${local.project}-ecs-task-role-${local.environment}"
  role   = aws_iam_role.nrg_nrgp_oam_stage_ecs_task_role.id
  policy = jsonencode({
    Version   = "2012-10-17"
    Statement = [
      {
        Action   = local.ecs_task_role_ses_actions
        Effect   = "Allow"
        Resource = "arn:aws:ses:${local.aws_region}:${local.aws_account_id.homeprotection_stage}:identity/*"
      },
      {
        Action   = local.ecs_task_role_cognito_actions
        Effect   = "Allow"
        Resource = "arn:aws:cognito-idp:${local.aws_region}:${local.aws_account_id.homeprotection_stage}:userpool/*"
      }
    ]
  })
}

####################
# Assume role policy for Cognito CloudWatch logging
####################
resource "aws_iam_role" "nrg_nrgp_oam_stage_cognito_logging_role" {
  name        = "${local.company}-${local.brand}-${local.project}-cognito-logging-role-${local.environment}"
  description = "Cognito CloudWatch Logging Role"

  assume_role_policy = data.aws_iam_policy_document.nrg_nrgp_oam_stage_cognito_logging_role_policy.json
}

resource "aws_iam_role_policy" "nrg_nrgp_oam_stage_cognito_logging_role_policy" {
  name   = "${local.company}-${local.brand}-${local.project}-cognito-logging-role-${local.environment}"
  role   = aws_iam_role.nrg_nrgp_oam_stage_cognito_logging_role.id
  policy = jsonencode({
    Version   = "2012-10-17"
    Statement = [
      {
        Action   = local.cognito_logging_role_actions
        Effect   = "Allow"
        Resource = "arn:aws:logs:${local.aws_region}:${local.aws_account_id.homeprotection_stage}:log-group:/aws/cognito/*"
      }
    ]
  })
}

data "aws_iam_policy_document" "nrg_nrgp_oam_stage_cognito_logging_role_policy" {
  statement {
    effect  = "Allow"
    actions = ["sts:AssumeRole"]

    principals {
      type        = "Service"
      identifiers = [
        "cognito-idp.amazonaws.com"
      ]
    }
  }
}
