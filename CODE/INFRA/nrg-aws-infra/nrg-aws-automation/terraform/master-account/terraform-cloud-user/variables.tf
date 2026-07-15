####################
# Base Control Tower Accounts
####################
variable "master_profile" {
  type        = string
  description = "AWS CLI Profile Name for Master Account"
  default     = "nrg-master"
}

variable "audit_profile" {
  type        = string
  description = "AWS CLI Profile Name for Audit Account"
  default     = "nrg-audit"
}

variable "log_archive_profile" {
  type        = string
  description = "AWS CLI Profile Name for Log Archive Account"
  default     = "nrg-log-archive"
}

variable "identity_profile" {
  type        = string
  description = "AWS CLI Profile Name for Identity Account"
  default     = "nrg-identity"
}

variable "nrg_core_identity_profile" {
  type        = string
  description = "AWS CLI Profile Name for DE Idenity Core Prod Account"
  default     = "nrg-core-identity"
}
##################
## Cloud Center of Excellence managed Accounts
##################
variable "nrg_ccoe_governance" {
  type        = string
  description = "AWS CLI Profile Name for CCoE governance Account"
  default     = "nrg-ccoe-governance"
}

##################
## NRG VDI DR Account
##################
variable "nrg_virtualdesktop_dr" {
  type        = string
  description = "AWS CLI Profile Name for NRG VDI DR Account"
  default     = "nrg-virtualdesktop-dr"
}

##################
## NRG SAP Finance Account
##################
variable "nrg_sap_finance" {
  type        = string
  description = "AWS CLI Profile Name for NRG SAP Finance Account"
  default     = "nrg-sap-finance"
}

####################
# NRG Shared Network Account
####################
variable "shared_network_profile" {
  type        = string
  description = "AWS CLI Profile Name for Shared Network Account"
  default     = "nrg-shared-network"
}

####################
# CNI (Business Solutions) Accounts
####################
variable "cni_dev_profile" {
  type        = string
  description = "AWS CLI Profile Name for CNI (Business Solutions) Dev Account"
  default     = "cni-dev"
}

variable "cni_prod_profile" {
  type        = string
  description = "AWS CLI Profile Name for CNI (Business Solutions) Prod Account"
  default     = "cni-prod"
}

variable "cni_stage_profile" {
  type        = string
  description = "AWS CLI Profile Name for CNI (Business Solutions) Stage Account"
  default     = "cni-stage"
}

####################
# GMD Accounts
####################
variable "ee_dev_profile" {
  type        = string
  description = "AWS CLI Profile Name for EE (Everything Energy) Dev Account"
  default     = "ee-dev"
}

variable "ee_prod_profile" {
  type        = string
  description = "AWS CLI Profile Name for EE (Everything Energy) Prod Account"
  default     = "ee-prod"
}

variable "ee_stage_profile" {
  type        = string
  description = "AWS CLI Profile Name for EE (Everything Energy) Stage Account"
  default     = "ee-stage"
}

####################
# GMD Accounts
####################
variable "gmd_dev_profile" {
  type        = string
  description = "AWS CLI Profile Name for GMD Dev Account"
  default     = "gmd-dev"
}

####################
# NEI Accounts
####################
variable "nei_dev_profile" {
  type        = string
  description = "AWS CLI Profile Name for NEI Dev Account"
  default     = "nrg-nei-dev"
}

variable "nei_prod_profile" {
  type        = string
  description = "AWS CLI Profile Name for NEI Prod Account"
  default     = "nrg-nei-prod"
}

variable "nei_sandbox_profile" {
  type        = string
  description = "AWS CLI Profile Name for NEI Sandbox Account"
  default     = "nrg-nei-sandbox"
}

variable "nei_stage_profile" {
  type        = string
  description = "AWS CLI Profile Name for NEI Stage Account"
  default     = "nrg-nei-stage"
}

####################
# NRG Accounts
####################
variable "nrg_dev_profile" {
  type        = string
  description = "AWS CLI Profile Name for NRG Dev Account"
  default     = "nrg-dev"
}

variable "nrg_prod_profile" {
  type        = string
  description = "AWS CLI Profile Name for NRG Prod Account"
  default     = "nrg-prod"
}

variable "nrg_sandbox_profile" {
  type        = string
  description = "AWS CLI Profile Name for NRG Sandbox Account"
  default     = "nrg-sandbox"
}

variable "nrg_stage_profile" {
  type        = string
  description = "AWS CLI Profile Name for NRG Stage Account"
  default     = "nrg-stage"
}

