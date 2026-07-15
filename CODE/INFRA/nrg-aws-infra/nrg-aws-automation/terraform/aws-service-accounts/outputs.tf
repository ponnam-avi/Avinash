####################
# Output Service Accounts ARNs
####################
output "ado_svc_acct_cni_businessapi_dev_arn" {
  description = "The arn of the ADO service account for CNI BusinessAPI Dev"
  value       = module.terraform_cloud_cni_dev_businessapi_role.role_arn
}

output "ado_svc_acct_cni_businessapi_stage_arn" {
  description = "The arn of the ADO service account for CNI BusinessAPI Stage"
  value       = module.terraform_cloud_cni_stage_businessapi_role.role_arn
}

output "ado_svc_acct_cni_businessapi_prod_arn" {
  description = "The arn of the ADO service account for CNI BusinessAPI Prod"
  value       = module.terraform_cloud_cni_prod_businessapi_role.role_arn
}

output "ado_svc_acct_ee_compareplans_dev_arn" {
  description = "The arn of the ADO service account for EE Compareplans Dev"
  value       = module.terraform_cloud_ee_dev_role.role_arn
}

output "ado_svc_acct_ee_compareplans_stage_arn" {
  description = "The arn of the ADO service account for EE Compareplans Stage"
  value       = module.terraform_cloud_ee_stage_role.role_arn
}

output "ado_svc_acct_ee_compareplans_prod_arn" {
  description = "The arn of the ADO service account for EE Compareplans Prod"
  value       = module.terraform_cloud_ee_prod_role.role_arn
}

# output "ado_svc_acct_nei_simplysmart_dev_arn" {
#   description = "The arn of the ADO service account for NEI SimplySmart Dev"
#   value       = module.terraform_cloud_nei_dev_role.role_arn
# }

# output "ado_svc_acct_nei_simplysmart_prod_arn" {
#   description = "The arn of the ADO service account for NEI SimplySmart Prod"
#   value       = module.terraform_cloud_nei_prod_role.role_arn
# }

# output "ado_svc_acct_nei_simplysmart_stage_arn" {
#   description = "The arn of the ADO service account for NEI SimplySmart Stage"
#   value       = module.terraform_cloud_nei_stage_role.role_arn
# }

output "ado_svc_acct_nrg_datalake_dev_arn" {
  description = "The arn of the ADO service account for NRG Datalake Dev"
  value       = module.terraform_cloud_nrg_datalake_dev_role.role_arn
}

output "ado_svc_acct_nrg_datalake_prod_arn" {
  description = "The arn of the ADO service account for NRG Datalake Prod"
  value       = module.terraform_cloud_nrg_datalake_prod_role.role_arn
}

output "ado_svc_acct_nrg_datalake_data_mktpl_prod_arn" {
  description = "The arn of the ADO service account for NRG Datalake datamarketplace Prod"
  value       = module.terraform_cloud_nrg_datalake_prod_data_mktpl_role.role_arn
}

output "ado_svc_acct_nrg_datalake_data_mktpl_dev_arn" {
  description = "The arn of the ADO service account for NRG Datalake datamarketplace Dev"
  value       = module.terraform_cloud_nrg_datalake_dev_data_mktpl_role.role_arn
}

output "ado_svc_acct_nrg_datalake_data_mktpl_stage_arn" {
  description = "The arn of the ADO service account for NRG Datalake datamarketplace Dev"
  value       = module.terraform_cloud_nrg_datalake_stage_data_mktpl_role.role_arn
}

output "ado_svc_acct_nrg_datalake_sandbox_arn" {
  description = "The arn of the ADO service account for NRG Datalake Sandbox"
  value       = module.terraform_cloud_nrg_datalake_sandbox_role.role_arn
}

output "ado_svc_acct_nrg_datalake_stage_arn" {
  description = "The arn of the ADO service account for NRG Datalake Stage"
  value       = module.terraform_cloud_nrg_datalake_stage_role.role_arn
}

