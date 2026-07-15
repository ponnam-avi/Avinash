
##################################################
# AWS Fargate ecs cluster for PCI 4.0
##################################################
resource "aws_ecs_cluster" "nrg_pci_ecs_cluster" {
  name = "${local.common_name_prefix}-pci-ecs-cluster"
  setting {
    name  = "containerInsights"
    value = "enabled"
  }

  tags = merge(
    local.common_tags,
    {
      Name           = "${local.common_name_prefix}-pci-ecs-cluster"
      OWResourceName = "${local.ccoe_naming_standards.cloud_provider}-${local.common_name_prefix}-pci-ecs-cluster"
    }
  )
}

resource "aws_ecs_cluster_capacity_providers" "nrg_pci" {
  cluster_name = aws_ecs_cluster.nrg_pci_ecs_cluster.name

  capacity_providers = local.ecs_cluster_capacity_providers.available_providers

  default_capacity_provider_strategy {
    base              = local.ecs_cluster_capacity_providers.default_base
    weight            = local.ecs_cluster_capacity_providers.default_weight
    capacity_provider = local.ecs_cluster_capacity_providers.default_provider
  }
}