variable "nrg_prelive_profile" {
  type        = string
  description = "AWS CLI Profile Name for NRG Dev Account"
  default     = "nrg-prelive"
}

####################
# NRG PCI Accounts
####################
variable "nrg_pci_prod_profile" {
  type        = string
  description = "AWS CLI Profile Name for NRG PCI Prod Account"
  default     = "nrg-pci-prod"
}

####################
# NRG Datalake Accounts
####################
variable "nrg_datalake_dev_profile" {
  type        = string
  description = "AWS CLI Profile Name for NRG Datalake Dev Account"
  default     = "nrg-datalake-dev"
}

variable "nrg_datalake_prod_profile" {
  type        = string
  description = "AWS CLI Profile Name for NRG Datalake Prod Account"
  default     = "nrg-datalake-prod"
}

variable "nrg_datalake_sandbox_profile" {
  type        = string
  description = "AWS CLI Profile Name for NRG Datalake Sandbox Account"
  default     = "nrg-datalake-sandbox"
}

variable "nrg_datalake_stage_profile" {
  type        = string
  description = "AWS CLI Profile Name for NRG Datalake Stage Account"
  default     = "nrg-datalake-stage"
}

####################
# Reliant Accounts
####################
variable "reliant_dev_profile" {
  type        = string
  description = "AWS CLI Profile Name for Reliant Dev Account"
  default     = "nrg-reliant-dev"
}

variable "reliant_prelive_profile" {
  type        = string
  description = "AWS CLI Profile Name for Reliant PreLive Account"
  default     = "nrg-reliant-prelive"
}

variable "reliant_prod_profile" {
  type        = string
  description = "AWS CLI Profile Name for Reliant Prod Account"
  default     = "nrg-reliant-prod"
}

variable "reliant_sandbox_profile" {
  type        = string
  description = "AWS CLI Profile Name for Reliant Sandbox Account"
  default     = "nrg-reliant-sandbox"
}

variable "reliant_stage_profile" {
  type        = string
  description = "AWS CLI Profile Name for Reliant Stage Account"
  default     = "nrg-reliant-stage"
}
####################
# Janis Accounts
####################
variable "janis_dev_profile" {
  type        = string
  description = "AWS CLI Profile Name for Janis Dev Account"
  default     = "nrg-janis-dev"
}
####################
# NE Retail Accounts
####################
variable "ne_retail_dev_profile" {
  type        = string
  description = "AWS CLI Profile Name for NE Retail Dev Account"
  default     = "ne-retail-dev"
}
variable "ne_retail_stage_profile" {
  type        = string
  description = "AWS CLI Profile Name for NE Retail Stage Account"
  default     = "ne-retail-stage"
}
variable "ne_retail_prod_profile" {
  type        = string
  description = "AWS CLI Profile Name for NE Retail Prod Account"
  default     = "ne-retail-prod"
}
####################
# DEHQ Accounts
####################
variable "dehq_dev_profile" {
  type        = string
  description = "AWS CLI Profile Name for DEHQ Dev Account"
  default     = "dehq-dev"
}
variable "dehq_stage_profile" {
  type        = string
  description = "AWS CLI Profile Name for DEHQ Stage Account"
  default     = "dehq-stage"
}
variable "dehq_prod_profile" {
  type        = string
  description = "AWS CLI Profile Name for DEHQ Prod Account"
  default     = "dehq-prod"
}

####################
# Archive and DE DC Accounts
####################
variable "nrg_archive_profile" {
  type        = string
  description = "AWS CLI Profile Name for nrg_archive Account"
  default     = "nrg-archive"
}
variable "nrg_de_dc_dev_profile" {
  type        = string
  description = "AWS CLI Profile Name for  DE DC Dev Account"
  default     = "nrg-de-dc-dev"
}
variable "nrg_de_dc_prod_profile" {
  type        = string
  description = "AWS CLI Profile Name for DE DC Prod Account"
  default     = "nrg-de-dc-prod"
}