output "ado_svc_acct_nrg_weeklysummaryemails_dev_arn" {
  description = "The arn of the ADO service account for NRG Weekly Summary Emails Dev"
  value       = module.terraform_cloud_nrg_dev_weeklysummaryemail_role.role_arn
}

output "ado_svc_acct_nrg_weeklysummaryemails_stage_arn" {
  description = "The arn of the ADO service account for NRG Weekly Summary Emails Stage"
  value       = module.terraform_cloud_nrg_stage_weeklysummaryemail_role.role_arn
}

output "ado_svc_acct_nrg_weeklysummaryemails_prod_arn" {
  description = "The arn of the ADO service account for NRG Weekly Summary Emails Prod"
  value       = module.terraform_cloud_nrg_prod_weeklysummaryemail_role.role_arn
}

output "ado_svc_acct_reliant_oe_dev_arn" {
  description = "The arn of the ADO service account for Reliant OE Dev"
  value       = module.terraform_cloud_reliant_dev_role.role_arn
}

output "ado_svc_acct_reliant_oe_prelive_arn" {
  description = "The arn of the ADO service account for Reliant OE Prelive"
  value       = module.terraform_cloud_reliant_prelive_role.role_arn
}

output "ado_svc_acct_reliant_oe_prod_arn" {
  description = "The arn of the ADO service account for Reliant OE Prod"
  value       = module.terraform_cloud_reliant_prod_role.role_arn
}

output "ado_svc_acct_reliant_oe_stage_arn" {
  description = "The arn of the ADO service account for Reliant OE Stage"
  value       = module.terraform_cloud_reliant_stage_role.role_arn
}

output "svc_acct_nrg_datalake_collibra_dev_arn" {
  description = "The arn of the Collibra service account for NRG Datalake Dev"
  value       = module.nrg_datalake_collibra_role_dev.role_arn
}

output "svc_acct_nrg_datalake_collibra_prod_arn" {
  description = "The arn of the Collibra service account for NRG Datalake Prod"
  value       = module.nrg_datalake_collibra_role_prod.role_arn
}

output "svc_acct_nrg_datalake_collibra_stage_arn" {
  description = "The arn of the Collibra service account for NRG Datalake Stage"
  value       = module.nrg_datalake_collibra_role_stage.role_arn
}

output "svc_acct_nrg_datalake_filebased_ingestion_prod_arn" {
  description = "The arn of the Filebased Ingestion service account for NRG Datalake Prod"
  value       = module.nrg_datalake_filebased_ingestion_role_prod.role_arn
}

output "svc_acct_nrg_datalake_filebased_ingestion_stage_arn" {
  description = "The arn of the Filebased Ingestion service account for NRG Datalake Stage"
  value       = module.nrg_datalake_filebased_ingestion_role_stage.role_arn
}

output "svc_acct_nrg_datalake_powerbi_dev_arn" {
  description = "The arn of the Power BI service account for NRG Datalake Dev"
  value       = module.nrg_datalake_powerbi_role_dev.role_arn
}

output "svc_acct_nrg_pci_prod_genesys_s3_xfer_arn" {
  description = "The arn of the Genesys Call Log s3 Xfer service account for NRG"
  value       = module.terraform_cloud_nrg_pci_prod_genesys_s3_xfer.role_arn
}

output "svc_acct_nrg_datalake_powerbi_prod_arn" {
  description = "The arn of the Power BI service account for NRG Datalake Prod"
  value       = module.nrg_datalake_powerbi_role_prod.role_arn
}

output "svc_acct_nrg_datalake_powerbi_stage_arn" {
  description = "The arn of the Power BI service account for NRG Datalake Stage"
  value       = module.nrg_datalake_powerbi_role_stage.role_arn
}

output "svc-nrg-devops-cloud-ne-retail-dev_arn" {
  description = "The arn of the NE Retail service account for NRG NE Retail Dev"
  value       = module.nrg_devops_cloud_ne_retail_role_dev.role_arn
}

output "svc-nrg-devops-cloud-ne-retail-stage_arn" {
  description = "The arn of the NE Retail service account for NRG NE Retail Stage"
  value       = module.nrg_devops_cloud_ne_retail_role_stage.role_arn
}

