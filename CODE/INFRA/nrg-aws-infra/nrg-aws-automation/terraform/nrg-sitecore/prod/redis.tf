resource "aws_elasticache_subnet_group" "nrg_prod_sitecore" {
  name       = "${local.brand}-${local.project}-${local.environment}-redis-subnet-grp"
  subnet_ids = slice(values(data.terraform_remote_state.nrg_prod_infrastructure_workspace.outputs.sitecore_db_subnets), 0, local.redis_cluster.prod.availability_zone_count)

  tags = merge(
    local.common_tags,
    {
      Name           = "${local.common_name_prefix}-redis-subnet-group"
      OWResourceName = "${local.ccoe_naming_standards.cloud_provider}-${local.common_name_prefix}-redis-subnet-group"

  })
}

resource "aws_elasticache_cluster" "nrg_prod_sitecore" {
  cluster_id           = "${local.brand}-${local.project}-${local.environment}-redis-cluster"
  engine               = local.redis_cluster.prod.engine
  node_type            = local.redis_cluster.prod.node_type
  num_cache_nodes      = 1
  parameter_group_name = local.redis_cluster.prod.parameter_group
  engine_version       = local.redis_cluster.prod.engine_version
  port                 = local.redis_cluster.prod.port
  security_group_ids   = [aws_security_group.sitecore_redis_sg.id]
  subnet_group_name    = aws_elasticache_subnet_group.nrg_prod_sitecore.name
  maintenance_window   = local.redis_cluster.prod.maintenance_window

  tags = merge(
    local.common_tags,
    {
      Name           = "${local.common_name_prefix}-redis"
      OWResourceName = "${local.ccoe_naming_standards.cloud_provider}-${local.common_name_prefix}-redis"
    }
  )
}