####################
# Home Protection Accounts
####################
variable "homeprotection_dev_profile" {
  type        = string
  description = "AWS CLI Profile Name for homeprotection-dev Account"
  default     = "homeprotection-dev"
}
variable "homeprotection_stage_profile" {
  type        = string
  description = "AWS CLI Profile Name for  homeprotection-stage Account"
  default     = "homeprotection-stage"
}
variable "homeprotection_prod_profile" {
  type        = string
  description = "AWS CLI Profile Name for homeprotection-prod Account"
  default     = "homeprotection-prod"
}
####################
# DE Canada Accounts
####################
variable "de_canada_dev_profile" {
  type        = string
  description = "AWS CLI Profile Name for de_canada_dev Account"
  default     = "de-canada-dev"
}
variable "de_canada_stage_profile" {
  type        = string
  description = "AWS CLI Profile Name for  de_canada_stage Account"
  default     = "de-canada-stage"
}

variable "de_canada_prelive_profile" {
  type        = string
  description = "AWS CLI Profile Name for de_canada_prelive Account"
  default     = "de-canada-prelive"
}
variable "de_canada_prod_profile" {
  type        = string
  description = "AWS CLI Profile Name for de_canada_prod Account"
  default     = "de-canada-prod"
}

####################
# Cirro Accounts
####################
# variable "cirro_dev_profile" {
#   type        = string
#   description = "AWS CLI Profile Name for cirro-dev Account"
#   default     = "cirro-dev"
# }
# variable "cirro_stage_profile" {
#   type        = string
#   description = "AWS CLI Profile Name for  cirro-stage Account"
#   default     = "cirro-stage"
# }
# variable "cirro_prod_profile" {
#   type        = string
#   description = "AWS CLI Profile Name for cirro-prod Account"
#   default     = "cirro-prod"
# }
####################
# Terraform base Accounts
####################
variable "nrg_terraform_dev_id" {
  type        = string
  description = "AWS account id from the variable set"
  default     = "538706154049"
}

variable "cloudops_testing_spoke_id" {
  type        = string
  description = "AWS account id from the variable set"
  default     = "428915472314"
}

variable "nrg_ccoe_sandbox_id" {
  type        = string
  description = "AWS account id from the variable set"
  default     = "672768401590"
}

variable "nrg_aem_sandbox_id" {
  type        = string
  description = "AWS account id from the variable set"
  default     = "959756808972"
}

variable "terraform_dev_profile" {
  type        = string
  description = "AWS CLI Profile Name for terraform-dev Account"
  default     = "nrg-terraform-dev"
}
variable "cloudops_testing_spoke_profile" {
  type        = string
  description = "AWS CLI Profile Name for cloups-testing-spoke Account"
  default     = "cloudops-testing-spoke"
}
variable "cloudops_testing_profile" {
  type        = string
  description = "AWS CLI Profile Name for cloudops-testing Account"
  default     = "cloudops-testing"
}

variable "nrg_ccoe_sandbox_profile" {
  type        = string
  description = "AWS CLI Profile Name for nrg-ccoe-sandbox Account"
  default     = "nrg-ccoe-sandbox"
}
variable "nrg_aem_sandbox_profile" {
  type        = string
  description = "AWS CLI Profile Name for nrg-aem-sandbox Account"
  default     = "nrg-aem-sandbox"
}

####################
# CCR Accounts
####################
variable "nrg_ccr_dev_profile" {
  type        = string
  description = "AWS CLI Profile Name for nrg-ccr-dev Account"
  default     = "nrg-ccr-dev"
}
variable "nrg_ccr_stage_profile" {
  type        = string
  description = "AWS CLI Profile Name for  nrg-ccr-stage Account"
  default     = "nrg-ccr-stage"
}
variable "nrg_ccr_prod_profile" {
  type        = string
  description = "AWS CLI Profile Name for nrg-ccr-prod Account"
  default     = "nrg-ccr-prod"
}
####################
# Shared tooling Accounts
####################
variable "nrg_shared_tooling_dev_profile" {
  type        = string
  description = "AWS CLI Profile Name for nrg-shared_tooling-dev Account"
  default     = "nrg-shared-tooling-dev"
}
variable "nrg_shared_tooling_prod_profile" {
  type        = string
  description = "AWS CLI Profile Name for nrg-shared_tooling-prod Account"
  default     = "nrg-shared-tooling-prod"
}
####################
# de nadecorp Accounts
####################
variable "de_nadecorp_prod_profile" {
  type        = string
  description = "AWS CLI Profile Name for de_nadecorp_prod Account"
  default     = "de-nadecorp-prod"
}
####################
# gme Accounts
####################
variable "gme_dev_profile" {
  type        = string
  description = "AWS CLI Profile Name for gme_dev Account"
  default     = "gme-dev"
}
variable "gme_stage_profile" {
  type        = string
  description = "AWS CLI Profile Name for  gme_stage Account"
  default     = "gme-stage"
}

