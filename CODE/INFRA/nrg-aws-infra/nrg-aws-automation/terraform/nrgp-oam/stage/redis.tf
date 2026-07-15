####################
# Subnet group for the Redis API cache
####################
resource "aws_elasticache_subnet_group" "nrg_nrgp_oam_stage_elasticache_esg" {
  name       = "${local.common_name_prefix}-elasticache"
  subnet_ids = values(data.terraform_remote_state.infrastructure_homeprotection_stage.outputs.nrgp_hpwl_cache_subnets)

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
resource "aws_elasticache_cluster" "nrg_nrgp_oam_stage_redis_api_cache" {
  cluster_id           = "${local.common_name_prefix}-api-cache"
  engine               = local.api_cache_instance.engine
  node_type            = local.api_cache_instance.node_type
  num_cache_nodes      = local.api_cache_instance.node_count
  parameter_group_name = local.api_cache_instance.parameter_group
  engine_version       = local.api_cache_instance.version
  port                 = local.api_cache_instance.port
  maintenance_window   = local.api_cache_instance.maintenance_window
  security_group_ids   = [aws_security_group.nrg_nrgp_oam_stage_redis_api_cache_sg.id]
  apply_immediately    = true
  subnet_group_name    = aws_elasticache_subnet_group.nrg_nrgp_oam_stage_elasticache_esg.name

  tags = merge(
    local.common_tags,
    {
      Name           = "${local.common_name_prefix}-api-cache"
      OWResourceName = "${local.resource_name_prefix}-redis-api-cache"
    }
  )
}
