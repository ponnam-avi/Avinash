####################
# Subnet group for the temporary basic customer data store
####################
resource "aws_elasticache_subnet_group" "homeprotection_prod_nrgp_hpwl_redis_esg" {
  name       = "${local.brand}-${local.project}-${local.environment}-redis-subnet-grp"
  subnet_ids = values(data.terraform_remote_state.infrastructure_homeprotection_prod.outputs.nrgp_hpwl_cache_subnets)

  tags = merge(local.common_tags, {
    Name = "${local.common_name_prefix}-redis-subnet-group"
  })
}

####################
# Redis cluster to temporarily store payment tokens
####################
resource "aws_elasticache_replication_group" "homeprotection_prod_nrgp_hpwl_redis_cluster" {
  replication_group_id = "${local.brand}-${local.project}-${local.environment}-redis-replication-group"
  description          = "NRGP HPWL Clustered cache instance"

  security_group_ids          = [aws_security_group.homeprotection_prod_nrgp_hpwl_redis_sg.id]
  subnet_group_name           = aws_elasticache_subnet_group.homeprotection_prod_nrgp_hpwl_redis_esg.name

  multi_az_enabled     = true
  num_cache_clusters   = local.customer_cache_instance.node_count
  node_type            = local.customer_cache_instance.node_type
  port                 = local.customer_cache_instance.port
  parameter_group_name = local.customer_cache_instance.parameter_group
  engine               = local.customer_cache_instance.engine
  engine_version       = local.customer_cache_instance.version
  maintenance_window   = local.customer_cache_instance.maintenance_window

  apply_immediately          = true
  automatic_failover_enabled = true

  tags = merge(local.common_tags, {
    Name = "${local.common_name_prefix}-redis"
  })
}
