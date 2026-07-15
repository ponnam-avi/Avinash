## Aurora MySQL Serverless v2 db

resource "aws_rds_cluster" "call_retrieval_aurora_mysqlv2_serverless" {
  cluster_identifier      = "aurora-mysqlv2-cluster-${local.brand}-${local.project}-${local.environment}"
  engine                  = local.rds_call_retrieval_cluster.engine
  engine_mode             = local.rds_call_retrieval_cluster.engine_mode
  engine_version          = local.rds_call_retrieval_cluster.engine_version
  db_cluster_parameter_group_name = aws_rds_cluster_parameter_group.call_retrieval_cluster_parameter_group.name
  database_name           = "${local.brand}_${replace(local.project, "-", "_")}_${replace(local.app_display_name, "-", "_")}_db"
  availability_zones      = slice(keys(data.terraform_remote_state.infrastructure_workspace.outputs.pci_db_subnets), 0, local.rds_call_retrieval_cluster.availability_zone_count)				
  master_username         = local.call_retrieval_admin_secrets.rds_master_username
  master_password         = local.call_retrieval_admin_secrets.rds_master_password
  skip_final_snapshot     = local.rds_call_retrieval_cluster.skip_final_snapshot  
  backup_retention_period = local.rds_call_retrieval_cluster.backup_retention_period  # Specify backup retention period in days
  storage_encrypted       = local.rds_call_retrieval_cluster.storage_encrypted
  enabled_cloudwatch_logs_exports = local.rds_call_retrieval_cluster.logs_to_send_cloudwatch
  vpc_security_group_ids  = [aws_security_group.db_sg.id]   
  db_subnet_group_name    = aws_db_subnet_group.db_subnet_group.name
  serverlessv2_scaling_configuration  {   
    min_capacity             = local.rds_call_retrieval_cluster.scaling_config.min_capacity  
    max_capacity             = local.rds_call_retrieval_cluster.scaling_config.max_capacity       
  }

  # The secret must be created and json encoded before we create cluster
  depends_on = [
    aws_secretsmanager_secret_version.admin_secrets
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


resource "aws_rds_cluster_instance" "call_retrieval_aurora_mysqlv2_cluster_instances" {  
  count                   = 2
  identifier              = "aurora-mysqlv2-cluster-${local.project}-${local.environment}-db-${count.index}"
  cluster_identifier      = aws_rds_cluster.call_retrieval_aurora_mysqlv2_serverless.id  
  db_parameter_group_name = aws_db_parameter_group.call_retrieval_db_parameter_group.name  
  instance_class          = local.rds_call_retrieval_cluster.instance_class
  engine                  = aws_rds_cluster.call_retrieval_aurora_mysqlv2_serverless.engine
  engine_version          = aws_rds_cluster.call_retrieval_aurora_mysqlv2_serverless.engine_version
  db_subnet_group_name    = aws_db_subnet_group.db_subnet_group.name
  ca_cert_identifier      = local.rds_call_retrieval_cluster.ca_cert_identifier
  apply_immediately       = local.rds_call_retrieval_cluster.apply_immediately
  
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
      Name           = "${local.common_name_prefix}-rds-instance"
      OWResourceName = "${local.ccoe_naming_standards.cloud_provider}-${local.common_name_prefix}-rds-instance"
    }
  )
}

resource "aws_db_subnet_group" "db_subnet_group" {
  name       = "call-retrieval-aurora-mysqlv2-cluster-subnet-group"
  subnet_ids = values(data.terraform_remote_state.infrastructure_workspace.outputs.pci_db_subnets)

  tags = merge(
    local.common_tags,
    {
      Name           = "${local.common_name_prefix}-rds-instance-subnet-group"
      OWResourceName = "${local.ccoe_naming_standards.cloud_provider}-${local.common_name_prefix}-rds-instance-subnet-group"
    }
  )
}


########################
## AWS RDS Proxy
########################
resource "aws_db_proxy" "call_retrieval_rds_proxy" {
  name                   = "rds-proxy-${local.brand}-${local.project}-${local.environment}"
  debug_logging          = local.rds_proxy.debug_logging
  engine_family          = local.rds_proxy.engine_family
  idle_client_timeout    = local.rds_proxy.idle_client_timeout
  require_tls            = local.rds_proxy.require_tls
  role_arn               = module.nrg_pci_lambda_execution_role.role_arn
  vpc_security_group_ids = [aws_security_group.db_sg.id]
  vpc_subnet_ids         = slice(values(data.terraform_remote_state.infrastructure_workspace.outputs.pci_db_subnets), 0, local.rds_call_retrieval_cluster.availability_zone_count)

  auth {
    auth_scheme = "SECRETS"
    description = "Auth based on DB App username & password"
    iam_auth    = "DISABLED"
    secret_arn  = aws_secretsmanager_secret.call_retrieval_rds_cluster_app_db_secret_tf.arn
  }

  # The RDS Cluster must be created before we create RDS Proxy
  depends_on = [
    aws_rds_cluster.call_retrieval_aurora_mysqlv2_serverless,
    aws_rds_cluster_instance.call_retrieval_aurora_mysqlv2_cluster_instances
  ]

  tags = merge(
    local.common_tags,
    {
      Name           = "${local.common_name_prefix}-rds-proxy"
      OWResourceName = "${local.ccoe_naming_standards.cloud_provider}-${local.common_name_prefix}-rds-proxy"
    }
  )
}

resource "aws_db_proxy_default_target_group" "call_retrieval_rds_proxy_target_group" {
  db_proxy_name = aws_db_proxy.call_retrieval_rds_proxy.name

  connection_pool_config {
    connection_borrow_timeout    = local.rds_proxy.connection_pool_config.connection_borrow_timeout
    init_query                   = local.rds_proxy.connection_pool_config.init_query
    max_connections_percent      = local.rds_proxy.connection_pool_config.max_connections_percent
    max_idle_connections_percent = local.rds_proxy.connection_pool_config.max_idle_connections_percent
    session_pinning_filters      = local.rds_proxy.connection_pool_config.session_pinning_filters
  }

  # The RDS Cluster must be created before we create RDS Proxy Target Group
  depends_on = [
    aws_rds_cluster.call_retrieval_aurora_mysqlv2_serverless,
    aws_rds_cluster_instance.call_retrieval_aurora_mysqlv2_cluster_instances
  ]
}

resource "aws_db_proxy_target" "call_retrieval_rds_proxy_target" {
  db_cluster_identifier = aws_rds_cluster.call_retrieval_aurora_mysqlv2_serverless.id
  db_proxy_name         = aws_db_proxy.call_retrieval_rds_proxy.name
  target_group_name     = aws_db_proxy_default_target_group.call_retrieval_rds_proxy_target_group.name

  # The RDS Cluster must be created before we create RDS Proxy Target Group
  depends_on = [
    aws_rds_cluster.call_retrieval_aurora_mysqlv2_serverless,
    aws_rds_cluster_instance.call_retrieval_aurora_mysqlv2_cluster_instances
  ]
}


resource "aws_rds_cluster_parameter_group" "call_retrieval_cluster_parameter_group" {
  name        = "${local.brand}-${local.project}-${local.environment}-cluster-parameter-group"
  family      = local.rds_call_retrieval_cluster.family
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

resource "aws_db_parameter_group" "call_retrieval_db_parameter_group" {
  name   = "${local.brand}-${local.project}-${local.environment}-db-parameter-group"
  family = local.rds_call_retrieval_cluster.family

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
