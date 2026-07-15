####################
# Output NRG Active Directory Info used by projects for Shared Filesystem & Domain Join
####################
output "nrg_active_directory" {
  description = "Map of NRG Active Directory info used for Domain Joining & Shared Filesystem (FSx) AD integration"
  value       = local.active_directory
}

####################
# Output the Secret ARN for the NRG Active Directory Service Accounts used by projects for Shared Filesystem & Domain Join
####################
output "nrg_aws_ad_service_account_secret_arn" {
  description = "The Secret arn for the NRG AWS AD Service Account"
  value       = aws_secretsmanager_secret.aws_ad_svc_acct_secret.arn
}

output "nrg_aws_ad_fsx_service_account_secret_arn" {
  description = "The Secret arn for the NRG AWS AD FSx Service Account"
  value       = aws_secretsmanager_secret.aws_ad_fsx_svc_acct_secret.arn
}

output "nrg_aws_ad_ldap_service_account_secret_arn" {
  description = "The Secret arn for the NRG AWS AD LDAP Service Account"
  value       = aws_secretsmanager_secret.aws_ad_ldap_svc_acct_secret.arn
}

####################
# Output the Secret ARN for the NRG Digital IT ADO PAT Token used for build agents
####################
output "nrg_digital_it_ado_pat_token_secret_arn" {
  description = "The Secret arn for the NRG Digital IT ADO PAT Token"
  value       = aws_secretsmanager_secret.digital_it_ado_pat_token_secret.arn
}

####################
# Output the KMS Key used to share credentials for Shared Filesystem & Domain Join, etc
####################
output "nrg_aws_kms_shared_key_arn" {
  description = "The shared KMS key arn for the NRG AWS AD & FSx Service Accounts"
  value       = aws_kms_key.nrg_wintel_kms_key.arn
}
