resource "aws_elasticache_subnet_group" "nrg_sandbox_sitecore" {
  name       = "${local.brand}-${local.project}-${local.environment}-redis-subnet-grp"
  subnet_ids = slice(values(data.terraform_remote_state.nrg_sandbox_infrastructure_workspace.outputs.sitecore_db_subnets), 0, local.redis_cluster.sandbox.availability_zone_count)

  tags = merge(local.common_tags, {
    Name = "${local.common_name_prefix}-redis-subnet-group"
  })
}

resource "aws_elasticache_cluster" "nrg_sandbox_sitecore" {
  cluster_id           = "${local.brand}-${local.project}-${local.environment}-redis-cluster"
  engine               = local.redis_cluster.sandbox.engine
  node_type            = local.redis_cluster.sandbox.node_type
  num_cache_nodes      = 1
  parameter_group_name = "default.redis3.2"
  engine_version       = local.redis_cluster.sandbox.engine_version
  port                 = local.redis_cluster.sandbox.port
  security_group_ids   = [aws_security_group.sitecore_redis_sg.id]
  subnet_group_name    = aws_elasticache_subnet_group.nrg_sandbox_sitecore.name
  maintenance_window   = local.redis_cluster.sandbox.maintenance_window

  tags = merge(
    local.common_tags,
    {
      Name           = "${local.common_name_prefix}-redis"
      OWResourceName = "${local.ccoe_naming_standards.cloud_provider}-${local.common_name_prefix}-redis"
    }
  )
}
