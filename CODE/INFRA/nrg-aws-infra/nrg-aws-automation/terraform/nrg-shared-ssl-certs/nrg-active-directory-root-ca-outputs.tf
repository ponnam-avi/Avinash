####################
# Output the AWS Secret ARNs for the NRG Active Directory RootCA used to configure Linux Single Sign-on
# 
####################

####################
# NRG Active Directory RootCA
####################
output "nrg_ad_root_ca_cert" {
  description = "The Secret arn for the NRG Active Directory RootCA Cert"
  value       = aws_secretsmanager_secret.nrg_ad_root_ca_secret.arn
}