output "svc-nrg-devops-cloud-ne-retail-prod_arn" {
  description = "The arn of the NE Retail service account for NRG NE Retail Prod"
  value       = module.nrg_devops_cloud_ne_retail_role_prod.role_arn
}

output "ado_svc_acct_nrgp_hpwl_dev_arn" {
  description = "The arn of the ADO service account for NRG Protects HPWL Dev"
  value       = module.terraform_cloud_nrgp_hpwl_dev_role.role_arn
}

output "ado_svc_acct_nrgp_hpwl_stage_arn" {
  description = "The arn of the ADO service account for NRG Protects HPWL Stage"
  value       = module.terraform_cloud_nrgp_hpwl_stage_role.role_arn
}

output "ado_svc_acct_nrgp_hpwl_prod_arn" {
  description = "The arn of the ADO service account for NRG Protects HPWL Prod"
  value       = module.terraform_cloud_nrgp_hpwl_prod_role.role_arn
}

output "nrg_datalake_henwood_ingestion_role_dev_arn" {
  description = "The arn of the service account for henwood ingestion to nrg-datalake-dev"
  value       = module.nrg_datalake_henwood_ingestion_role_dev.role_arn
}

output "ado_svc_acct_de_canada_oe_dev_arn" {
  description = "The arn of the ADO service account for DE Canada OE Dev"
  value       = module.terraform_cloud_de_canada_dev_role.role_arn
}

output "ado_svc_acct_de_canada_oe_stage_arn" {
  description = "The arn of the ADO service account for DE Canada OE Stage"
  value       = module.terraform_cloud_de_canada_stage_role.role_arn
}

output "ado_svc_acct_de_canada_oe_prelive_arn" {
  description = "The arn of the ADO service account for DE Canada OE Prelive"
  value       = module.terraform_cloud_de_canada_prelive_role.role_arn
}

output "ado_svc_acct_de_canada_oe_prod_arn" {
  description = "The arn of the ADO service account for DE Canada OE Prod"
  value       = module.terraform_cloud_de_canada_prod_role.role_arn
}

output "ado_svc_acct_nrg_ccr_dev_arn" {
  description = "The arn of the ADO service account for Reliant OE Dev"
  value       = module.terraform_cloud_nrg_ccr_dev_role.role_arn
}

output "ado_svc_acct_digital_home_shared_tooling_dev_arn" {
  description = "The arn of the ADO service account for Digital Home Shared Tooling Dev"
  value       = module.terraform_cloud_digital_home_shared_tooling_dev_role.role_arn
}

output "ado_svc_acct_digital_home_shared_tooling_prod_arn" {
  description = "The arn of the ADO service account for Digital Home Shared Tooling Prod"
  value       = module.terraform_cloud_digital_home_shared_tooling_prod_role.role_arn
}


output "svc_acct_de_canada_dev_ops_role_arn" {
  description = "The arn of the operations cross account role for DE Canada Dev"
  value       = module.terraform_cloud_app_svc_acct_de_canada_ops_dev.role_arn
}

output "svc_acct_de_canada_stage_ops_role_arn" {
  description = "The arn of the operations cross account role for DE Canada Stage"
  value       = module.terraform_cloud_app_svc_acct_de_canada_ops_stage.role_arn
}

output "svc_acct_de_canada_prelive_ops_role_arn" {
  description = "The arn of the operations cross account role for DE Canada Prelive"
  value       = module.terraform_cloud_app_svc_acct_de_canada_ops_prelive.role_arn
}

output "svc_acct_de_canada_prod_ops_role_arn" {
  description = "The arn of the operations cross account role for DE Canada Prod"
  value       = module.terraform_cloud_app_svc_acct_de_canada_ops_prod.role_arn
}

output "svc_acct_nrg_dev_ops_role_arn" {
  description = "The arn of the operations cross account role for NRG OPS Dev"
  value       = module.terraform_cloud_app_svc_acct_nrg_ops_dev.role_arn
}

