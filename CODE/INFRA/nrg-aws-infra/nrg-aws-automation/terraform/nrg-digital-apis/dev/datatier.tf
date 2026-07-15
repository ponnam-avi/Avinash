resource "aws_db_subnet_group" "db_subnet_group" {
  name_prefix = "${local.brand}_${local.project}_dbsg"
  subnet_ids  = slice(values(data.terraform_remote_state.nrg_infrastructure_workspace.outputs.api_db_subnets), 0, local.rds_oe_cluster.availability_zone_count)

  tags = merge(
    local.common_tags,
    {
      Name           = "${local.common_name_prefix}-db-subnet-group"
      OWResourceName = "${local.ccoe_naming_standards.cloud_provider}-${local.common_name_prefix}-db-subnet-group"
  })
}

resource "aws_rds_cluster" "oe_rds_cluster" {
  cluster_identifier              = "aurora-cluster-${local.brand}-${local.project}-${local.environment}"
  engine                          = local.rds_oe_cluster.engine
  engine_version                  = local.rds_oe_cluster.engine_version
  db_cluster_parameter_group_name = aws_rds_cluster_parameter_group.oe_cluster_parameter_group.name
  availability_zones              = slice(keys(data.terraform_remote_state.nrg_infrastructure_workspace.outputs.api_db_subnets), 0, local.rds_oe_cluster.availability_zone_count)
  database_name                   = "${local.brand}_${replace(local.project, "-", "_")}_oe_db"
  master_username                 = local.oe_admin_secrets.rds_master_username
  master_password                 = local.oe_admin_secrets.rds_master_password
  db_subnet_group_name            = aws_db_subnet_group.db_subnet_group.name
  backup_retention_period         = local.rds_oe_cluster.backup_retention_period
  preferred_backup_window         = local.rds_oe_cluster.preferred_backup_window
  skip_final_snapshot             = local.rds_oe_cluster.skip_final_snapshot
  storage_encrypted               = local.rds_oe_cluster.storage_encrypted
  vpc_security_group_ids          = [aws_security_group.oe_db_sg.id]
  enabled_cloudwatch_logs_exports = local.rds_oe_cluster.logs_to_send_cloudwatch
  iam_database_authentication_enabled = true

  # Disabling flag to apply changes immeditely and will use maintenance window. Only set to update Prod pre-launch to set DB instance size
  #apply_immediately flag made into a variable in locals.tf. Set to true for rds cert upgrades. 
  #apply_immediately = false

  # The secret must be created and json encoded before we create cluster
  depends_on = [
    aws_secretsmanager_secret_version.oe_admin_secrets
  ]

  tags = merge(
    local.common_tags,
    {
      Name           = "${local.common_name_prefix}-rds-cluster"
      OWResourceName = "${local.ccoe_naming_standards.cloud_provider}-${local.common_name_prefix}-rds-cluster"
    }
  )
}

