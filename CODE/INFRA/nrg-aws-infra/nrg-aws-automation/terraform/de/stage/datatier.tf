resource "aws_db_subnet_group" "db_subnet_group" {
  name_prefix = "${local.brand}_${local.account}_dbsg"
  subnet_ids  = slice(values(data.terraform_remote_state.infrastructure_de.outputs.db_subnets), 0, local.rds_de_cluster.availability_zone_count)

  tags = merge(
    local.common_tags,
    {
      Name           = "${local.common_name_prefix}-db-subnet-group"
      OWResourceName = "${local.ccoe_naming_standards.cloud_provider}-${local.common_name_prefix}-db-subnet-group"
  })
}


resource "aws_rds_cluster" "de_aurora_mysqlv2_serverless" {
  cluster_identifier              = "aurora-cluster-${local.brand}-${local.environment}"
  engine                          = local.rds_de_cluster.engine
  engine_mode                     = local.rds_de_cluster.engine_mode
  engine_version                  = local.rds_de_cluster.engine_version
  db_cluster_parameter_group_name = aws_rds_cluster_parameter_group.de_cluster_parameter_group.name
  availability_zones              = slice(keys(data.terraform_remote_state.infrastructure_de.outputs.db_subnets), 0, local.rds_de_cluster.availability_zone_count)
  database_name                   = "${local.brand}_${replace(local.account, "-", "_")}_de_db"
  master_username                 = local.de_admin_secrets.rds_master_username
  master_password                 = local.de_admin_secrets.rds_master_password
  db_subnet_group_name            = aws_db_subnet_group.db_subnet_group.name
  backup_retention_period         = local.rds_de_cluster.backup_retention_period
  # Preferred Backup Window (UTC time)
  preferred_backup_window         = local.rds_de_cluster.preferred_backup_window
  # Preferred Maintenance Window (UTC time)
  preferred_maintenance_window    = local.rds_de_cluster.preferred_maintenance_window
  skip_final_snapshot             = local.rds_de_cluster.skip_final_snapshot
  storage_encrypted               = local.rds_de_cluster.storage_encrypted
  vpc_security_group_ids          = [aws_security_group.de_db_sg.id]
  enabled_cloudwatch_logs_exports = local.rds_de_cluster.logs_to_send_cloudwatch
  performance_insights_enabled    = local.rds_de_cluster.performance_insights_enabled
  performance_insights_retention_period = local.rds_de_cluster.performance_insights_retention_period
  monitoring_interval             = local.rds_de_cluster.monitoring_interval
  monitoring_role_arn             = module.de_rds_enhanced_monitoring_role.role_arn
  
  serverlessv2_scaling_configuration  {   
    min_capacity             = local.rds_de_cluster.scaling_config.min_capacity  
    max_capacity             = local.rds_de_cluster.scaling_config.max_capacity       
  }
  
  # The secret must be created and json encoded before we create cluster
  depends_on = [
    aws_secretsmanager_secret_version.de_admin_secrets
  ]

  lifecycle {
    ignore_changes = [
      engine_version,
      availability_zones,
      master_username,
      master_password,
    ]
  }

  tags = merge(
    local.common_tags,
    {
      Name           = "${local.common_name_prefix}-rds-cluster"
      OWResourceName = "${local.ccoe_naming_standards.cloud_provider}-${local.common_name_prefix}-rds-cluster"
    }
  )
}

resource "aws_rds_cluster_instance" "de_cluster_instances" {
  count                   = local.rds_de_cluster.instance_count
  identifier              = "aurora-cluster-${local.environment}-db${count.index}"
  cluster_identifier      = aws_rds_cluster.de_aurora_mysqlv2_serverless.id
  db_parameter_group_name = aws_db_parameter_group.de_db_parameter_group.name
  instance_class          = local.rds_de_cluster.instance_class
  engine                  = aws_rds_cluster.de_aurora_mysqlv2_serverless.engine
  engine_version          = aws_rds_cluster.de_aurora_mysqlv2_serverless.engine_version
  db_subnet_group_name    = aws_db_subnet_group.db_subnet_group.name
  ca_cert_identifier      = local.rds_de_cluster.ca_cert_identifier
  apply_immediately       = local.rds_de_cluster.apply_immediately
  auto_minor_version_upgrade = local.rds_de_cluster.auto_minor_version_upgrade
  monitoring_interval             = local.rds_de_cluster.monitoring_interval
  monitoring_role_arn             = module.de_rds_enhanced_monitoring_role.role_arn


  # Disabling flag to apply changes immeditely and will use maintenance window. Only set to update Prod pre-launch to set DB instance size
  #apply_immediately = false

  # Updating engine version forces replacement of instances, and they shouldn't be replaced
  # because cluster will update them if engine version is changed
  lifecycle {
    ignore_changes = [
      engine_version
    ]
  }

  tags = merge(
    local.common_tags,
    {
      Name           = "${local.common_name_prefix}-rds-instance${count.index}"
      OWResourceName = "${local.ccoe_naming_standards.cloud_provider}-${local.common_name_prefix}-rds-instance${count.index}"
    }
  )
}