output "svc_acct_nrg_stage_ops_role_arn" {
  description = "The arn of the operations cross account role for NRG OPS Stage"
  value       = module.terraform_cloud_app_svc_acct_nrg_ops_stage.role_arn
}

output "svc_acct_nrg_prelive_ops_role_arn" {
  description = "The arn of the operations cross account role for NRG OPS Prelive"
  value       = module.terraform_cloud_app_svc_acct_nrg_ops_prelive.role_arn
}

output "svc_acct_nrg_prod_ops_role_arn" {
  description = "The arn of the operations cross account role for NRG OPS Prod"
  value       = module.terraform_cloud_app_svc_acct_nrg_ops_prod.role_arn
}

output "svc_acct_de_dev_ops_role_arn" {
  description = "The arn of the operations cross account role for DE OPS Dev"
  value       = module.terraform_cloud_app_svc_acct_de_ops_dev.role_arn
}

output "svc_acct_gme_dev_ops_role_arn" {
  description = "The arn of the operations cross account role for GME OPS Dev"
  value       = module.terraform_cloud_app_svc_acct_gme_ops_dev.role_arn
}

output "svc_acct_de_stage_ops_role_arn" {
  description = "The arn of the operations cross account role for DE OPS Stage"
  value       = module.terraform_cloud_app_svc_acct_de_ops_stage.role_arn
}

output "svc_acct_gme_stage_ops_role_arn" {
  description = "The arn of the operations cross account role for GME OPS Stage"
  value       = module.terraform_cloud_app_svc_acct_gme_ops_stage.role_arn
}

output "svc_acct_de_prelive_ops_role_arn" {
  description = "The arn of the operations cross account role for DE OPS Prelive"
  value       = module.terraform_cloud_app_svc_acct_de_ops_prelive.role_arn
}

output "svc_acct_gme_prelive_ops_role_arn" {
  description = "The arn of the operations cross account role for GME OPS Prelive"
  value       = module.terraform_cloud_app_svc_acct_gme_ops_prelive.role_arn
}

output "svc_acct_de_prod_ops_role_arn" {
  description = "The arn of the operations cross account role for DE OPS Prod"
  value       = module.terraform_cloud_app_svc_acct_de_ops_prod.role_arn
}

output "svc_acct_gme_prod_ops_role_arn" {
  description = "The arn of the operations cross account role for GME OPS Prod"
  value       = module.terraform_cloud_app_svc_acct_gme_ops_prod.role_arn
}

output "ado_svc_acct_de_dev_arn" {
  description = "The arn of the ADO service account for DE Dev"
  value       = module.terraform_cloud_de_dev_role.role_arn
}

output "ado_svc_acct_de_stage_arn" {
  description = "The arn of the ADO service account for DE Stage"
  value       = module.terraform_cloud_de_stage_role.role_arn
}

output "ado_svc_acct_de_prelive_arn" {
  description = "The arn of the ADO service account for DE Prelive"
  value       = module.terraform_cloud_de_prelive_role.role_arn
}

output "ado_svc_acct_de_prod_arn" {
  description = "The arn of the ADO service account for DE Prod"
  value       = module.terraform_cloud_de_prod_role.role_arn
}

output "dt_svc_monitoring_role_ee_dev_arn" {
  description = "The arn of the Dynatrace Role for Monitoring Access on ee-dev"
  value       = module.terraform_cloud_dt_svc_monitoring_role_ee_dev.role_arn
}

output "dt_svc_monitoring_role_ee_stage_arn" {
  description = "The arn of the Dynatrace Role for Monitoring Access on ee-stage"
  value       = module.terraform_cloud_dt_svc_monitoring_role_ee_stage.role_arn
}

output "dt_svc_monitoring_role_ee_prod_arn" {
  description = "The arn of the Dynatrace Role for Monitoring Access on ee-prod"
  value       = module.terraform_cloud_dt_svc_monitoring_role_ee_prod.role_arn
}