variable "gme_prelive_profile" {
  type        = string
  description = "AWS CLI Profile Name for gme_prelive Account"
  default     = "gme-prelive"
}
variable "gme_prod_profile" {
  type        = string
  description = "AWS CLI Profile Name for gme_prod Account"
  default     = "gme-prod"
}

####################
# de Accounts
####################
variable "de_dev_profile" {
  type        = string
  description = "AWS CLI Profile Name for de_dev Account"
  default     = "de-dev"
}
variable "de_stage_profile" {
  type        = string
  description = "AWS CLI Profile Name for  de_stage Account"
  default     = "de-stage"
}

variable "de_prelive_profile" {
  type        = string
  description = "AWS CLI Profile Name for de_prelive Account"
  default     = "de-prelive"
}
variable "de_prod_profile" {
  type        = string
  description = "AWS CLI Profile Name for de_prod Account"
  default     = "de-prod"
}
####################
# pci Accounts
####################
variable "nrg_pci_dev_profile" {
  type        = string
  description = "AWS CLI Profile Name for nrg_pci_dev Account"
  default     = "nrg-pci-dev"
}
variable "nrg_pci_stage_profile" {
  type        = string
  description = "AWS CLI Profile Name for nrg_pci_stage Account"
  default     = "nrg-pci-stage"
}
variable "nrg_pci_prelive_profile" {
  type        = string
  description = "AWS CLI Profile Name for nrg_pci_prelive Account"
  default     = "nrg-pci-prelive"
}

variable "nrg_datalake_tools_dev_profile" {
  type        = string
  description = "AWS CLI Profile Name for nrg_datalake_tools_dev Account"
  default     = "nrg-datalake-tools-dev"
}
variable "nrg_datalake_tools_prod_profile" {
  type        = string
  description = "AWS CLI Profile Name for nrg_datalake_tools_prod Account"
  default     = "nrg-datalake-tools-prod"
}

####################
# nrg-east Accounts
####################
variable "nrg_east_dev_profile" {
  type        = string
  description = "AWS CLI Profile Name for nrg_east_dev Account"
  default     = "nrg-east-dev"
}
variable "nrg_east_stage_profile" {
  type        = string
  description = "AWS CLI Profile Name for nrg_east_stage Account"
  default     = "nrg-east-stage"
}
variable "nrg_east_prelive_profile" {
  type        = string
  description = "AWS CLI Profile Name for nrg_east_prelive Account"
  default     = "nrg-east-prelive"
}

variable "nrg_east_prod_profile" {
  type        = string
  description = "AWS CLI Profile Name for nrg_east_prod Account"
  default     = "nrg-east-prod"
}

####################
# Goal zero Accounts
####################
variable "goal_zero_dev_profile" {
  type        = string
  description = "AWS CLI Profile Name for goal_zero_dev  Account"
  default     = "goal-zero-dev"
}
variable "goal_zero_stage_profile" {
  type        = string
  description = "AWS CLI Profile Name for goal_zero_stage Account"
  default     = "goal-zero-stage"
}
variable "goal_zero_alpha_profile" {
  type        = string
  description = "AWS CLI Profile Name for goal_zero_alpha Account"
  default     = "goal-zero-alpha"
}

variable "goal_zero_beta_profile" {
  type        = string
  description = "AWS CLI Profile Name for goal_zero_beta Account"
  default     = "goal-zero-beta"
}

variable "goal_zero_test_profile" {
  type        = string
  description = "AWS CLI Profile Name for goal_zero_test Account"
  default     = "goal-zero-test"
}

####################
# AFT Management Account
####################
variable "aft_management_profile" {
  type        = string
  description = "AWS CLI Profile Name for aft_management  Account"
  default     = "aft-management"
}

####################
# Code Pipeline Account
####################
variable "codepipeline_dehq_brokerapi_profile" {
  type        = string
  description = "AWS CLI Profile Name for codepipeline_dehq_brokerapi  Account"
  default     = "codepipeline-dehq-brokerapi"
}

####################
# DE Datalake Prod Account
####################
variable "de_datalake_prod_profile" {
  type        = string
  description = "AWS CLI Profile Name for de_datalake_prod  Account"
  default     = "de-datalake-prod"
}

####################
# DE Hess Prod Account
####################
variable "de_hess_prod_profile" {
  type        = string
  description = "AWS CLI Profile Name for de_hess_prod  Account"
  default     = "de-hess-prod"
}

