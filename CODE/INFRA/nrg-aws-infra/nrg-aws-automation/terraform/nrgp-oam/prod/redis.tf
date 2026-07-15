####################
# Subnet group for the Redis API cache
####################
resource "aws_elasticache_subnet_group" "nrg_nrgp_oam_prod_elasticache_esg" {
  name       = "${local.common_name_prefix}-elasticache"
  subnet_ids = values(data.terraform_remote_state.infrastructure_homeprotection_prod.outputs.nrgp_hpwl_cache_subnets)

  tags = merge(
    local.common_tags,
    {
      Name           = "${local.common_name_prefix}-elasticache"
      OWResourceName = "${local.resource_name_prefix}-elasticache-subnet-group"
    }
  )
}

####################
# Redis instance for the API cache
####################
resource "aws_elasticache_replication_group" "nrg_nrgp_oam_prod_redis_api_cache" {
  replication_group_id = "${local.common_name_prefix}-redis-api-cache-group"
  description          = "NRGP OAM Clustered API cache instance"

  security_group_ids = [aws_security_group.nrg_nrgp_oam_prod_redis_api_cache_sg.id]
  subnet_group_name  = aws_elasticache_subnet_group.nrg_nrgp_oam_prod_elasticache_esg.name

  num_cache_clusters    = local.api_cache_instance.node_count
  node_type             = local.api_cache_instance.node_type
  port                  = local.api_cache_instance.port
  parameter_group_name  = local.api_cache_instance.parameter_group
  engine                = local.api_cache_instance.engine
  engine_version        = local.api_cache_instance.version
  maintenance_window    = local.api_cache_instance.maintenance_window
  multi_az_enabled      = local.api_cache_instance.multi_az

  apply_immediately          = true
  automatic_failover_enabled = true

  tags = merge(
    local.common_tags,
    {
      Name           = "${local.common_name_prefix}-api-cache"
      OWResourceName = "${local.resource_name_prefix}-redis-api-cache"
    }
  )
}
