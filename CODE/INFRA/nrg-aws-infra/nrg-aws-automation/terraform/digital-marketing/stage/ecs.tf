##################################################
# AWS Fargate ecs cluster for NRG Spec Services
##################################################
resource "aws_ecs_cluster" "digital_marketing_svc_ecs_cluster" {
  name = "${local.common_name_prefix}-ecs-cluster"
  setting {
    name  = "containerInsights"
    value = "enabled"
  }

  tags = merge(
    local.common_tags,
    {
      Name           = "${local.common_name_prefix}-ecs-cluster"
      OWResourceName = "${local.ccoe_naming_standards.cloud_provider}-${local.common_name_prefix}-ecs-cluster"
    }
  )
}

resource "aws_ecs_cluster_capacity_providers" "digital_marketing_svc" {
  cluster_name = aws_ecs_cluster.digital_marketing_svc_ecs_cluster.name

  capacity_providers = local.ecs_cluster_capacity_providers.available_providers

  default_capacity_provider_strategy {
    base              = local.ecs_cluster_capacity_providers.default_base
    weight            = local.ecs_cluster_capacity_providers.default_weight
    capacity_provider = local.ecs_cluster_capacity_providers.default_provider
  }
}