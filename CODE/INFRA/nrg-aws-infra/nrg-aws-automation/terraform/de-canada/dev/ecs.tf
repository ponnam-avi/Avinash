##################################################
# AWS Fargate ecs cluster for NRG Spec Services
##################################################
resource "aws_ecs_cluster" "de_canada_nrg_spec_svc_ecs_cluster" {
  name = "${local.common_name_prefix}-spec-svc-ecs-cluster"
  setting {
    name  = "containerInsights"
    value = "enabled"
  }

  tags = merge(
    local.common_tags,
    {
      Name           = "${local.common_name_prefix}-spec-svc-ecs-cluster"
      OWResourceName = "${local.ccoe_naming_standards.cloud_provider}-${local.common_name_prefix}-spec-svc-ecs-cluster"
    }
  )
}

moved {
  from = aws_ecs_cluster_capacity_providers.de_canada_nrg_spec_svc_cluster_capacity_provider
  to   = aws_ecs_cluster_capacity_providers.de_canada_nrg_spec_svc
}

resource "aws_ecs_cluster_capacity_providers" "de_canada_nrg_spec_svc" {
  cluster_name = aws_ecs_cluster.de_canada_nrg_spec_svc_ecs_cluster.name

  capacity_providers = local.ecs_cluster_capacity_providers.available_providers

  default_capacity_provider_strategy {
    base              = local.ecs_cluster_capacity_providers.default_base
    weight            = local.ecs_cluster_capacity_providers.default_weight
    capacity_provider = local.ecs_cluster_capacity_providers.default_provider
  }
}