resource "aws_db_subnet_group" "db_subnet_group" {
  name_prefix = "${local.brand}_${local.project}_dbsg"
  subnet_ids  = slice(values(data.terraform_remote_state.nrg_stage_infrastructure_workspace.outputs.sitecore_db_subnets), 0, local.rds_sitecore.stage.availability_zone_count)

  tags = merge(
    local.common_tags,
    {
      Name           = "${local.common_name_prefix}-db-subnet-group"
      OWResourceName = "${local.ccoe_naming_standards.cloud_provider}-${local.common_name_prefix}-db-subnet-group"
    }
  )
}

####################
# Create Sitecore Main DB
####################
resource "aws_db_instance" "sitecore_rds_instance" {
  identifier                          = "mssql-${local.brand}-${local.project}-${local.environment}"
  engine                              = local.rds_sitecore.stage.engine
  engine_version                      = local.rds_sitecore.stage.engine_version
  license_model                       = local.rds_sitecore.stage.license_model
  db_subnet_group_name                = aws_db_subnet_group.db_subnet_group.name
  username                            = local.rds_sitecore_master_db_credentials.username
  password                            = local.rds_sitecore_master_db_credentials.password
  instance_class                      = local.rds_sitecore.stage.instance_class
  allocated_storage                   = local.rds_sitecore.stage.allocated_storage
  max_allocated_storage               = local.rds_sitecore.stage.max_allocated_storage
  allow_major_version_upgrade         = local.rds_sitecore.stage.allow_major_version_upgrade
  apply_immediately                   = false
  auto_minor_version_upgrade          = local.rds_sitecore.stage.auto_minor_version_upgrade
  backup_retention_period             = local.rds_sitecore.stage.backup_retention_period
  backup_window                       = local.rds_sitecore.stage.backup_window
  character_set_name                  = local.rds_sitecore.stage.character_set_name
  deletion_protection                 = local.rds_sitecore.stage.deletion_protection
  enabled_cloudwatch_logs_exports     = local.rds_sitecore.stage.enabled_cloudwatch_logs_exports
  iam_database_authentication_enabled = local.rds_sitecore.stage.iam_database_authentication_enabled
  # Not set for Stage environment and conflicts w/ gp2 storage type
  # iops                            = local.rds_sitecore.stage.iops
  maintenance_window     = local.rds_sitecore.stage.maintenance_window
  monitoring_interval    = local.rds_sitecore.stage.monitoring_interval
  monitoring_role_arn    = module.nrg_rds_enhanced_monitoring_role_stage.role_arn
  multi_az               = local.rds_sitecore.stage.multi_az
  parameter_group_name   = aws_db_parameter_group.sitecore_db_parameter_group.name
  port                   = local.rds_sitecore.stage.port
  publicly_accessible    = local.rds_sitecore.stage.publicly_accessible
  skip_final_snapshot    = local.rds_sitecore.stage.skip_final_snapshot
  storage_encrypted      = local.rds_sitecore.stage.storage_encrypted
  storage_type           = local.rds_sitecore.stage.storage_type
  timezone               = local.rds_sitecore.stage.timezone
  vpc_security_group_ids = [aws_security_group.sitecore_db_sg.id]

  # The secret must be created and json encoded before we create cluster
  depends_on = [
    aws_secretsmanager_secret_version.sitecore_db_creds_secret_version
  ]

  tags = merge(
    local.common_tags,
    {
      Name           = "${local.common_name_prefix}-rds-main-db"
      OWResourceName = "${local.ccoe_naming_standards.cloud_provider}-${local.common_name_prefix}-rds-main-db"
    }
  )
}