########################
## AWS RDS Proxy
########################
resource "aws_db_proxy" "de_rds_proxy" {
  name                   = "rds-proxy-${local.brand}-${local.environment}"
  debug_logging          = local.rds_proxy.debug_logging
  engine_family          = local.rds_proxy.engine_family
  idle_client_timeout    = local.rds_proxy.idle_client_timeout
  require_tls            = local.rds_proxy.require_tls
  role_arn               = module.de_rds_execution_role.role_arn
  vpc_security_group_ids = [aws_security_group.de_db_sg.id]
  vpc_subnet_ids         = slice(values(data.terraform_remote_state.infrastructure_de.outputs.db_subnets), 0, local.rds_de_cluster.availability_zone_count)

  auth {
    auth_scheme = "SECRETS"
    description = "Auth based on DE DB App username & password"
    iam_auth    = "DISABLED"
    client_password_auth_type = "MYSQL_NATIVE_PASSWORD"
    secret_arn  = aws_secretsmanager_secret.de_rds_cluster_de_app_db_secret_tf.arn
  }
  
  auth {
    auth_scheme                 = "SECRETS"
    description                 = "Auth for de_db_refresh_rwd"
    iam_auth                    = "DISABLED"
    client_password_auth_type   = "MYSQL_NATIVE_PASSWORD"
    secret_arn                  = aws_secretsmanager_secret.de_rds_proxy_de_db_refresh_rwd.arn
  }

  auth {
    auth_scheme = "SECRETS"
    description = "Auth based on Read dw username & password"
    iam_auth    = "DISABLED"
    secret_arn  = aws_secretsmanager_secret.de_db_app_devqa_readonly_secret_tf.arn
  }

  auth {
    auth_scheme = "SECRETS"
    description = "Auth based on Read perf monitor username & password"
    iam_auth    = "DISABLED"
    secret_arn  = aws_secretsmanager_secret.de_db_perf_monitor_secret_tf.arn
  }

  # The RDS Cluster must be created before we create RDS Proxy
  depends_on = [
    aws_rds_cluster.de_aurora_mysqlv2_serverless,
    aws_rds_cluster_instance.de_cluster_instances
  ]

  tags = merge(
    local.common_tags,
    {
      Name           = "${local.common_name_prefix}-rds-proxy"
      OWResourceName = "${local.ccoe_naming_standards.cloud_provider}-${local.common_name_prefix}-rds-proxy"
    }
  )
}

resource "aws_db_proxy_default_target_group" "de_rds_proxy_target_group" {
  db_proxy_name = aws_db_proxy.de_rds_proxy.name

  connection_pool_config {
    connection_borrow_timeout    = local.rds_proxy.connection_pool_config.connection_borrow_timeout
    init_query                   = local.rds_proxy.connection_pool_config.init_query
    max_connections_percent      = local.rds_proxy.connection_pool_config.max_connections_percent
    max_idle_connections_percent = local.rds_proxy.connection_pool_config.max_idle_connections_percent
    session_pinning_filters      = local.rds_proxy.connection_pool_config.session_pinning_filters
  }

  # The RDS Cluster must be created before we create RDS Proxy Target Group
  depends_on = [
    aws_rds_cluster.de_aurora_mysqlv2_serverless,
    aws_rds_cluster_instance.de_cluster_instances
  ]
}

resource "aws_db_proxy_target" "de_rds_proxy_target" {
  db_cluster_identifier = aws_rds_cluster.de_aurora_mysqlv2_serverless.id
  db_proxy_name         = aws_db_proxy.de_rds_proxy.name
  target_group_name     = aws_db_proxy_default_target_group.de_rds_proxy_target_group.name

  # The RDS Cluster must be created before we create RDS Proxy Target Group
  depends_on = [
    aws_rds_cluster.de_aurora_mysqlv2_serverless,
    aws_rds_cluster_instance.de_cluster_instances
  ]
}

resource "aws_rds_cluster_parameter_group" "de_cluster_parameter_group" {
  name        = "${local.brand}-${local.environment}-cluster-parameter-group"
  family      = local.rds_de_cluster.family
  description = "${local.brand}-${local.account}-${local.environment} RDS default cluster parameter group"

  dynamic "parameter" {
    for_each = local.rds_cluster_parameters
    content {
      name         = parameter.value.name
      value        = parameter.value.value
      apply_method = parameter.value.apply_method
    }
  }

  tags = merge(
    local.common_tags,
    {
      Name           = "${local.common_name_prefix}-rds-cluster-parameter-group"
      OWResourceName = "${local.ccoe_naming_standards.cloud_provider}-${local.common_name_prefix}-rds-cluster-parameter-group"
    }
  )
}

resource "aws_db_parameter_group" "de_db_parameter_group" {
  name   = "${local.brand}-${local.environment}-db-parameter-group"
  family = local.rds_de_cluster.family

  dynamic "parameter" {
    for_each = local.rds_db_parameters
    content {
      name         = parameter.value.name
      value        = parameter.value.value
      apply_method = parameter.value.apply_method
    }
  }

  tags = merge(
    local.common_tags,
    {
      Name           = "${local.common_name_prefix}-rds-db-parameter-group"
      OWResourceName = "${local.ccoe_naming_standards.cloud_provider}-${local.common_name_prefix}-rds-db-parameter-group"
    }
  )
}