resource "aws_rds_cluster_instance" "oe_cluster_instances" {
  count                   = local.rds_oe_cluster.instance_count
  identifier              = "aurora-cluster-${local.project}-${local.environment}-db${count.index}"
  cluster_identifier      = aws_rds_cluster.oe_rds_cluster.id
  db_parameter_group_name = aws_db_parameter_group.oe_db_parameter_group.name
  instance_class          = local.rds_oe_cluster.instance_class
  engine                  = aws_rds_cluster.oe_rds_cluster.engine
  engine_version          = aws_rds_cluster.oe_rds_cluster.engine_version
  db_subnet_group_name    = aws_db_subnet_group.db_subnet_group.name
  ca_cert_identifier      = local.rds_oe_cluster.ca_cert_identifier
  apply_immediately       = local.rds_oe_cluster.apply_immediately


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

resource "aws_db_proxy" "oe_rds_proxy" {
  name                   = "rds-proxy-${local.brand}-${local.project}-${local.environment}"
  debug_logging          = local.rds_proxy.debug_logging
  engine_family          = local.rds_proxy.engine_family
  idle_client_timeout    = local.rds_proxy.idle_client_timeout
  require_tls            = local.rds_proxy.require_tls
  role_arn               = module.digital_api_oe_lambda_execution_role.role_arn
  vpc_security_group_ids = [aws_security_group.oe_db_sg.id]
  vpc_subnet_ids         = slice(values(data.terraform_remote_state.nrg_infrastructure_workspace.outputs.api_db_subnets), 0, local.rds_oe_cluster.availability_zone_count)

  auth {
    auth_scheme = "SECRETS"
    description = "Auth based on OE DB App username & password"
    iam_auth    = "DISABLED"
    secret_arn  = aws_secretsmanager_secret.nrg_digital_api_rds_cluster_oe_app_db_secret_tf.arn
  }

  auth {
    auth_scheme = "SECRETS"
    description = "Auth based on IRW DB App username & password"
    iam_auth    = "DISABLED"
    secret_arn  = aws_secretsmanager_secret.nrg_digital_api_rds_cluster_oe_irw_db_secret_tf.arn
  }

  auth {
    auth_scheme = "SECRETS"
    description = "Auth based on Read dw username & password"
    iam_auth    = "DISABLED"
    secret_arn  = aws_secretsmanager_secret.nrg_digital_api_rds_cluster_oe_dw_read_secret_tf.arn
  }

  auth {
    auth_scheme = "SECRETS"
    description = "Auth based on Read biz username & password"
    iam_auth    = "DISABLED"
    secret_arn  = aws_secretsmanager_secret.nrg_digital_api_rds_cluster_oe_biz_read_secret_tf.arn
  }

  auth {
    auth_scheme = "SECRETS"
    description = "Auth based on Read datalake username & password"
    iam_auth    = "DISABLED"
    secret_arn  = aws_secretsmanager_secret.nrg_digital_datalake_rds_cluster_read_secret_tf.arn
  }

  # The RDS Cluster must be created before we create RDS Proxy
  depends_on = [
    aws_rds_cluster.oe_rds_cluster,
    aws_rds_cluster_instance.oe_cluster_instances
  ]

  tags = merge(
    local.common_tags,
    {
      Name           = "${local.common_name_prefix}-rds-proxy"
      OWResourceName = "${local.ccoe_naming_standards.cloud_provider}-${local.common_name_prefix}-rds-proxy"
    }
  )
}

resource "aws_db_proxy_default_target_group" "oe_rds_proxy_target_group" {
  db_proxy_name = aws_db_proxy.oe_rds_proxy.name

  connection_pool_config {
    connection_borrow_timeout    = local.rds_proxy.connection_pool_config.connection_borrow_timeout
    init_query                   = local.rds_proxy.connection_pool_config.init_query
    max_connections_percent      = local.rds_proxy.connection_pool_config.max_connections_percent
    max_idle_connections_percent = local.rds_proxy.connection_pool_config.max_idle_connections_percent
    session_pinning_filters      = local.rds_proxy.connection_pool_config.session_pinning_filters
  }

  # The RDS Cluster must be created before we create RDS Proxy Target Group
  depends_on = [
    aws_rds_cluster.oe_rds_cluster,
    aws_rds_cluster_instance.oe_cluster_instances
  ]
}

resource "aws_db_proxy_target" "oe_rds_proxy_target" {
  db_cluster_identifier = aws_rds_cluster.oe_rds_cluster.id
  db_proxy_name         = aws_db_proxy.oe_rds_proxy.name
  target_group_name     = aws_db_proxy_default_target_group.oe_rds_proxy_target_group.name

  # The RDS Cluster must be created before we create RDS Proxy Target Group
  depends_on = [
    aws_rds_cluster.oe_rds_cluster,
    aws_rds_cluster_instance.oe_cluster_instances
  ]
}

resource "aws_rds_cluster_parameter_group" "oe_cluster_parameter_group" {
  name        = "${local.brand}-${local.project}-${local.environment}-cluster-parameter-group"
  family      = local.rds_oe_cluster.family
  description = "${local.brand}-${local.project}-${local.environment} RDS default cluster parameter group"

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

resource "aws_db_parameter_group" "oe_db_parameter_group" {
  name   = "${local.brand}-${local.project}-${local.environment}-db-parameter-group"
  family = local.rds_oe_cluster.family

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