# output "dt_svc_monitoring_role_nei_dev_arn" {
#   description = "The arn of the Dynatrace Role for Monitoring Access on nei-dev"
#   value       = module.terraform_cloud_dt_svc_monitoring_role_nei_dev.role_arn
# }

# output "dt_svc_monitoring_role_nei_stage_arn" {
#   description = "The arn of the Dynatrace Role for Monitoring Access on nei-stage"
#   value       = module.terraform_cloud_dt_svc_monitoring_role_nei_stage.role_arn
# }

# output "dt_svc_monitoring_role_nei_prod_arn" {
#   description = "The arn of the Dynatrace Role for Monitoring Access on nei-prod"
#   value       = module.terraform_cloud_dt_svc_monitoring_role_nei_prod.role_arn
# }

output "dt_svc_monitoring_role_nrg_dev_arn" {
  description = "The arn of the Dynatrace Role for Monitoring Access on nrg-dev"
  value       = module.terraform_cloud_dt_svc_monitoring_role_nrg_dev.role_arn
}

output "dt_svc_monitoring_role_nrg_stage_arn" {
  description = "The arn of the Dynatrace Role for Monitoring Access on nrg-stage"
  value       = module.terraform_cloud_dt_svc_monitoring_role_nrg_stage.role_arn
}

output "dt_svc_monitoring_role_nrg_prelive_arn" {
  description = "The arn of the Dynatrace Role for Monitoring Access on nrg-prelive"
  value       = module.terraform_cloud_dt_svc_monitoring_role_nrg_prelive.role_arn
}

output "dt_svc_monitoring_role_nrg_prod_arn" {
  description = "The arn of the Dynatrace Role for Monitoring Access on nrg-prod"
  value       = module.terraform_cloud_dt_svc_monitoring_role_nrg_prod.role_arn
}

output "dt_svc_monitoring_role_reliant_dev_arn" {
  description = "The arn of the Dynatrace Role for Monitoring Access on reliant-dev"
  value       = module.terraform_cloud_dt_svc_monitoring_role_reliant_dev.role_arn
}

output "dt_svc_monitoring_role_reliant_stage_arn" {
  description = "The arn of the Dynatrace Role for Monitoring Access on reliant-stage"
  value       = module.terraform_cloud_dt_svc_monitoring_role_reliant_stage.role_arn
}

output "dt_svc_monitoring_role_reliant_prelive_arn" {
  description = "The arn of the Dynatrace Role for Monitoring Access on reliant-prelive"
  value       = module.terraform_cloud_dt_svc_monitoring_role_reliant_prelive.role_arn
}

output "dt_svc_monitoring_role_reliant_prod_arn" {
  description = "The arn of the Dynatrace Role for Monitoring Access on reliant-prod"
  value       = module.terraform_cloud_dt_svc_monitoring_role_reliant_prod.role_arn
}

output "dt_svc_monitoring_role_de_canada_dev_arn" {
  description = "The arn of the Dynatrace Role for Monitoring Access on de-canada-dev"
  value       = module.terraform_cloud_dt_svc_monitoring_role_de_canada_dev.role_arn
}

output "dt_svc_monitoring_role_de_canada_stage_arn" {
  description = "The arn of the Dynatrace Role for Monitoring Access on de-canada-stage"
  value       = module.terraform_cloud_dt_svc_monitoring_role_de_canada_stage.role_arn
}

output "dt_svc_monitoring_role_de_canada_prelive_arn" {
  description = "The arn of the Dynatrace Role for Monitoring Access on de-canada-prelive"
  value       = module.terraform_cloud_dt_svc_monitoring_role_de_canada_prelive.role_arn
}

output "dt_svc_monitoring_role_de_canada_prod_arn" {
  description = "The arn of the Dynatrace Role for Monitoring Access on de-canada-prod"
  value       = module.terraform_cloud_dt_svc_monitoring_role_de_canada_prod.role_arn
}

output "dt_svc_monitoring_role_nrg_ccr_dev_arn" {
  description = "The arn of the Dynatrace Role for Monitoring Access on nrg-ccr-dev"
  value       = module.terraform_cloud_dt_svc_monitoring_role_nrg_ccr_dev.role_arn
}

