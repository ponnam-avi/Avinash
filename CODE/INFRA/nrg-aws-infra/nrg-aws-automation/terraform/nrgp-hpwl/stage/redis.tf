####################
# Subnet group for the temporary basic customer data store
####################
resource "aws_elasticache_subnet_group" "homeprotection_stage_nrgp_hpwl_redis_esg" {
  name       = "${local.brand}-${local.project}-${local.environment}-redis-subnet-grp"
  subnet_ids = values(data.terraform_remote_state.infrastructure_homeprotection_stage.outputs.nrgp_hpwl_cache_subnets)

  tags = merge(local.common_tags, {
    Name = "${local.common_name_prefix}-redis-subnet-group"
  })
}

####################
# Redis instance to temporarily store basic customer data
####################
resource "aws_elasticache_cluster" "homeprotection_stage_nrgp_hpwl_redis" {
  cluster_id           = "${local.brand}-${local.project}-${local.environment}-redis-cluster"
  engine               = local.customer_cache_instance.engine
  node_type            = local.customer_cache_instance.node_type
  num_cache_nodes      = local.customer_cache_instance.node_count
  parameter_group_name = local.customer_cache_instance.parameter_group
  engine_version       = local.customer_cache_instance.version
  port                 = local.customer_cache_instance.port
  maintenance_window   = local.customer_cache_instance.maintenance_window
  security_group_ids   = [aws_security_group.homeprotection_stage_nrgp_hpwl_redis_sg.id]
  apply_immediately    = true
  subnet_group_name    = aws_elasticache_subnet_group.homeprotection_stage_nrgp_hpwl_redis_esg.name

  tags = merge(local.common_tags, {
    Name = "${local.common_name_prefix}-redis"
  })
}
