data "aws_security_group" "nrg_vpp_rds_dev_sg" {
  name = aws_security_group.nrg_vpp_reg_dev_rds_db_sg.name
}

resource "aws_db_subnet_group" "nrg_vpp_registration_dev_subnet_group" {
    name        = "nrg-vpp-subnet-group-dev"
    subnet_ids  = [local.vpp_reg_dev_rdsinstance.db_subnet_1a, local.vpp_reg_dev_rdsinstance.db_subnet_1b]
}

# VPP Registrattion MySQL RDS database instances
##############################
# resource "aws_db_instance" "nrg_vpp_registration_dev_dbinstance" {
#   // Required
#   allocated_storage           = local.vpp_reg_dev_rdsinstance.allocated_storage
#   engine                      = local.vpp_reg_dev_rdsinstance.engine
#   instance_class              = local.vpp_reg_dev_rdsinstance.instance_class
#   password                    = "1NRGvpp!"
#   username                    = "admin"
  
#   // Required for Oracle
#   license_model               = local.vpp_reg_dev_rdsinstance.license_model

#   // Optional
#   identifier                  = local.vpp_reg_dev_rdsinstance.identifier
#   availability_zone           = local.vpp_reg_dev_rdsinstance.availability_zone
#   engine_version              = local.vpp_reg_dev_rdsinstance.engine_version
#   max_allocated_storage       = local.vpp_reg_dev_rdsinstance.max_storage_size
#   storage_type                = local.vpp_reg_dev_rdsinstance.storage_type
#   storage_encrypted           = true
#   allow_major_version_upgrade = false
#   auto_minor_version_upgrade  = false
#   apply_immediately           = true
#   backup_retention_period     = local.vpp_reg_dev_rdsinstance.backup_retention
#   db_subnet_group_name        = aws_db_subnet_group.nrg_vpp_registration_dev_subnet_group.name
#   vpc_security_group_ids      = [data.aws_security_group.nrg_vpp_rds_dev_sg.id]
#   port                        = local.vpp_reg_dev_rdsinstance.port
#   publicly_accessible         = false
#   deletion_protection         = false
#   skip_final_snapshot         = true
#   backup_window               = local.vpp_reg_dev_rdsinstance.backup_window
#   maintenance_window          = local.vpp_reg_dev_rdsinstance.maintenance_window
#   multi_az                    = local.vpp_reg_dev_rdsinstance.multi_az
#   tags = {
#       "nrg:Component"         = "db",
#       "nrg:DataPriority"      = "private"
#   }
# }