output "dt_svc_monitoring_role_nrg_ccr_stage_arn" {
  description = "The arn of the Dynatrace Role for Monitoring Access on nrg-ccr-stage"
  value       = module.terraform_cloud_dt_svc_monitoring_role_nrg_ccr_stage.role_arn
}

output "dt_svc_monitoring_role_nrg_ccr_prod_arn" {
  description = "The arn of the Dynatrace Role for Monitoring Access on nrg-ccr-prod"
  value       = module.terraform_cloud_dt_svc_monitoring_role_nrg_ccr_prod.role_arn
}

output "dt_svc_monitoring_role_nrg_shared_tooling_dev_arn" {
  description = "The arn of the Dynatrace Role for Monitoring Access on nrg-shared-tooling-dev"
  value       = module.terraform_cloud_dt_svc_monitoring_role_nrg_shared_tooling_dev.role_arn
}

output "dt_svc_monitoring_role_nrg_shared_tooling_prod_arn" {
  description = "The arn of the Dynatrace Role for Monitoring Access on nrg-shared-tooling-prod"
  value       = module.terraform_cloud_dt_svc_monitoring_role_nrg_shared_tooling_prod.role_arn
}

output "dt_svc_monitoring_role_gme_dev_arn" {
  description = "The arn of the Dynatrace Role for Monitoring Access on gme-dev"
  value       = module.terraform_cloud_dt_svc_monitoring_role_gme_dev.role_arn
}

output "dt_svc_monitoring_role_gme_stage_arn" {
  description = "The arn of the Dynatrace Role for Monitoring Access on gme-stage"
  value       = module.terraform_cloud_dt_svc_monitoring_role_gme_stage.role_arn
}

output "dt_svc_monitoring_role_gme_prelive_arn" {
  description = "The arn of the Dynatrace Role for Monitoring Access on gme-prelive"
  value       = module.terraform_cloud_dt_svc_monitoring_role_gme_prelive.role_arn
}

output "dt_svc_monitoring_role_gme_prod_arn" {
  description = "The arn of the Dynatrace Role for Monitoring Access on gme-prod"
  value       = module.terraform_cloud_dt_svc_monitoring_role_gme_prod.role_arn
}

output "dt_svc_monitoring_role_de_dev_arn" {
  description = "The arn of the Dynatrace Role for Monitoring Access on de-dev"
  value       = module.terraform_cloud_dt_svc_monitoring_role_de_dev.role_arn
}

output "dt_svc_monitoring_role_de_stage_arn" {
  description = "The arn of the Dynatrace Role for Monitoring Access on de-stage"
  value       = module.terraform_cloud_dt_svc_monitoring_role_de_stage.role_arn
}

output "dt_svc_monitoring_role_de_prelive_arn" {
  description = "The arn of the Dynatrace Role for Monitoring Access on de-prelive"
  value       = module.terraform_cloud_dt_svc_monitoring_role_de_prelive.role_arn
}

output "dt_svc_monitoring_role_de_prod_arn" {
  description = "The arn of the Dynatrace Role for Monitoring Access on de-prod"
  value       = module.terraform_cloud_dt_svc_monitoring_role_de_prod.role_arn
}

output "dt_svc_monitoring_role_nrg_east_dev_arn" {
  description = "The arn of the Dynatrace Role for Monitoring Access on nrg-east-dev"
  value       = module.terraform_cloud_dt_svc_monitoring_role_nrg_east_dev.role_arn
}

output "dt_svc_monitoring_role_nrg_east_stage_arn" {
  description = "The arn of the Dynatrace Role for Monitoring Access on nrg-east-stage"
  value       = module.terraform_cloud_dt_svc_monitoring_role_nrg_east_stage.role_arn
}

output "dt_svc_monitoring_role_nrg_east_prelive_arn" {
  description = "The arn of the Dynatrace Role for Monitoring Access on nrg-east-prelive"
  value       = module.terraform_cloud_dt_svc_monitoring_role_nrg_east_prelive.role_arn
}

