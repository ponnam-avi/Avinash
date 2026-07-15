####################
# Security group for ECS services
####################
resource "aws_security_group" "nrg_nrgp_oam_stage_ecs_service_sg" {
  name   = "${local.brand}-${local.project}-ecs-service-${local.environment}"
  vpc_id = data.terraform_remote_state.infrastructure_homeprotection_stage.outputs.vpc_id

  ingress {
    protocol        = "tcp"
    from_port       = 0
    to_port         = 65535
    security_groups = [aws_security_group.nrg_nrgp_oam_stage_ecs_alb_sg.id]
  }

  egress {
    protocol    = "-1"
    from_port   = 0
    to_port     = 0
    cidr_blocks = ["0.0.0.0/0"]
  }

  tags = merge(local.common_tags, {
    Name           = "${local.common_name_prefix}-ecs-service-sg"
    OWResourceName = "${local.resource_name_prefix}-ecs-service-sg"
  })
}

####################
# Security group for internal ALB forwarding traffic to ECS services
####################
resource "aws_security_group" "nrg_nrgp_oam_stage_ecs_alb_sg" {
  name   = "${local.brand}-${local.project}-ecs-alb-${local.environment}"
  vpc_id = data.terraform_remote_state.infrastructure_homeprotection_stage.outputs.vpc_id

  ingress {
    protocol    = "tcp"
    from_port   = 80
    to_port     = 80
    cidr_blocks = ["0.0.0.0/0"]
  }

  ingress {
    protocol    = "tcp"
    from_port   = 443
    to_port     = 443
    cidr_blocks = ["0.0.0.0/0"]
  }

  tags = merge(local.common_tags, {
    Name           = "${local.common_name_prefix}-ecs-alb-sg"
    OWResourceName = "${local.resource_name_prefix}-ecs-alb-sg"
  })
}

####################
# Security group rule definition outside ALB security group to avoid circular references with ECS security group
####################
resource "aws_security_group_rule" "nrg_nrgp_oam_stage_ecs_alb_sg_egress" {
  security_group_id        = aws_security_group.nrg_nrgp_oam_stage_ecs_alb_sg.id
  type                     = "egress"
  protocol                 = "tcp"
  from_port                = 0
  to_port                  = 65535
  source_security_group_id = aws_security_group.nrg_nrgp_oam_stage_ecs_service_sg.id
}

####################
# Security group for Redis API cache instance
####################
resource "aws_security_group" "nrg_nrgp_oam_stage_redis_api_cache_sg" {
  name   = "${local.brand}-${local.project}-redis-api-cache-${local.environment}"
  vpc_id = data.terraform_remote_state.infrastructure_homeprotection_stage.outputs.vpc_id

  ingress {
    protocol        = "tcp"
    from_port       = 6379
    to_port         = 6379
    security_groups = [
      aws_security_group.nrg_nrgp_oam_stage_ecs_service_sg.id,
      aws_security_group.nrg_nrgp_oam_stage_lambda_sg.id
    ]
  }

  egress {
    protocol    = "-1"
    from_port   = 0
    to_port     = 0
    cidr_blocks = ["0.0.0.0/0"]
  }

  tags = merge(local.common_tags, {
    Name           = "${local.common_name_prefix}-redis-api-cache-sg"
    OWResourceName = "${local.resource_name_prefix}-redis-api-cache-sg"
  })
}

####################
# Security group for Lambda functions
####################
resource "aws_security_group" "nrg_nrgp_oam_stage_lambda_sg" {
  name   = "${local.brand}-${local.project}-lambda-${local.environment}"
  vpc_id = data.terraform_remote_state.infrastructure_homeprotection_stage.outputs.vpc_id

  ingress {
    protocol  = "tcp"
    from_port = 443
    to_port   = 443
    cidr_blocks = [local.nrg_network_cidr]
  }

  egress {
    protocol    = "-1"
    from_port   = 0
    to_port     = 0
    cidr_blocks = ["0.0.0.0/0"]
  }

  tags = merge(local.common_tags, {
    Name           = "${local.common_name_prefix}-lambda-sg"
    OWResourceName = "${local.resource_name_prefix}-lambda-sg"
  })
}