resource "aws_db_parameter_group" "sitecore_db_parameter_group" {
  name   = "${local.brand}-${local.project}-${local.environment}-main-db-parameter-group"
  family = local.rds_sitecore.stage.family

  dynamic "parameter" {
    for_each = local.rds_sitecore_db_parameters.stage
    content {
      name         = parameter.value.name
      value        = parameter.value.value
      apply_method = parameter.value.apply_method
    }
  }

  tags = merge(
    local.common_tags,
    {
      Name           = "${local.common_name_prefix}-rds-main-db-parameter-group"
      OWResourceName = "${local.ccoe_naming_standards.cloud_provider}-${local.common_name_prefix}-rds-main-db-parameter-group"
    }
  )
}

####################
# Create Sitecore WWW DB
####################
resource "aws_db_instance" "www_rds_instance" {
  identifier                          = "mssql-${local.brand}-${local.project}-www-${local.environment}"
  engine                              = local.rds_www.stage.engine
  engine_version                      = local.rds_www.stage.engine_version
  license_model                       = local.rds_www.stage.license_model
  db_subnet_group_name                = aws_db_subnet_group.db_subnet_group.name
  username                            = local.rds_www_master_db_credentials.username
  password                            = local.rds_www_master_db_credentials.password
  instance_class                      = local.rds_www.stage.instance_class
  allocated_storage                   = local.rds_www.stage.allocated_storage
  max_allocated_storage               = local.rds_www.stage.max_allocated_storage
  allow_major_version_upgrade         = local.rds_www.stage.allow_major_version_upgrade
  apply_immediately                   = false
  auto_minor_version_upgrade          = local.rds_www.stage.auto_minor_version_upgrade
  backup_retention_period             = local.rds_www.stage.backup_retention_period
  backup_window                       = local.rds_www.stage.backup_window
  character_set_name                  = local.rds_www.stage.character_set_name
  deletion_protection                 = local.rds_www.stage.deletion_protection
  enabled_cloudwatch_logs_exports     = local.rds_www.stage.enabled_cloudwatch_logs_exports
  iam_database_authentication_enabled = local.rds_www.stage.iam_database_authentication_enabled
  # Not set for Stage environment and conflicts w/ gp2 storage type
  # iops                            = local.rds_www.stage.iops
  maintenance_window     = local.rds_www.stage.maintenance_window
  monitoring_interval    = local.rds_www.stage.monitoring_interval
  monitoring_role_arn    = module.nrg_rds_enhanced_monitoring_role_stage.role_arn
  multi_az               = local.rds_www.stage.multi_az
  parameter_group_name   = aws_db_parameter_group.www_db_parameter_group.name
  port                   = local.rds_www.stage.port
  publicly_accessible    = local.rds_www.stage.publicly_accessible
  skip_final_snapshot    = local.rds_sitecore.stage.skip_final_snapshot
  storage_encrypted      = local.rds_www.stage.storage_encrypted
  storage_type           = local.rds_www.stage.storage_type
  timezone               = local.rds_www.stage.timezone
  vpc_security_group_ids = [aws_security_group.sitecore_db_sg.id]

  # The secret must be created and json encoded before we create cluster
  depends_on = [
    aws_secretsmanager_secret_version.sitecore_db_creds_secret_version
  ]

  tags = merge(
    local.common_tags,
    {
      Name           = "${local.common_name_prefix}-rds-www-db"
      OWResourceName = "${local.ccoe_naming_standards.cloud_provider}-${local.common_name_prefix}-rds-www-db"
    }
  )
}

resource "aws_db_parameter_group" "www_db_parameter_group" {
  name   = "${local.brand}-${local.project}-${local.environment}-www-db-parameter-group"
  family = local.rds_www.stage.family

  dynamic "parameter" {
    for_each = local.rds_www_db_parameters.stage
    content {
      name         = parameter.value.name
      value        = parameter.value.value
      apply_method = parameter.value.apply_method
    }
  }

  tags = merge(
    local.common_tags,
    {
      Name           = "${local.common_name_prefix}-rds-www-db-parameter-group"
      OWResourceName = "${local.ccoe_naming_standards.cloud_provider}-${local.common_name_prefix}-rds-www-db-parameter-group"
    }
  )
}