output "dt_svc_monitoring_role_nrg_east_prod_arn" {
  description = "The arn of the Dynatrace Role for Monitoring Access on nrg-east-prod"
  value       = module.terraform_cloud_dt_svc_monitoring_role_nrg_east_prod.role_arn
}

output "ado_svc_acct_reliant_oam_sandbox_poc_arn" {
  description = "The arn of the ADO service account for Reliant OAM Sandbox poc"
  value       = module.terraform_cloud_reliant_sandbox_role.role_arn
}

output "ado_svc_acct_nrg_pci_call_recording_dev_arn" {
  description = "The arn of the ADO service account for PCI Call Recordings Dev"
  value       = module.terraform_cloud_nrg_pci_dev_role.role_arn
}

output "ado_svc_acct_nrg_east_mynrgapp_dev_arn" {
  description = "The arn of the ADO service account for nrg east mynrgapp Dev"
  value       = module.terraform_cloud_nrg_east_mynrgapp_dev_role.role_arn
}

output "ado_svc_acct_nrg_east_mynrgapp_stage_arn" {
  description = "The arn of the ADO service account for nrg east mynrgapp stage"
  value       = module.terraform_cloud_nrg_east_mynrgapp_stage_role.role_arn
}

output "ado_svc_acct_nrg_east_mynrgapp_prelive_arn" {
  description = "The arn of the ADO service account for nrg east mynrgapp Prelive"
  value       = module.terraform_cloud_nrg_east_mynrgapp_prelive_role.role_arn
}

output "ado_svc_acct_nrg_east_mynrgapp_prod_arn" {
  description = "The arn of the ADO service account for nrg east mynrgapp Prod"
  value       = module.terraform_cloud_nrg_east_mynrgapp_prod_role.role_arn
}

output "svc-app-acct-nrg-east-mynrgapp-dev_arn" {
  description = "The arn of the cross account role for  for nrg east mynrgapp Dev"
  value       = module.terraform_cloud_app_svc_acct_nrg_east_mynrgapp_dev.role_arn
}

output "svc-app-acct-nrg-east-mynrgapp-stage_arn" {
  description = "The arn of the cross account role for  for nrg east mynrgapp Stage"
  value       = module.terraform_cloud_app_svc_acct_nrg_east_mynrgapp_stage.role_arn
}

output "svc-app-acct-nrg-east-mynrgapp-prelive_arn" {
  description = "The arn of the cross account role for  for nrg east mynrgapp Prelive"
  value       = module.terraform_cloud_app_svc_acct_nrg_east_mynrgapp_prelive.role_arn
}

output "svc-app-acct-nrg-east-mynrgapp-prod_arn" {
  description = "The arn of the cross account role for  for nrg east mynrgapp Prod"
  value       = module.terraform_cloud_app_svc_acct_nrg_east_mynrgapp_prod.role_arn
}

output "ado_svc_acct_reliant_dev_arn" {
  description = "The arn of the ADO service account for Reliant DEV"
  value       = module.terraform_cloud_reliant_dev_oam_role.role_arn
}

output "ado_svc_acct_reliant_stage_arn" {
  description = "The arn of the ADO service account for Reliant STAGE"
  value       = module.terraform_cloud_reliant_stage_oam_role.role_arn
}

output "ado_svc_acct_reliant_prelive_arn" {
  description = "The arn of the ADO service account for Reliant PRELIVE"
  value       = module.terraform_cloud_reliant_prelive_oam_role.role_arn
}

output "ado_svc_acct_reliant_prod_arn" {
  description = "The arn of the ADO service account for Reliant PROD"
  value       = module.terraform_cloud_reliant_prod_oam_role.role_arn
}

output "ado_svc_acct_dptx_dev_arn" {
  description = "The arn of the ADO service account for DPTX Dev"
  value       = module.terraform_cloud_dptx_dev_role.role_arn
}

output "dt_svc_monitoring_role_dptx_dev_arn" {
  description = "The arn of the Dynatrace Role for Monitoring Access on dptx-dev"
  value       = module.terraform_cloud_dt_svc_monitoring_role_dptx_dev.role_arn
}

