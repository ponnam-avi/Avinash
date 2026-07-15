####################
# Create FSx Shared Filesystem
####################
resource "aws_fsx_windows_file_system" "sitecore_fileshare" {
  automatic_backup_retention_days   = local.fsx_file_share.automatic_backup_retention_days
  copy_tags_to_backups              = local.fsx_file_share.copy_tags_to_backups
  daily_automatic_backup_start_time = local.fsx_file_share.daily_automatic_backup_start_time
  deployment_type                   = local.fsx_file_share.deployment_type
  preferred_subnet_id               = element(values(data.terraform_remote_state.nrg_sandbox_infrastructure_workspace.outputs.sitecore_app_subnets), 0)
  ####################
  # security_group_ids                = [aws_security_group.sitecore_app_sg.id]
  ####################
  storage_capacity              = local.fsx_file_share.storage_capacity
  storage_type                  = local.fsx_file_share.storage_type
  subnet_ids                    = slice(values(data.terraform_remote_state.nrg_sandbox_infrastructure_workspace.outputs.sitecore_app_subnets), 0, 2)
  throughput_capacity           = local.fsx_file_share.throughput_capacity
  weekly_maintenance_start_time = local.fsx_file_share.weekly_maintenance_start_time

  self_managed_active_directory {
    # Note the DNS IPs list is sorted alphabetically so starting index at 2 to choose Texas Domain Controllers as primary
    dns_ips                                = slice(values(data.terraform_remote_state.nrg_shared_network_infrastructure_core_workspace.outputs.nrg_domain_controllers), 2, 4)
    domain_name                            = data.terraform_remote_state.nrg_shared_wintel_workspace.outputs.nrg_active_directory.domain_name
    username                               = local.secret_manager_aws_ad_service_account_credentials.username
    password                               = local.secret_manager_aws_ad_service_account_credentials.password
    file_system_administrators_group       = data.terraform_remote_state.nrg_shared_wintel_workspace.outputs.nrg_active_directory.file_system_administrators_group
    organizational_unit_distinguished_name = data.terraform_remote_state.nrg_shared_wintel_workspace.outputs.nrg_active_directory.organizational_unit_distinguished_name
  }

  # The secret must be created and json encoded before we create cluster
  depends_on = [
    data.aws_secretsmanager_secret_version.nrg_aws_ad_svc_acct
  ]

  tags = merge(local.common_tags, {
    Name = "${local.common_name_prefix}-fsx-share"
  })
}
