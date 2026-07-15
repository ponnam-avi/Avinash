####################
# Create FSx Shared Filesystem
####################
resource "aws_fsx_windows_file_system" "fileshare" {
  automatic_backup_retention_days   = local.fsx_file_share.automatic_backup_retention_days
  copy_tags_to_backups              = local.fsx_file_share.copy_tags_to_backups
  daily_automatic_backup_start_time = local.fsx_file_share.daily_automatic_backup_start_time
  deployment_type                   = local.fsx_file_share.deployment_type
  kms_key_id                        = aws_kms_key.nrg_wintel_kms_key.arn
  preferred_subnet_id               = element(values(data.terraform_remote_state.nrg_shared_network_infrastructure_workspace.outputs.nrg_app_subnets), 0)
  security_group_ids                = [aws_security_group.nrg_shared_app_sg.id]
  storage_capacity                  = local.fsx_file_share.storage_capacity
  storage_type                      = local.fsx_file_share.storage_type
  subnet_ids                        = slice(values(data.terraform_remote_state.nrg_shared_network_infrastructure_workspace.outputs.nrg_app_subnets), 0, 2)
  throughput_capacity               = local.fsx_file_share.throughput_capacity
  weekly_maintenance_start_time     = local.fsx_file_share.weekly_maintenance_start_time

  self_managed_active_directory {
    # Note the DNS IPs list is sorted alphabetically so starting index at 2 to choose Texas Domain Controllers as primary
    dns_ips                                = slice(values(data.terraform_remote_state.nrg_shared_network_infrastructure_workspace.outputs.nrg_domain_controllers), 2, 4)
    domain_name                            = local.active_directory.domain_name
    username                               = local.secret_manager_aws_ad_service_account_credentials.username
    password                               = local.secret_manager_aws_ad_service_account_credentials.password
    file_system_administrators_group       = local.active_directory.file_system_administrators_group
    organizational_unit_distinguished_name = local.active_directory.organizational_unit_distinguished_name
  }

  # The secret must be created and json encoded before we create cluster
  depends_on = [
    aws_secretsmanager_secret_version.aws_ad_svc_acct_secret_version
  ]

  tags = merge(
    local.common_tags,
    {
      Name = "${local.common_name_prefix}-fsx-share"
    },
    {
      OWResourceName = "${local.ccoe_naming_standards.cloud_provider}-${local.common_name_prefix}-fsx-share"
    }
  )
}