output "ado_svc_acct_dptx_stage_arn" {
  description = "The arn of the ADO service account for DPTX Stage"
  value       = module.terraform_cloud_dptx_stage_role.role_arn
}

output "ado_svc_acct_dptx_prod_arn" {
  description = "The arn of the ADO service account for DPTX Prod"
  value       = module.terraform_cloud_dptx_prod_role.role_arn
}

output "dt_svc_monitoring_role_dptx_stage_arn" {
  description = "The arn of the Dynatrace Role for Monitoring Access on dptx-stage"
  value       = module.terraform_cloud_dt_svc_monitoring_role_dptx_stage.role_arn
}

output "dt_svc_monitoring_role_dptx_prelive_arn" {
  description = "The arn of the Dynatrace Role for Monitoring Access on dptx-prelive"
  value       = module.terraform_cloud_dt_svc_monitoring_role_dptx_prelive.role_arn
}

output "dt_svc_monitoring_role_dptx_prod_arn" {
  description = "The arn of the Dynatrace Role for Monitoring Access on dptx-prod"
  value       = module.terraform_cloud_dt_svc_monitoring_role_dptx_prod.role_arn
}

output "svc_app_acct_nrg_pci_call_recordings_dev" {
  description = "The arn of the cross account role for PCI Call recordings dev"
  value       = module.terraform_cloud_nrg_pci_call_recordings_dev.role_arn
}

output "svc_app_acct_nrg_pci_call_recordings_prod" {
  description = "The arn of the cross account role for PCI Call recordings prod"
  value       = module.terraform_cloud_nrg_pci_call_recordings_prod.role_arn
}

output "ado_svc_acct_pci_payapps_dev_arn" {
  description = "The arn of the cross account role for PCI Payapps Dev Environment"
  value       = module.terraform_cloud_pci_payapps_dev_role.role_arn
}

output "ado_svc_acct_pci_payapps_stage_arn" {
  description = "The arn of the cross account role for PCI Payapps Stage Environment"
  value       = module.terraform_cloud_pci_payapps_stage_role.role_arn
}

output "ado_svc_acct_pci_payapps_prelive_arn" {
  description = "The arn of the cross account role for PCI Payapps Prelive Environment"
  value       = module.terraform_cloud_pci_payapps_prelive_role.role_arn
}

output "ado_svc_acct_pci_payapps_prod_arn" {
  description = "The arn of the cross account role for PCI Payapps Prod Environment"
  value       = module.terraform_cloud_pci_payapps_prod_role.role_arn
}

output "dt_svc_monitoring_role_homeprotection_dev_arn" {
  description = "The arn of the Dynatrace Role for Monitoring Access on homeprotection-dev"
  value       = module.terraform_cloud_dt_svc_monitoring_role_homeprotection_dev.role_arn
}

output "dt_svc_monitoring_role_homeprotection_stage_arn" {
  description = "The arn of the Dynatrace Role for Monitoring Access on homeprotection-stage"
  value       = module.terraform_cloud_dt_svc_monitoring_role_homeprotection_stage.role_arn
}

output "dt_svc_monitoring_role_homeprotection_prod_arn" {
  description = "The arn of the Dynatrace Role for Monitoring Access on homeprotection-prod"
  value       = module.terraform_cloud_dt_svc_monitoring_role_homeprotection_prod.role_arn
}

output "dt_svc_monitoring_role_nrg_digital_marketing_stage_arn" {
  description = "The arn of the Dynatrace Role for Monitoring Access on digital-marketing-stage"
  value       = module.terraform_cloud_dt_svc_monitoring_role_digital_marketing_stage.role_arn
}

output "dt_svc_monitoring_role_nrg_digital_marketing_prod_arn" {
  description = "The arn of the Dynatrace Role for Monitoring Access on digital-marketing-prod"
  value       = module.terraform_cloud_dt_svc_monitoring_role_digital_marketing_prod.role_arn
}