####################
# Dev Alberta oam Account
####################
variable "dev_alberta_oam_profile" {
  type        = string
  description = "AWS CLI Profile Name for dev_alberta_oam  Account"
  default     = "dev-alberta-oam"
}

####################
# DevTest DE digital Account
####################
variable "devtest_de_digital_profile" {
  type        = string
  description = "AWS CLI Profile Name for devtest_de_digital  Account"
  default     = "devtest-de-digital"
}

####################
# DevTest DE digital legacy Account
####################
variable "devtest_de_digital_legacy_profile" {
  type        = string
  description = "AWS CLI Profile Name for devtest_de_digital_legacy  Account"
  default     = "devtest-de-digital-legacy"
}


####################
# Code Pipeline DEHQ Broker API Account
####################
variable "dev_test_dehq_brokerapi_profile" {
  type        = string
  description = "AWS CLI Profile Name for dev_test_dehq_brokerapi  Account"
  default     = "dev-test-dehq-brokerapi"
}

####################
# NA Coreservices Account
####################
variable "na_coreservices_profile" {
  type        = string
  description = "AWS CLI Profile Name for na_coreservices  Account"
  default     = "na-coreservices"
}

####################
# NA Networkservices Account
####################
variable "na_networkservices_prod_profile" {
  type        = string
  description = "AWS CLI Profile Name for na_networkservices_prod  Account"
  default     = "na-networkservices-prod"
}

####################
# NRG Business appdev Account
####################
variable "nrg_business_appdev_profile" {
  type        = string
  description = "AWS CLI Profile Name for nrg_business_appdev Account"
  default     = "nrg-business-appdev"
}

####################
# NRG CCOE sandbox Accounts
####################
variable "nrg_ccoe_sandbox1_profile" {
  type        = string
  description = "AWS CLI Profile Name for nrg_ccoe_sandbox1 Account"
  default     = "nrg-ccoe-sandbox1"
}

####################
# NRG Management Account
####################
variable "nrg_management_profile" {
  type        = string
  description = "AWS CLI Profile Name for nrg_management Account"
  default     = "nrg-management"
}

####################
# NRG Reliant Digital Account
####################
variable "nrg_reliant_digital_profile" {
  type        = string
  description = "AWS CLI Profile Name for nrg_reliant_digital Account"
  default     = "nrg-reliant-digital"
}

####################
# NRG Retail Analitycs Account
####################
variable "nrg_retail_analytics_profile" {
  type        = string
  description = "AWS CLI Profile Name for nrg_retail_analytics Account"
  default     = "nrg-retail-analytics"
}

####################
# NRG Retail Solar dev Account
####################
variable "nrg_retail_solar_dev_profile" {
  type        = string
  description = "AWS CLI Profile Name for nrg_retail_solar_dev Account"
  default     = "nrg-retail-solar-dev"
}

####################
# NRG Security Account
####################
variable "nrg_security_profile" {
  type        = string
  description = "AWS CLI Profile Name for nrg_security Account"
  default     = "nrg-security"
}


####################
# DEHQ Broker API Account
####################
variable "preprod_dehq_brokerapi_profile" {
  type        = string
  description = "AWS CLI Profile Name for preprod_dehq_brokerapi Account"
  default     = "preprod-dehq-brokerapi"
}

variable "prod_dehq_brokerapi_profile" {
  type        = string
  description = "AWS CLI Profile Name for prod_dehq_brokerapi Account"
  default     = "prod-dehq-brokerapi"
}

####################
# Alberta OAM  Accounts
####################
variable "prod_alberta_oam_profile" {
  type        = string
  description = "AWS CLI Profile Name for prod_alberta_oam Account"
  default     = "prod-alberta-oam"
}

variable "test_alberta_oam_profile" {
  type        = string
  description = "AWS CLI Profile Name for test_alberta_oam Account"
  default     = "test-alberta-oam"
}

####################
# DE digital  Accounts
####################
variable "prod_de_digital_profile" {
  type        = string
  description = "AWS CLI Profile Name for prod_de_digital Account"
  default     = "prod-de-digital"
}

variable "prod_de_digital_legacy_profile" {
  type        = string
  description = "AWS CLI Profile Name for prod_de_digital_legacy Account"
  default     = "prod-de-digital-legacy"
}

variable "preprod_de_digital_profile" {
  type        = string
  description = "AWS CLI Profile Name for preprod_de_digital Account"
  default     = "preprod-de-digital"
}
