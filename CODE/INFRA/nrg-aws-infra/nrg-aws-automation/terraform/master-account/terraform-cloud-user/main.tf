##
# This is the default provider where the Terraform service account will be created,
# the rest of the accounts leverage STS Assume Role
##
provider "aws" {
  region              = local.aws_region
  allowed_account_ids = [local.aws_account_id.identity]
  profile             = var.identity_profile
}

####################
# Base Control Tower Accounts
####################
provider "aws" {
  region              = local.aws_region
  allowed_account_ids = [local.aws_account_id.master]
  profile             = var.master_profile
  alias               = "master"
}

provider "aws" {
  region              = local.aws_region
  allowed_account_ids = [local.aws_account_id.audit]
  profile             = var.audit_profile
  alias               = "audit"
}

provider "aws" {
  region              = local.aws_region
  allowed_account_ids = [local.aws_account_id.log_archive]
  profile             = var.log_archive_profile
  alias               = "log_archive"
}

##################
## Cloud Center of Excellence managed Accounts
##################
provider "aws" {
  region              = local.aws_region
  allowed_account_ids = [local.aws_account_id.nrg_ccoe_governance]
  profile             = var.nrg_ccoe_governance
  alias               = "nrg_ccoe_governance"
}

provider "aws" {
  region              = local.aws_region
  allowed_account_ids = [var.nrg_ccoe_sandbox_id]
  profile             = var.nrg_ccoe_sandbox_profile
  alias               = "nrg_ccoe_sandbox"
}
##################
## NRG VDI DR Account
##################
provider "aws" {
  region              = local.aws_region
  allowed_account_ids = [local.aws_account_id.nrg_virtualdesktop_dr]
  profile             = var.nrg_virtualdesktop_dr
  alias               = "nrg_virtualdesktop_dr"
}
##################
## NRG SAP Finance Account
##################
provider "aws" {
  region              = local.aws_region
  allowed_account_ids = [local.aws_account_id.nrg_sap_finance]
  profile             = var.nrg_sap_finance
  alias               = "nrg_sap_finance"
}

####################
# NRG Shared Network Account
####################
provider "aws" {
  region              = local.aws_region
  allowed_account_ids = [local.aws_account_id.shared_network]
  profile             = var.shared_network_profile
  alias               = "shared_network"
}

####################
# CNI (Business Solutions) Accounts
####################
provider "aws" {
  region              = local.aws_region
  allowed_account_ids = [local.aws_account_id.cni_dev]
  profile             = var.cni_dev_profile
  alias               = "cni_dev"
}

provider "aws" {
  region              = local.aws_region
  allowed_account_ids = [local.aws_account_id.cni_prod]
  profile             = var.cni_prod_profile
  alias               = "cni_prod"
}

provider "aws" {
  region              = local.aws_region
  allowed_account_ids = [local.aws_account_id.cni_stage]
  profile             = var.cni_stage_profile
  alias               = "cni_stage"
}

####################
# EE (Everything Energy) Accounts
####################
provider "aws" {
  region              = local.aws_region
  allowed_account_ids = [local.aws_account_id.ee_dev]
  profile             = var.ee_dev_profile
  alias               = "ee_dev"
}

provider "aws" {
  region              = local.aws_region
  allowed_account_ids = [local.aws_account_id.ee_prod]
  profile             = var.ee_prod_profile
  alias               = "ee_prod"
}

provider "aws" {
  region              = local.aws_region
  allowed_account_ids = [local.aws_account_id.ee_stage]
  profile             = var.ee_stage_profile
  alias               = "ee_stage"
}

####################
# GMD Accounts
####################
# provider "aws" {
#   region              = local.aws_region
#   allowed_account_ids = [local.aws_account_id.gmd_dev]
#   profile             = var.gmd_dev_profile
#   alias               = "gmd_dev"
# }

####################
# NEI Accounts
####################
provider "aws" {
  region              = local.aws_region
  allowed_account_ids = [local.aws_account_id.nei_dev]
  profile             = var.nei_dev_profile
  alias               = "nei_dev"
}

provider "aws" {
  region              = local.aws_region
  allowed_account_ids = [local.aws_account_id.nei_prod]
  profile             = var.nei_prod_profile
  alias               = "nei_prod"
}

provider "aws" {
  region              = local.aws_region
  allowed_account_ids = [local.aws_account_id.nei_sandbox]
  profile             = var.nei_sandbox_profile
  alias               = "nei_sandbox"
}

provider "aws" {
  region              = local.aws_region
  allowed_account_ids = [local.aws_account_id.nei_stage]
  profile             = var.nei_stage_profile
  alias               = "nei_stage"
}

####################
# NRG Accounts
####################
provider "aws" {
  region              = local.aws_region
  allowed_account_ids = [local.aws_account_id.nrg_dev]
  profile             = var.nrg_dev_profile
  alias               = "nrg_dev"
}

provider "aws" {
  region              = local.aws_region
  allowed_account_ids = [local.aws_account_id.nrg_prod]
  profile             = var.nrg_prod_profile
  alias               = "nrg_prod"
}

provider "aws" {
  region              = local.aws_region
  allowed_account_ids = [local.aws_account_id.nrg_sandbox]
  profile             = var.nrg_sandbox_profile
  alias               = "nrg_sandbox"
}

provider "aws" {
  region              = local.aws_region
  allowed_account_ids = [local.aws_account_id.nrg_stage]
  profile             = var.nrg_stage_profile
  alias               = "nrg_stage"
}

provider "aws" {
  region              = local.aws_region
  allowed_account_ids = [local.aws_account_id.nrg_prelive]
  profile             = var.nrg_prelive_profile
  alias               = "nrg_prelive"
}

####################
# NRG Datalake Accounts
####################
provider "aws" {
  region              = local.aws_region
  allowed_account_ids = [local.aws_account_id.nrg_datalake_dev]
  profile             = var.nrg_datalake_dev_profile
  alias               = "nrg_datalake_dev"
}

provider "aws" {
  region              = local.aws_region
  allowed_account_ids = [local.aws_account_id.nrg_datalake_prod]
  profile             = var.nrg_datalake_prod_profile
  alias               = "nrg_datalake_prod"
}

provider "aws" {
  region              = local.aws_region
  allowed_account_ids = [local.aws_account_id.nrg_datalake_sandbox]
  profile             = var.nrg_datalake_sandbox_profile
  alias               = "nrg_datalake_sandbox"
}

provider "aws" {
  region              = local.aws_region
  allowed_account_ids = [local.aws_account_id.nrg_datalake_stage]
  profile             = var.nrg_datalake_stage_profile
  alias               = "nrg_datalake_stage"
}

####################
# NRG PCI Accounts
####################
provider "aws" {
  region              = local.aws_region
  allowed_account_ids = [local.aws_account_id.nrg_pci_prod]
  profile             = var.nrg_pci_prod_profile
  alias               = "nrg_pci_prod"
}


####################
# Reliant Accounts
####################
provider "aws" {
  region              = local.aws_region
  allowed_account_ids = [local.aws_account_id.reliant_dev]
  profile             = var.reliant_dev_profile
  alias               = "reliant_dev"
}

provider "aws" {
  region              = local.aws_region
  allowed_account_ids = [local.aws_account_id.reliant_prelive]
  profile             = var.reliant_prelive_profile
  alias               = "reliant_prelive"
}

provider "aws" {
  region              = local.aws_region
  allowed_account_ids = [local.aws_account_id.reliant_prod]
  profile             = var.reliant_prod_profile
  alias               = "reliant_prod"
}

provider "aws" {
  region              = local.aws_region
  allowed_account_ids = [local.aws_account_id.reliant_sandbox]
  profile             = var.reliant_sandbox_profile
  alias               = "reliant_sandbox"
}

provider "aws" {
  region              = local.aws_region
  allowed_account_ids = [local.aws_account_id.reliant_stage]
  profile             = var.reliant_stage_profile
  alias               = "reliant_stage"
}
/*
####################
# Janis Accounts
####################
provider "aws" {
  region              = local.aws_region
  allowed_account_ids = [local.aws_account_id.janis_dev]
  profile             = var.janis_dev_profile
  alias               = "janis_dev"
}
*/
####################
# NE-Retail Accounts
####################
provider "aws" {
  region              = local.aws_region
  allowed_account_ids = [local.aws_account_id.ne_retail_dev]
  profile             = var.ne_retail_dev_profile
  alias               = "ne_retail_dev"
}
provider "aws" {
  region              = local.aws_region
  allowed_account_ids = [local.aws_account_id.ne_retail_stage]
  profile             = var.ne_retail_stage_profile
  alias               = "ne_retail_stage"
}
provider "aws" {
  region              = local.aws_region
  allowed_account_ids = [local.aws_account_id.ne_retail_prod]
  profile             = var.ne_retail_prod_profile
  alias               = "ne_retail_prod"
}
####################
# DEHQ Accounts
####################
provider "aws" {
  region              = local.aws_region
  allowed_account_ids = [local.aws_account_id.dehq_dev]
  profile             = var.dehq_dev_profile
  alias               = "dehq_dev"
}
provider "aws" {
  region              = local.aws_region
  allowed_account_ids = [local.aws_account_id.dehq_stage]
  profile             = var.dehq_stage_profile
  alias               = "dehq_stage"
}
provider "aws" {
  region              = local.aws_region
  allowed_account_ids = [local.aws_account_id.dehq_prod]
  profile             = var.dehq_prod_profile
  alias               = "dehq_prod"
}

####################
# Arhive and DE DC Migration Accounts
####################
provider "aws" {
  region              = local.aws_region
  allowed_account_ids = [local.aws_account_id.nrg_archive]
  profile             = var.nrg_archive_profile
  alias               = "nrg_archive"
}
provider "aws" {
  region              = local.aws_region
  allowed_account_ids = [local.aws_account_id.nrg_de_dc_dev]
  profile             = var.nrg_de_dc_dev_profile
  alias               = "nrg_de_dc_dev"
}
provider "aws" {
  region              = local.aws_region
  allowed_account_ids = [local.aws_account_id.nrg_de_dc_prod]
  profile             = var.nrg_de_dc_prod_profile
  alias               = "nrg_de_dc_prod"
}
####################
# Create Terraform core Identity Provider
####################
provider "aws" {
  region              = local.aws_region
  allowed_account_ids = [local.aws_account_id.nrg_core_identity]
  profile             = var.nrg_core_identity_profile
  alias               = "nrg_core_identity"
}
####################
# Home Protection Accounts
####################
provider "aws" {
  region              = local.aws_region
  allowed_account_ids = [local.aws_account_id.homeprotection_dev]
  profile             = var.homeprotection_dev_profile
  alias               = "homeprotection_dev"
}
provider "aws" {
  region              = local.aws_region
  allowed_account_ids = [local.aws_account_id.homeprotection_stage]
  profile             = var.homeprotection_stage_profile
  alias               = "homeprotection_stage"
}
provider "aws" {
  region              = local.aws_region
  allowed_account_ids = [local.aws_account_id.homeprotection_prod]
  profile             = var.homeprotection_prod_profile
  alias               = "homeprotection_prod"
}
####################
# DE Canada Accounts
####################
provider "aws" {
  region              = local.aws_region
  allowed_account_ids = [local.aws_account_id.de_canada_dev]
  profile             = var.de_canada_dev_profile
  alias               = "de_canada_dev"
}
provider "aws" {
  region              = local.aws_region
  allowed_account_ids = [local.aws_account_id.de_canada_stage]
  profile             = var.de_canada_stage_profile
  alias               = "de_canada_stage"
}
provider "aws" {
  region              = local.aws_region
  allowed_account_ids = [local.aws_account_id.de_canada_prelive]
  profile             = var.de_canada_prelive_profile
  alias               = "de_canada_prelive"
}
provider "aws" {
  region              = local.aws_region
  allowed_account_ids = [local.aws_account_id.de_canada_prod]
  profile             = var.de_canada_prod_profile
  alias               = "de_canada_prod"
}

####################
# Terraform base Accounts
####################
provider "aws" {
  region              = local.aws_region
  allowed_account_ids = [local.aws_account_id.nrg_terraform_dev]
  profile             = var.terraform_dev_profile
  alias               = "nrg_terraform_dev"
}
provider "aws" {
  region              = local.aws_region
  allowed_account_ids = [local.aws_account_id.cloudops_testing_spoke]
  profile             = var.cloudops_testing_spoke_profile
  alias               = "cloudops_testing_spoke"
}
provider "aws" {
  region              = local.aws_region
  allowed_account_ids = [local.aws_account_id.cloudops_testing]
  profile             = var.cloudops_testing_profile
  alias               = "cloudops_testing"
}
# provider "aws" {
#   region              = local.aws_region
#   allowed_account_ids = [local.aws_account_id.cloudops_testing_spoke]
#   profile             = var.cloudops_testing_spoke_profile
#   alias               = "cloudops_testing_spoke"
# }
####################
# Terraform AEM Accounts
####################
provider "aws" {
  region              = local.aws_region
  allowed_account_ids = [var.nrg_aem_sandbox_id]
  profile             = var.nrg_aem_sandbox_profile
  alias               = "nrg_aem_sandbox"
}
####################
# GME Accounts
####################
provider "aws" {
  region              = local.aws_region
  allowed_account_ids = [local.aws_account_id.gme_dev]
  profile             = var.gme_dev_profile
  alias               = "gme_dev"
}
provider "aws" {
  region              = local.aws_region
  allowed_account_ids = [local.aws_account_id.gme_stage]
  profile             = var.gme_stage_profile
  alias               = "gme_stage"
}
provider "aws" {
  region              = local.aws_region
  allowed_account_ids = [local.aws_account_id.gme_prelive]
  profile             = var.gme_prelive_profile
  alias               = "gme_prelive"
}
provider "aws" {
  region              = local.aws_region
  allowed_account_ids = [local.aws_account_id.gme_prod]
  profile             = var.gme_prod_profile
  alias               = "gme_prod"
}

####################
# DE Accounts
####################
provider "aws" {
  region              = local.aws_region
  allowed_account_ids = [local.aws_account_id.de_dev]
  profile             = var.de_dev_profile
  alias               = "de_dev"
}
provider "aws" {
  region              = local.aws_region
  allowed_account_ids = [local.aws_account_id.de_stage]
  profile             = var.de_stage_profile
  alias               = "de_stage"
}
provider "aws" {
  region              = local.aws_region
  allowed_account_ids = [local.aws_account_id.de_prelive]
  profile             = var.de_prelive_profile
  alias               = "de_prelive"
}
provider "aws" {
  region              = local.aws_region
  allowed_account_ids = [local.aws_account_id.de_prod]
  profile             = var.de_prod_profile
  alias               = "de_prod"
}
####################
# PCI Accounts
####################
provider "aws" {
  region              = local.aws_region
  allowed_account_ids = [local.aws_account_id.nrg_pci_dev]
  profile             = var.nrg_pci_dev_profile
  alias               = "nrg_pci_dev"
}
provider "aws" {
  region              = local.aws_region
  allowed_account_ids = [local.aws_account_id.nrg_pci_stage]
  profile             = var.nrg_pci_stage_profile
  alias               = "nrg_pci_stage"
}
provider "aws" {
  region              = local.aws_region
  allowed_account_ids = [local.aws_account_id.nrg_pci_prelive]
  profile             = var.nrg_pci_prelive_profile
  alias               = "nrg_pci_prelive"
}

####################
# Datalake Tooling Accounts
####################
provider "aws" {
  region              = local.aws_region
  allowed_account_ids = [local.aws_account_id.nrg_datalake_tools_dev]
  profile             = var.nrg_datalake_tools_dev_profile
  alias               = "nrg_datalake_tools_dev"
}

provider "aws" {
  region              = local.aws_region
  allowed_account_ids = [local.aws_account_id.nrg_datalake_tools_prod]
  profile             = var.nrg_datalake_tools_prod_profile
  alias               = "nrg_datalake_tools_prod"
}

####################
# NRG EAST Accounts
####################
provider "aws" {
  region              = local.aws_region
  allowed_account_ids = [local.aws_account_id.nrg_east_dev]
  profile             = var.nrg_east_dev_profile
  alias               = "nrg_east_dev"
}
provider "aws" {
  region              = local.aws_region
  allowed_account_ids = [local.aws_account_id.nrg_east_stage]
  profile             = var.nrg_east_stage_profile
  alias               = "nrg_east_stage"
}
provider "aws" {
  region              = local.aws_region
  allowed_account_ids = [local.aws_account_id.nrg_east_prelive]
  profile             = var.nrg_east_prelive_profile
  alias               = "nrg_east_prelive"
}
provider "aws" {
  region              = local.aws_region
  allowed_account_ids = [local.aws_account_id.nrg_east_prod]
  profile             = var.nrg_east_prod_profile
  alias               = "nrg_east_prod"
}

####################
# Goal Zero Accounts
####################
provider "aws" {
  region              = local.aws_region
  allowed_account_ids = [local.aws_account_id.goal_zero_dev]
  profile             = var.goal_zero_dev_profile
  alias               = "goal_zero_dev"
}
provider "aws" {
  region              = local.aws_region
  allowed_account_ids = [local.aws_account_id.goal_zero_stage]
  profile             = var.goal_zero_stage_profile
  alias               = "goal_zero_stage"
}
provider "aws" {
  region              = local.aws_region
  allowed_account_ids = [local.aws_account_id.goal_zero_alpha]
  profile             = var.goal_zero_alpha_profile
  alias               = "goal_zero_alpha"
}
provider "aws" {
  region              = local.aws_region
  allowed_account_ids = [local.aws_account_id.goal_zero_beta]
  profile             = var.goal_zero_beta_profile
  alias               = "goal_zero_beta"
}
provider "aws" {
  region              = local.aws_region
  allowed_account_ids = [local.aws_account_id.goal_zero_test]
  profile             = var.goal_zero_test_profile
  alias               = "goal_zero_test"
}

####################
# AFT Management Account
####################
provider "aws" {
  region              = local.aws_region
  allowed_account_ids = [local.aws_account_id.aft_management]
  profile             = var.aft_management_profile
  alias               = "aft_management"
}

####################
# Code Pipeline Account
####################
provider "aws" {
  region              = local.aws_region
  allowed_account_ids = [local.aws_account_id.codepipeline_dehq_brokerapi]
  profile             = var.codepipeline_dehq_brokerapi_profile
  alias               = "codepipeline_dehq_brokerapi"
}

####################
# DE Datalake Prod Account
####################
provider "aws" {
  region              = local.aws_region
  allowed_account_ids = [local.aws_account_id.de_datalake_prod]
  profile             = var.de_datalake_prod_profile
  alias               = "de_datalake_prod"
}

####################
# DE Hess Prod Account
####################
provider "aws" {
  region              = local.aws_region
  allowed_account_ids = [local.aws_account_id.de_hess_prod]
  profile             = var.de_hess_prod_profile
  alias               = "de_hess_prod"
}

####################
# Dev Alberta oam Account
####################
provider "aws" {
  region              = local.aws_region
  allowed_account_ids = [local.aws_account_id.dev_alberta_oam]
  profile             = var.dev_alberta_oam_profile
  alias               = "dev_alberta_oam"
}


####################
# DevTest DE digital Account
####################
provider "aws" {
  region              = local.aws_region
  allowed_account_ids = [local.aws_account_id.devtest_de_digital]
  profile             = var.devtest_de_digital_profile
  alias               = "devtest_de_digital"
}
####################
# DevTest DE digital legacy Account
####################
provider "aws" {
  region              = local.aws_region
  allowed_account_ids = [local.aws_account_id.devtest_de_digital_legacy]
  profile             = var.devtest_de_digital_legacy_profile
  alias               = "devtest_de_digital_legacy"
}

####################
# Devtest DEHQ Broker API Account
####################
provider "aws" {
  region              = local.aws_region
  allowed_account_ids = [local.aws_account_id.dev_test_dehq_brokerapi]
  profile             = var.dev_test_dehq_brokerapi_profile
  alias               = "dev_test_dehq_brokerapi"
}

####################
# NA Coreservices Account
####################
provider "aws" {
  region              = local.aws_region
  allowed_account_ids = [local.aws_account_id.na_coreservices]
  profile             = var.na_coreservices_profile
  alias               = "na_coreservices"
}

####################
# NA Networkservices Account
####################
provider "aws" {
  region              = local.aws_region
  allowed_account_ids = [local.aws_account_id.na_networkservices_prod]
  profile             = var.na_networkservices_prod_profile
  alias               = "na_networkservices_prod"
}

####################
# NRG Business appdev Account
####################
provider "aws" {
  region              = local.aws_region
  allowed_account_ids = [local.aws_account_id.nrg_business_appdev]
  profile             = var.nrg_business_appdev_profile
  alias               = "nrg_business_appdev"
}

####################
# NRG CCOE sandbox Accounts
####################
provider "aws" {
  region              = local.aws_region
  allowed_account_ids = [local.aws_account_id.nrg_ccoe_sandbox1]
  profile             = var.nrg_ccoe_sandbox1_profile
  alias               = "nrg_ccoe_sandbox1"
}

####################
# NRG Management Account
####################
provider "aws" {
  region              = local.aws_region
  allowed_account_ids = [local.aws_account_id.nrg_management]
  profile             = var.nrg_management_profile
  alias               = "nrg_management"
}

####################
# NRG Reliant Digital Account
####################
provider "aws" {
  region              = local.aws_region
  allowed_account_ids = [local.aws_account_id.nrg_reliant_digital]
  profile             = var.nrg_reliant_digital_profile
  alias               = "nrg_reliant_digital"
}

####################
# NRG Retail Analitycs Account
####################
provider "aws" {
  region              = local.aws_region
  allowed_account_ids = [local.aws_account_id.nrg_retail_analytics]
  profile             = var.nrg_retail_analytics_profile
  alias               = "nrg_retail_analytics"
}

####################
# NRG Retail Solar dev Account
####################
provider "aws" {
  region              = local.aws_region
  allowed_account_ids = [local.aws_account_id.nrg_retail_solar_dev]
  profile             = var.nrg_retail_solar_dev_profile
  alias               = "nrg_retail_solar_dev"
}

####################
# NRG Security Account
####################
provider "aws" {
  region              = local.aws_region
  allowed_account_ids = [local.aws_account_id.nrg_security]
  profile             = var.nrg_security_profile
  alias               = "nrg_security"
}


####################
# DEHQ Broker API Account
####################
provider "aws" {
  region              = local.aws_region
  allowed_account_ids = [local.aws_account_id.preprod_dehq_brokerapi]
  profile             = var.preprod_dehq_brokerapi_profile
  alias               = "preprod_dehq_brokerapi"
}

provider "aws" {
  region              = local.aws_region
  allowed_account_ids = [local.aws_account_id.prod_dehq_brokerapi]
  profile             = var.prod_dehq_brokerapi_profile
  alias               = "prod_dehq_brokerapi"
}

####################
# Alberta OAM  Accounts
####################
provider "aws" {
  region              = local.aws_region
  allowed_account_ids = [local.aws_account_id.prod_alberta_oam]
  profile             = var.prod_alberta_oam_profile
  alias               = "prod_alberta_oam"
}

provider "aws" {
  region              = local.aws_region
  allowed_account_ids = [local.aws_account_id.test_alberta_oam]
  profile             = var.test_alberta_oam_profile
  alias               = "test_alberta_oam"
}

####################
# DE digital  Accounts
####################
provider "aws" {
  region              = local.aws_region
  allowed_account_ids = [local.aws_account_id.prod_de_digital]
  profile             = var.prod_de_digital_profile
  alias               = "prod_de_digital"
}

provider "aws" {
  region              = local.aws_region
  allowed_account_ids = [local.aws_account_id.prod_de_digital_legacy]
  profile             = var.prod_de_digital_legacy_profile
  alias               = "prod_de_digital_legacy"
}

provider "aws" {
  region              = local.aws_region
  allowed_account_ids = [local.aws_account_id.preprod_de_digital]
  profile             = var.preprod_de_digital_profile
  alias               = "preprod_de_digital"
}

####################
# Create Terraform service account
####################
resource "aws_iam_user" "terraform_user" {
  name = "svc-terraform-cloud"
}

resource "aws_iam_user" "terraform_user_dev" {
  name = "svc-terraform-cloud-dev"
}
resource "aws_iam_user" "terraform_user_stage" {
  name = "svc-terraform-cloud-stage"
}
resource "aws_iam_user" "terraform_user_prelive" {
  name = "svc-terraform-cloud-prelive"
}
resource "aws_iam_user" "terraform_user_prod" {
  name = "svc-terraform-cloud-prod"
}
module "terraform_cloud_identity_role" {
  source = "../../modules/cross-account-role"

  role_name        = "TerraformCloudExecutionRole"
  role_description = "Cross-account role for Terraform Cloud"
  policy_type      = local.policy_type
  trusted_arns     = [aws_iam_user.terraform_user.arn, aws_iam_user.terraform_user_prelive.arn]
  inline_policies = {
    AccountSecurityBaseline  = data.aws_iam_policy_document.security_baseline_access.json
    IAMManageServiceAccounts = data.aws_iam_policy_document.manage_service_accounts.json
  }
}
####################
# Cross-Account Roles for Base Control Tower Accounts
####################
module "terraform_cloud_master_role" {
  source = "../../modules/cross-account-role"
  providers = {
    aws = aws.master
  }

  role_name        = "TerraformCloudExecutionRole"
  role_description = "Cross-account role for Terraform Cloud"
  policy_type      = local.policy_type
  trusted_arns     = [aws_iam_user.terraform_user.arn, aws_iam_user.terraform_user_prelive.arn]
  managed_policy_names = local.environment_account_managed_policies
  inline_policies = {
    AccountSecurityBaseline = data.aws_iam_policy_document.security_baseline_access.json
    SSOManagement           = data.aws_iam_policy_document.sso_management.json
  }
}

module "terraform_cloud_audit_role" {
  source = "../../modules/cross-account-role"
  providers = {
    aws = aws.audit
  }

  role_name        = "TerraformCloudExecutionRole"
  role_description = "Cross-account role for Terraform Cloud"
  policy_type      = local.policy_type
  trusted_arns     = [aws_iam_user.terraform_user.arn, aws_iam_user.terraform_user_prelive.arn]
  managed_policy_names = local.environment_account_managed_policies
  inline_policies = {
    AccountSecurityBaseline = data.aws_iam_policy_document.security_baseline_access.json
  }
}

module "terraform_cloud_log_archive_role" {
  source = "../../modules/cross-account-role"
  providers = {
    aws = aws.log_archive
  }

  role_name        = "TerraformCloudExecutionRole"
  role_description = "Cross-account role for Terraform Cloud"
  policy_type      = local.policy_type
  trusted_arns     = [aws_iam_user.terraform_user.arn, aws_iam_user.terraform_user_prelive.arn]
  inline_policies = {
    AccountSecurityBaseline = data.aws_iam_policy_document.security_baseline_access.json
    S3LogBucketManagement   = data.aws_iam_policy_document.s3_log_bucket_management.json
  }
}

##################
## Cross-Account Role Cloud Center of Excellence managed Accounts
##################
module "terraform_cloud_nrg_ccoe_governance_role" {
  source = "../../modules/cross-account-role"
  providers = {
    aws = aws.nrg_ccoe_governance
  }

  role_name            = "TFC"
  role_description     = "Cross-account role for Terraform Cloud"
  policy_type          = local.policy_type
  trusted_arns         = [aws_iam_user.terraform_user.arn, aws_iam_user.terraform_user_prelive.arn]
  managed_policy_names = local.environment_account_managed_policies
  inline_policies      = local.environment_account_custom_policies
}

module "terraform_cloud_nrg_ccoe_sandbox_role" {
  source = "../../modules/cross-account-role"
  providers = {
    aws = aws.nrg_ccoe_sandbox
  }

  role_name            = "TFC"
  role_description     = "Cross-account role for Terraform Cloud"
  policy_type          = local.policy_type
  trusted_arns         = [aws_iam_user.terraform_user_dev.arn, aws_iam_user.terraform_user_dev.arn]
  managed_policy_names = local.environment_account_managed_policies
  inline_policies      = local.environment_account_custom_policies
}

##################
## Cross-Account Role for NRG VDI DR Account
##################
module "terraform_cloud_nrg_virtualdesktop_dr_role" {
  source = "../../modules/cross-account-role"
  providers = {
    aws = aws.nrg_virtualdesktop_dr
  }

  role_name            = "TFC"
  role_description     = "Cross-account role for Terraform Cloud"
  policy_type          = local.policy_type
  trusted_arns         = [aws_iam_user.terraform_user.arn, aws_iam_user.terraform_user_prelive.arn]
  managed_policy_names = local.environment_account_managed_policies
  inline_policies      = local.environment_account_custom_policies
}

##################
## Cross-Account Role for NRG SAP Finance Account
##################
module "terraform_cloud_nrg_sap_finance_role" {
  source = "../../modules/cross-account-role"
  providers = {
    aws = aws.nrg_sap_finance
  }

  role_name            = "TFC"
  role_description     = "Cross-account role for Terraform Cloud"
  policy_type          = local.policy_type
  trusted_arns         = [aws_iam_user.terraform_user.arn, aws_iam_user.terraform_user_prelive.arn]
  managed_policy_names = local.environment_account_managed_policies
  inline_policies      = local.environment_account_custom_policies
}

####################
# Cross-Account Role for NRG Shared Network Account
####################
module "terraform_cloud_shared_network_role" {
  source = "../../modules/cross-account-role"
  providers = {
    aws = aws.shared_network
  }

  role_name            = "TerraformCloudExecutionRole"
  role_description     = "Cross-account role for Terraform Cloud"
  policy_type          = local.policy_type
  trusted_arns         = [aws_iam_user.terraform_user.arn, aws_iam_user.terraform_user_prelive.arn]
  managed_policy_names = local.environment_account_managed_policies
  inline_policies      = local.environment_account_custom_policies
}

####################
# Cross-Account Roles for CNI (Business Solutions) Accounts
####################
module "terraform_cloud_cni_dev_role" {
  source = "../../modules/cross-account-role"
  providers = {
    aws = aws.cni_dev
  }

  role_name            = "TFC"
  role_description     = "Cross-account role for Terraform Cloud"
  policy_type          = local.policy_type
  trusted_arns         = [aws_iam_user.terraform_user.arn, aws_iam_user.terraform_user_dev.arn]
  managed_policy_names = local.environment_account_managed_policies
  inline_policies      = local.environment_account_custom_policies
}

module "terraform_cloud_cni_prod_role" {
  source = "../../modules/cross-account-role"
  providers = {
    aws = aws.cni_prod
  }

  role_name            = "TerraformCloudExecutionRole"
  role_description     = "Cross-account role for Terraform Cloud"
  policy_type          = local.policy_type
  trusted_arns         = [aws_iam_user.terraform_user.arn, aws_iam_user.terraform_user_prod.arn]
  managed_policy_names = local.environment_account_managed_policies
  inline_policies      = local.environment_account_custom_policies
}

module "terraform_cloud_cni_stage_role" {
  source = "../../modules/cross-account-role"
  providers = {
    aws = aws.cni_stage
  }

  role_name            = "TFC"
  role_description     = "Cross-account role for Terraform Cloud"
  policy_type          = local.policy_type
  trusted_arns         = [aws_iam_user.terraform_user.arn, aws_iam_user.terraform_user_stage.arn]
  managed_policy_names = local.environment_account_managed_policies
  inline_policies      = local.environment_account_custom_policies
}

####################
# Cross-Account Roles for EE (Everything Energy) Accounts
####################
module "terraform_cloud_ee_dev_role" {
  source = "../../modules/cross-account-role"
  providers = {
    aws = aws.ee_dev
  }

  role_name            = "TFC"
  role_description     = "Cross-account role for Terraform Cloud"
  policy_type          = local.policy_type
  trusted_arns         = [aws_iam_user.terraform_user.arn, aws_iam_user.terraform_user_dev.arn]
  managed_policy_names = local.environment_account_managed_policies
  inline_policies      = local.environment_account_custom_policies
}

module "terraform_cloud_ee_prod_role" {
  source = "../../modules/cross-account-role"
  providers = {
    aws = aws.ee_prod
  }

  role_name            = "TerraformCloudExecutionRole"
  role_description     = "Cross-account role for Terraform Cloud"
  policy_type          = local.policy_type
  trusted_arns         = [aws_iam_user.terraform_user.arn,aws_iam_user.terraform_user_prod.arn]
  managed_policy_names = local.environment_account_managed_policies
  inline_policies      = local.environment_account_custom_policies
}

module "terraform_cloud_ee_stage_role" {
  source = "../../modules/cross-account-role"
  providers = {
    aws = aws.ee_stage
  }

  role_name            = "TerraformCloudExecutionRole"
  role_description     = "Cross-account role for Terraform Cloud"
  policy_type          = local.policy_type
  trusted_arns         = [aws_iam_user.terraform_user.arn, aws_iam_user.terraform_user_stage.arn]
  managed_policy_names = local.environment_account_managed_policies
  inline_policies      = local.environment_account_custom_policies
}

####################
# Cross-Account Roles for NEI Accounts
####################
module "terraform_cloud_nei_sandbox_role" {
  source = "../../modules/cross-account-role"
  providers = {
    aws = aws.nei_sandbox
  }

  role_name            = local.tfc_cross_account_dev_role
  role_description     = "Cross-account role for Terraform Cloud"
  policy_type          = local.policy_type
  trusted_arns         = [aws_iam_user.terraform_user_dev.arn]
  managed_policy_names = local.environment_account_managed_policies
  inline_policies      = local.environment_account_custom_policies
}

module "terraform_cloud_nei_dev_role" {
  source = "../../modules/cross-account-role"
  providers = {
    aws = aws.nei_dev
  }

  role_name            = "TerraformCloudExecutionRole"
  role_description     = "Cross-account role for Terraform Cloud"
  policy_type          = local.policy_type
  trusted_arns         = [aws_iam_user.terraform_user.arn, aws_iam_user.terraform_user_dev.arn]
  managed_policy_names = local.environment_account_managed_policies
  inline_policies      = local.environment_account_custom_policies
}

module "terraform_cloud_nei_prod_role" {
  source = "../../modules/cross-account-role"
  providers = {
    aws = aws.nei_prod
  }

  role_name            = "TerraformCloudExecutionRole"
  role_description     = "Cross-account role for Terraform Cloud"
  policy_type          = local.policy_type
  trusted_arns         = [aws_iam_user.terraform_user.arn, aws_iam_user.terraform_user_prod.arn]
  managed_policy_names = local.environment_account_managed_policies
  inline_policies      = local.environment_account_custom_policies
}

module "terraform_cloud_nei_stage_role" {
  source = "../../modules/cross-account-role"
  providers = {
    aws = aws.nei_stage
  }

  role_name            = "TerraformCloudExecutionRole"
  role_description     = "Cross-account role for Terraform Cloud"
  policy_type          = local.policy_type
  trusted_arns         = [aws_iam_user.terraform_user.arn, aws_iam_user.terraform_user_stage.arn]
  managed_policy_names = local.environment_account_managed_policies
  inline_policies      = local.environment_account_custom_policies
}

####################
# Cross-Account Roles for NRG Accounts
####################
module "terraform_cloud_nrg_dev_role" {
  source = "../../modules/cross-account-role"
  providers = {
    aws = aws.nrg_dev
  }

  role_name            = "TerraformCloudExecutionRole"
  role_description     = "Cross-account role for Terraform Cloud"
  policy_type          = local.policy_type
  trusted_arns         = [aws_iam_user.terraform_user.arn, aws_iam_user.terraform_user_dev.arn]
  managed_policy_names = local.environment_account_managed_policies
  inline_policies      = local.environment_account_custom_policies
}

module "terraform_cloud_nrg_prod_role" {
  source = "../../modules/cross-account-role"
  providers = {
    aws = aws.nrg_prod
  }

  role_name            = "TerraformCloudExecutionRole"
  role_description     = "Cross-account role for Terraform Cloud"
  policy_type          = local.policy_type
  trusted_arns         = [aws_iam_user.terraform_user.arn, aws_iam_user.terraform_user_prod.arn]
  managed_policy_names = local.environment_account_managed_policies
  inline_policies      = local.environment_account_custom_policies
}

module "terraform_cloud_nrg_sandbox_role" {
  source = "../../modules/cross-account-role"
  providers = {
    aws = aws.nrg_sandbox
  }

  role_name            = "TerraformCloudExecutionRole"
  role_description     = "Cross-account role for Terraform Cloud"
  policy_type          = local.policy_type
  trusted_arns         = [aws_iam_user.terraform_user.arn, aws_iam_user.terraform_user_dev.arn]
  managed_policy_names = local.environment_account_managed_policies
  inline_policies      = local.environment_account_custom_policies
}

module "terraform_cloud_nrg_stage_role" {
  source = "../../modules/cross-account-role"
  providers = {
    aws = aws.nrg_stage
  }

  role_name            = "TerraformCloudExecutionRole"
  role_description     = "Cross-account role for Terraform Cloud"
  policy_type          = local.policy_type
  trusted_arns         = [aws_iam_user.terraform_user.arn, aws_iam_user.terraform_user_stage.arn]
  managed_policy_names = local.environment_account_managed_policies
  inline_policies      = local.environment_account_custom_policies
}

module "terraform_cloud_nrg_prelive_role" {
  source = "../../modules/cross-account-role"
  providers = {
    aws = aws.nrg_prelive
  }

  role_name            = "TerraformCloudExecutionRole"
  role_description     = "Cross-account role for Terraform Cloud"
  policy_type          = local.policy_type
  trusted_arns         = [aws_iam_user.terraform_user.arn, aws_iam_user.terraform_user_prelive.arn]
  managed_policy_names = local.environment_account_managed_policies
  inline_policies      = local.environment_account_custom_policies
}

####################
# Cross-Account Roles for NRG Datalake Accounts
####################
module "terraform_cloud_nrg_datalake_dev_role" {
  source = "../../modules/cross-account-role"
  providers = {
    aws = aws.nrg_datalake_dev
  }

  role_name            = "TFC"
  role_description     = "Cross-account role for Terraform Cloud"
  policy_type          = local.policy_type
  trusted_arns         = [aws_iam_user.terraform_user.arn, aws_iam_user.terraform_user_dev.arn]
  managed_policy_names = local.environment_account_managed_policies
  inline_policies      = local.environment_account_custom_policies
}

module "terraform_cloud_nrg_datalake_prod_role" {
  source = "../../modules/cross-account-role"
  providers = {
    aws = aws.nrg_datalake_prod
  }

  role_name            = "TFC"
  role_description     = "Cross-account role for Terraform Cloud"
  policy_type          = local.policy_type
  trusted_arns         = [aws_iam_user.terraform_user.arn, aws_iam_user.terraform_user_prod.arn]
  managed_policy_names = local.environment_account_managed_policies
  inline_policies      = local.environment_account_custom_policies
}

module "terraform_cloud_nrg_datalake_sandbox_role" {
  source = "../../modules/cross-account-role"
  providers = {
    aws = aws.nrg_datalake_sandbox
  }

  role_name            = "TFC"
  role_description     = "Cross-account role for Terraform Cloud"
  policy_type          = local.policy_type
  trusted_arns         = [aws_iam_user.terraform_user.arn, aws_iam_user.terraform_user_dev.arn]
  managed_policy_names = local.environment_account_managed_policies
  inline_policies      = local.environment_account_custom_policies
}

module "terraform_cloud_nrg_datalake_stage_role" {
  source = "../../modules/cross-account-role"
  providers = {
    aws = aws.nrg_datalake_stage
  }

  role_name            = "TFC"
  role_description     = "Cross-account role for Terraform Cloud"
  policy_type          = local.policy_type
  trusted_arns         = [aws_iam_user.terraform_user.arn, aws_iam_user.terraform_user_stage.arn]
  managed_policy_names = local.environment_account_managed_policies
  inline_policies      = local.environment_account_custom_policies
}

####################
# Cross-Account Roles for NRG PCI Accounts
####################
module "terraform_cloud_nrg_pci_prod_role" {
  source = "../../modules/cross-account-role"
  providers = {
    aws = aws.nrg_pci_prod
  }

  role_name            = "TFC"
  role_description     = "Cross-account role for Terraform Cloud"
  policy_type          = local.policy_type
  trusted_arns         = [aws_iam_user.terraform_user.arn, aws_iam_user.terraform_user_prod.arn]
  managed_policy_names = local.environment_account_managed_policies
  inline_policies      = local.environment_account_custom_policies
}

####################
# Cross-Account Roles for Reliant Accounts
####################
module "terraform_cloud_reliant_dev_role" {
  source = "../../modules/cross-account-role"
  providers = {
    aws = aws.reliant_dev
  }

  role_name            = "TerraformCloudExecutionRole"
  role_description     = "Cross-account role for Terraform Cloud"
  policy_type          = local.policy_type
  trusted_arns         = [aws_iam_user.terraform_user.arn, aws_iam_user.terraform_user_dev.arn ]
  managed_policy_names = local.environment_account_managed_policies
  inline_policies      = local.environment_account_custom_policies
}

module "terraform_cloud_reliant_prelive_role" {
  source = "../../modules/cross-account-role"
  providers = {
    aws = aws.reliant_prelive
  }

  role_name            = "TerraformCloudExecutionRole"
  role_description     = "Cross-account role for Terraform Cloud"
  policy_type          = local.policy_type
  trusted_arns         = [aws_iam_user.terraform_user.arn, aws_iam_user.terraform_user_prelive.arn]
  managed_policy_names = local.environment_account_managed_policies
  inline_policies      = local.environment_account_custom_policies
}

module "terraform_cloud_reliant_prod_role" {
  source = "../../modules/cross-account-role"
  providers = {
    aws = aws.reliant_prod
  }

  role_name            = "TerraformCloudExecutionRole"
  role_description     = "Cross-account role for Terraform Cloud"
  policy_type          = local.policy_type
  trusted_arns         = [aws_iam_user.terraform_user.arn, aws_iam_user.terraform_user_prod.arn]
  managed_policy_names = local.environment_account_managed_policies
  inline_policies      = local.environment_account_custom_policies
}

module "terraform_cloud_reliant_sandbox_role" {
  source = "../../modules/cross-account-role"
  providers = {
    aws = aws.reliant_sandbox
  }

  role_name            = "TFC"
  role_description     = "Cross-account role for Terraform Cloud"
  policy_type          = local.policy_type
  trusted_arns         = [aws_iam_user.terraform_user.arn, aws_iam_user.terraform_user_dev.arn]
  managed_policy_names = local.environment_account_managed_policies
  inline_policies      = local.environment_account_custom_policies
}

module "terraform_cloud_reliant_stage_role" {
  source = "../../modules/cross-account-role"
  providers = {
    aws = aws.reliant_stage
  }

  role_name            = "TFC"
  role_description     = "Cross-account role for Terraform Cloud"
  policy_type          = local.policy_type
  trusted_arns         = [aws_iam_user.terraform_user.arn, aws_iam_user.terraform_user_stage.arn]
  managed_policy_names = local.environment_account_managed_policies
  inline_policies      = local.environment_account_custom_policies
}

####################
# Cross-Account Roles for ne_retail Accounts
####################
module "terraform_cloud_ne_retail_dev_role" {
  source = "../../modules/cross-account-role"
  providers = {
    aws = aws.ne_retail_dev
  }

  role_name            = local.tfc_cross_account_dev_role
  role_description     = "Cross-account role for Terraform Cloud"
  policy_type          = local.policy_type
  trusted_arns         = [aws_iam_user.terraform_user_dev.arn]
  managed_policy_names = local.environment_account_managed_policies
  inline_policies      = local.environment_account_custom_policies
}
module "terraform_cloud_ne_retail_stage_role" {
  source = "../../modules/cross-account-role"
  providers = {
    aws = aws.ne_retail_stage
  }

  role_name            = local.tfc_cross_account_stage_role
  role_description     = "Cross-account role for Terraform Cloud"
  policy_type          = local.policy_type
  trusted_arns         = [aws_iam_user.terraform_user_stage.arn]
  managed_policy_names = local.environment_account_managed_policies
  inline_policies      = local.environment_account_custom_policies
}
module "terraform_cloud_ne_retail_prod_role" {
  source = "../../modules/cross-account-role"
  providers = {
    aws = aws.ne_retail_prod
  }

  role_name            = local.tfc_cross_account_prod_role
  role_description     = "Cross-account role for Terraform Cloud"
  policy_type          = local.policy_type
  trusted_arns         = [aws_iam_user.terraform_user_prod.arn]
  managed_policy_names = local.environment_account_managed_policies
  inline_policies      = local.environment_account_custom_policies
}
####################
# Cross-Account Roles for dehq Accounts
####################
module "terraform_cloud_dehq_dev_role" {
  source = "../../modules/cross-account-role"
  providers = {
    aws = aws.dehq_dev
  }

  role_name            = local.tfc_cross_account_dev_role
  role_description     = "Cross-account role for Terraform Cloud"
  policy_type          = local.policy_type
  trusted_arns         = [aws_iam_user.terraform_user_dev.arn]
  managed_policy_names = local.environment_account_managed_policies
  inline_policies      = local.environment_account_custom_policies
}
module "terraform_cloud_dehq_stage_role" {
  source = "../../modules/cross-account-role"
  providers = {
    aws = aws.dehq_stage
  }

  role_name            = local.tfc_cross_account_stage_role
  role_description     = "Cross-account role for Terraform Cloud"
  policy_type          = local.policy_type
  trusted_arns         = [aws_iam_user.terraform_user_stage.arn]
  managed_policy_names = local.environment_account_managed_policies
  inline_policies      = local.environment_account_custom_policies
}
module "terraform_cloud_dehq_prod_role" {
  source = "../../modules/cross-account-role"
  providers = {
    aws = aws.dehq_prod
  }

  role_name            = local.tfc_cross_account_prod_role
  role_description     = "Cross-account role for Terraform Cloud"
  policy_type          = local.policy_type
  trusted_arns         = [aws_iam_user.terraform_user_prod.arn]
  managed_policy_names = local.environment_account_managed_policies
  inline_policies      = local.environment_account_custom_policies
}
####################
# Cross-Account Roles for archive and de dc migration Accounts
####################
module "terraform_cloud_nrg_archive_role" {
  source = "../../modules/cross-account-role"
  providers = {
    aws = aws.nrg_archive
  }

  role_name            = local.tfc_cross_account_prod_role
  role_description     = "Cross-account role for Terraform Cloud"
  policy_type          = local.policy_type
  trusted_arns         = [aws_iam_user.terraform_user_prod.arn]
  managed_policy_names = local.environment_account_managed_policies
  inline_policies      = local.environment_account_custom_policies
}

module "terraform_cloud_nrg_de_dc_dev_role" {
  source = "../../modules/cross-account-role"
  providers = {
    aws = aws.nrg_de_dc_dev
  }

  role_name            = local.tfc_cross_account_dev_role
  role_description     = "Cross-account role for Terraform Cloud"
  policy_type          = local.policy_type
  trusted_arns         = [aws_iam_user.terraform_user_dev.arn]
  managed_policy_names = local.environment_account_managed_policies
  inline_policies      = local.environment_account_custom_policies
}

module "terraform_cloud_nrg_de_dc_prod_role" {
  source = "../../modules/cross-account-role"
  providers = {
    aws = aws.nrg_de_dc_prod
  }

  role_name            = local.tfc_cross_account_prod_role
  role_description     = "Cross-account role for Terraform Cloud"
  policy_type          = local.policy_type
  trusted_arns         = [aws_iam_user.terraform_user_prod.arn]
  managed_policy_names = local.environment_account_managed_policies
  inline_policies      = local.environment_account_custom_policies
}

module "terraform_cloud_nrg_core_identity_role" {
  source = "../../modules/cross-account-role"
  providers = {
    aws = aws.nrg_core_identity
  }

  role_name            = local.tfc_cross_account_prod_role
  role_description     = "Cross-account role for Terraform Cloud"
  policy_type          = local.policy_type
  trusted_arns         = [aws_iam_user.terraform_user_prod.arn]
  managed_policy_names = local.environment_account_managed_policies
  inline_policies      = local.environment_account_custom_policies
}


####################
# Cross-Account Roles for homeprotection Accounts
####################
module "terraform_cloud_homeprotection_dev_role" {
  source = "../../modules/cross-account-role"
  providers = {
    aws = aws.homeprotection_dev
  }

  role_name            = local.tfc_cross_account_dev_role
  role_description     = "Cross-account role for Terraform Cloud"
  policy_type          = local.policy_type
  trusted_arns         = [aws_iam_user.terraform_user_dev.arn]
  managed_policy_names = local.environment_account_managed_policies
  inline_policies      = local.environment_account_custom_policies
}
module "terraform_cloud_homeprotection_stage_role" {
  source = "../../modules/cross-account-role"
  providers = {
    aws = aws.homeprotection_stage
  }

  role_name            = local.tfc_cross_account_stage_role
  role_description     = "Cross-account role for Terraform Cloud"
  policy_type          = local.policy_type
  trusted_arns         = [aws_iam_user.terraform_user_stage.arn]
  managed_policy_names = local.environment_account_managed_policies
  inline_policies      = local.environment_account_custom_policies
}
module "terraform_cloud_homeprotection_prod_role" {
  source = "../../modules/cross-account-role"
  providers = {
    aws = aws.homeprotection_prod
  }

  role_name            = local.tfc_cross_account_prod_role
  role_description     = "Cross-account role for Terraform Cloud"
  policy_type          = local.policy_type
  trusted_arns         = [aws_iam_user.terraform_user_prod.arn]
  managed_policy_names = local.environment_account_managed_policies
  inline_policies      = local.environment_account_custom_policies
}
####################
# Cross-Account Roles for de_canada Accounts
####################
module "terraform_cloud_de_canada_dev_role" {
  source = "../../modules/cross-account-role"
  providers = {
    aws = aws.de_canada_dev
  }

  role_name            = local.tfc_cross_account_dev_role
  role_description     = "Cross-account role for Terraform Cloud"
  policy_type          = local.policy_type
  trusted_arns         = [aws_iam_user.terraform_user_dev.arn]
  managed_policy_names = local.environment_account_managed_policies
  inline_policies      = local.environment_account_custom_policies
}
module "terraform_cloud_de_canada_stage_role" {
  source = "../../modules/cross-account-role"
  providers = {
    aws = aws.de_canada_stage
  }

  role_name            = local.tfc_cross_account_stage_role
  role_description     = "Cross-account role for Terraform Cloud"
  policy_type          = local.policy_type
  trusted_arns         = [aws_iam_user.terraform_user_stage.arn]
  managed_policy_names = local.environment_account_managed_policies
  inline_policies      = local.environment_account_custom_policies
}
module "terraform_cloud_de_canada_prelive_role" {
  source = "../../modules/cross-account-role"
  providers = {
    aws = aws.de_canada_prelive
  }

  role_name            = local.tfc_cross_account_prelive_role
  role_description     = "Cross-account role for Terraform Cloud"
  policy_type          = local.policy_type
  trusted_arns         = [aws_iam_user.terraform_user_prelive.arn]
  managed_policy_names = local.environment_account_managed_policies
  inline_policies      = local.environment_account_custom_policies
}
module "terraform_cloud_de_canada_prod_role" {
  source = "../../modules/cross-account-role"
  providers = {
    aws = aws.de_canada_prod
  }

  role_name            = local.tfc_cross_account_prod_role
  role_description     = "Cross-account role for Terraform Cloud"
  policy_type          = local.policy_type
  trusted_arns         = [aws_iam_user.terraform_user_prod.arn]
  managed_policy_names = local.environment_account_managed_policies
  inline_policies      = local.environment_account_custom_policies
}
####################
# Cross-Account Roles for cirro Accounts
####################
# module "terraform_cloud_cirro_dev_role" {
#   source = "../../modules/cross-account-role"
#   providers = {
#     aws = aws.cirro_dev
#   }

#   role_name            = local.tfc_cross_account_dev_role
#   role_description     = "Cross-account role for Terraform Cloud"
#   policy_type          = local.policy_type
#   trusted_arns         = [aws_iam_user.terraform_user_dev.arn]
#   managed_policy_names = local.environment_account_managed_policies
#   inline_policies      = local.environment_account_custom_policies
# }
# module "terraform_cloud_cirro_stage_role" {
#   source = "../../modules/cross-account-role"
#   providers = {
#     aws = aws.cirro_stage
#   }

#   role_name            = local.tfc_cross_account_stage_role
#   role_description     = "Cross-account role for Terraform Cloud"
#   policy_type          = local.policy_type
#   trusted_arns         = [aws_iam_user.terraform_user_stage.arn]
#   managed_policy_names = local.environment_account_managed_policies
#   inline_policies      = local.environment_account_custom_policies
# }
# module "terraform_cloud_cirro_prod_role" {
#   source = "../../modules/cross-account-role"
#   providers = {
#     aws = aws.cirro_prod
#   }

#   role_name            = local.tfc_cross_account_prod_role
#   role_description     = "Cross-account role for Terraform Cloud"
#   policy_type          = local.policy_type
#   trusted_arns         = [aws_iam_user.terraform_user_prod.arn]
#   managed_policy_names = local.environment_account_managed_policies
#   inline_policies      = local.environment_account_custom_policies
# }

####################
# Cross-Account Roles for terraform base Accounts
####################
module "terraform_cloud_terraform_dev_role" {
  source = "../../modules/cross-account-role"
  providers = {
    aws = aws.nrg_terraform_dev
  }

  role_name            = local.tfc_cross_account_dev_role
  role_description     = "Cross-account role for Terraform Cloud"
  policy_type          = local.policy_type
  trusted_arns         = [aws_iam_user.terraform_user_dev.arn]
  managed_policy_names = local.environment_account_managed_policies
  inline_policies      = local.environment_account_custom_policies
}
module "terraform_cloud_cloudops_testing_spoke_role" {
  source = "../../modules/cross-account-role"
  providers = {
    aws = aws.cloudops_testing_spoke
  }

  role_name            = local.tfc_cross_account_stage_role
  role_description     = "Cross-account role for Terraform Cloud"
  policy_type          = local.policy_type
  trusted_arns         = [aws_iam_user.terraform_user_stage.arn]
  managed_policy_names = local.environment_account_managed_policies
  inline_policies      = local.environment_account_custom_policies
}

module "terraform_cloud_cloudops_testing_role" {
  source = "../../modules/cross-account-role"
  providers = {
    aws = aws.cloudops_testing
  }

  role_name            = local.tfc_cross_account_stage_role
  role_description     = "Cross-account role for Terraform Cloud"
  policy_type          = local.policy_type
  trusted_arns         = [aws_iam_user.terraform_user_stage.arn]
  managed_policy_names = local.environment_account_managed_policies
  inline_policies      = local.environment_account_custom_policies
}
####################
# Cross-Account Roles for nrg aem Accounts
####################
module "terraform_cloud_nrg_aem_sandbox_role" {
  source = "../../modules/cross-account-role"
  providers = {
    aws = aws.nrg_aem_sandbox
  }

  role_name            = "TFC"
  role_description     = "Cross-account role for Terraform Cloud"
  policy_type          = local.policy_type
  trusted_arns         = [aws_iam_user.terraform_user_dev.arn, aws_iam_user.terraform_user_dev.arn]
  managed_policy_names = local.environment_account_managed_policies
  inline_policies      = local.environment_account_custom_policies
}
####################
# CCR Accounts
####################
provider "aws" {
  region              = local.aws_region
  allowed_account_ids = [local.aws_account_id.nrg_ccr_dev]
  profile             = var.nrg_ccr_dev_profile
  alias               = "nrg_ccr_dev"
}
provider "aws" {
  region              = local.aws_region
  allowed_account_ids = [local.aws_account_id.nrg_ccr_stage]
  profile             = var.nrg_ccr_stage_profile
  alias               = "nrg_ccr_stage"
}
provider "aws" {
  region              = local.aws_region
  allowed_account_ids = [local.aws_account_id.nrg_ccr_prod]
  profile             = var.nrg_ccr_prod_profile
  alias               = "nrg_ccr_prod"
}
####################
# Shared Tooling Accounts
####################
provider "aws" {
  region              = local.aws_region
  allowed_account_ids = [local.aws_account_id.nrg_shared_tooling_dev]
  profile             = var.nrg_shared_tooling_dev_profile
  alias               = "nrg_shared_tooling_dev"
}

provider "aws" {
  region              = local.aws_region
  allowed_account_ids = [local.aws_account_id.nrg_shared_tooling_prod]
  profile             = var.nrg_shared_tooling_prod_profile
  alias               = "nrg_shared_tooling_prod"
}
####################
# de nadecorp Accounts
####################
provider "aws" {
  region              = local.aws_region
  allowed_account_ids = [local.aws_account_id.de_nadecorp_prod]
  profile             = var.de_nadecorp_prod_profile
  alias               = "de_nadecorp_prod"
}
####################
# Cross-Account Roles for nrg ccr Accounts
####################
module "terraform_cloud_nrg_ccr_dev_role" {
  source = "../../modules/cross-account-role"
  providers = {
    aws = aws.nrg_ccr_dev
  }

  role_name            = local.tfc_cross_account_dev_role
  role_description     = "Cross-account role for Terraform Cloud"
  policy_type          = local.policy_type
  trusted_arns         = [aws_iam_user.terraform_user_dev.arn]
  managed_policy_names = local.environment_account_managed_policies
  inline_policies      = local.environment_account_custom_policies
}
module "terraform_cloud_nrg_ccr_stage_role" {
  source = "../../modules/cross-account-role"
  providers = {
    aws = aws.nrg_ccr_stage
  }

  role_name            = local.tfc_cross_account_stage_role
  role_description     = "Cross-account role for Terraform Cloud"
  policy_type          = local.policy_type
  trusted_arns         = [aws_iam_user.terraform_user_stage.arn]
  managed_policy_names = local.environment_account_managed_policies
  inline_policies      = local.environment_account_custom_policies
}
module "terraform_cloud_nrg_ccr_prod_role" {
  source = "../../modules/cross-account-role"
  providers = {
    aws = aws.nrg_ccr_prod
  }

  role_name            = local.tfc_cross_account_prod_role
  role_description     = "Cross-account role for Terraform Cloud"
  policy_type          = local.policy_type
  trusted_arns         = [aws_iam_user.terraform_user_prod.arn]
  managed_policy_names = local.environment_account_managed_policies
  inline_policies      = local.environment_account_custom_policies
}
####################
# Cross-Account Roles for nrg shared tooling Accounts
####################
module "terraform_cloud_nrg_shared_tooling_dev_role" {
  source = "../../modules/cross-account-role"
  providers = {
    aws = aws.nrg_shared_tooling_dev
  }

  role_name            = local.tfc_cross_account_dev_role
  role_description     = "Cross-account role for Terraform Cloud"
  policy_type          = local.policy_type
  trusted_arns         = [aws_iam_user.terraform_user_dev.arn]
  managed_policy_names = local.environment_account_managed_policies
  inline_policies      = local.environment_account_custom_policies
}

module "terraform_cloud_nrg_shared_tooling_prod_role" {
  source = "../../modules/cross-account-role"
  providers = {
    aws = aws.nrg_shared_tooling_prod
  }

  role_name            = local.tfc_cross_account_prod_role
  role_description     = "Cross-account role for Terraform Cloud"
  policy_type          = local.policy_type
  trusted_arns         = [aws_iam_user.terraform_user_prod.arn]
  managed_policy_names = local.environment_account_managed_policies
  inline_policies      = local.environment_account_custom_policies
}
####################
# Cross-Account Roles for de nadecorp Accounts
####################
module "terraform_cloud_de_nadecorp_prod_role" {
  source = "../../modules/cross-account-role"
  providers = {
    aws = aws.de_nadecorp_prod
  }

  role_name            = local.tfc_cross_account_prod_role
  role_description     = "Cross-account role for Terraform Cloud"
  policy_type          = local.policy_type
  trusted_arns         = [aws_iam_user.terraform_user_prod.arn]
  managed_policy_names = local.environment_account_managed_policies
  inline_policies      = local.environment_account_custom_policies
}
####################
# Cross-Account Roles for gme Accounts
####################
module "terraform_cloud_gme_dev_role" {
  source = "../../modules/cross-account-role"
  providers = {
    aws = aws.gme_dev
  }

  role_name            = local.tfc_cross_account_dev_role
  role_description     = "Cross-account role for Terraform Cloud"
  policy_type          = local.policy_type
  trusted_arns         = [aws_iam_user.terraform_user_dev.arn]
  managed_policy_names = local.environment_account_managed_policies
  inline_policies      = local.environment_account_custom_policies
}
module "terraform_cloud_gme_stage_role" {
  source = "../../modules/cross-account-role"
  providers = {
    aws = aws.gme_stage
  }

  role_name            = local.tfc_cross_account_stage_role
  role_description     = "Cross-account role for Terraform Cloud"
  policy_type          = local.policy_type
  trusted_arns         = [aws_iam_user.terraform_user_stage.arn]
  managed_policy_names = local.environment_account_managed_policies
  inline_policies      = local.environment_account_custom_policies
}
module "terraform_cloud_gme_prelive_role" {
  source = "../../modules/cross-account-role"
  providers = {
    aws = aws.gme_prelive
  }

  role_name            = local.tfc_cross_account_prelive_role
  role_description     = "Cross-account role for Terraform Cloud"
  policy_type          = local.policy_type
  trusted_arns         = [aws_iam_user.terraform_user_prelive.arn]
  managed_policy_names = local.environment_account_managed_policies
  inline_policies      = local.environment_account_custom_policies
}
module "terraform_cloud_gme_prod_role" {
  source = "../../modules/cross-account-role"
  providers = {
    aws = aws.gme_prod
  }

  role_name            = local.tfc_cross_account_prod_role
  role_description     = "Cross-account role for Terraform Cloud"
  policy_type          = local.policy_type
  trusted_arns         = [aws_iam_user.terraform_user_prod.arn]
  managed_policy_names = local.environment_account_managed_policies
  inline_policies      = local.environment_account_custom_policies
}

####################
# Cross-Account Roles for de Accounts
####################
module "terraform_cloud_de_dev_role" {
  source = "../../modules/cross-account-role"
  providers = {
    aws = aws.de_dev
  }

  role_name            = local.tfc_cross_account_dev_role
  role_description     = "Cross-account role for Terraform Cloud"
  policy_type          = local.policy_type
  trusted_arns         = [aws_iam_user.terraform_user_dev.arn]
  managed_policy_names = local.environment_account_managed_policies
  inline_policies      = local.environment_account_custom_policies
}
module "terraform_cloud_de_stage_role" {
  source = "../../modules/cross-account-role"
  providers = {
    aws = aws.de_stage
  }

  role_name            = local.tfc_cross_account_stage_role
  role_description     = "Cross-account role for Terraform Cloud"
  policy_type          = local.policy_type
  trusted_arns         = [aws_iam_user.terraform_user_stage.arn]
  managed_policy_names = local.environment_account_managed_policies
  inline_policies      = local.environment_account_custom_policies
}
module "terraform_cloud_de_prelive_role" {
  source = "../../modules/cross-account-role"
  providers = {
    aws = aws.de_prelive
  }

  role_name            = local.tfc_cross_account_prelive_role
  role_description     = "Cross-account role for Terraform Cloud"
  policy_type          = local.policy_type
  trusted_arns         = [aws_iam_user.terraform_user_prelive.arn]
  managed_policy_names = local.environment_account_managed_policies
  inline_policies      = local.environment_account_custom_policies
}
module "terraform_cloud_de_prod_role" {
  source = "../../modules/cross-account-role"
  providers = {
    aws = aws.de_prod
  }

  role_name            = local.tfc_cross_account_prod_role
  role_description     = "Cross-account role for Terraform Cloud"
  policy_type          = local.policy_type
  trusted_arns         = [aws_iam_user.terraform_user_prod.arn]
  managed_policy_names = local.environment_account_managed_policies
  inline_policies      = local.environment_account_custom_policies
}
####################
# Cross-Account Roles for pci Accounts
####################
module "terraform_cloud_nrg_pci_dev_role" {
  source = "../../modules/cross-account-role"
  providers = {
    aws = aws.nrg_pci_dev
  }

  role_name            = local.tfc_cross_account_dev_role
  role_description     = "Cross-account role for Terraform Cloud"
  policy_type          = local.policy_type
  trusted_arns         = [aws_iam_user.terraform_user_dev.arn]
  managed_policy_names = local.environment_account_managed_policies
  inline_policies      = local.environment_account_custom_policies
}
module "terraform_cloud_nrg_pci_stage_role" {
  source = "../../modules/cross-account-role"
  providers = {
    aws = aws.nrg_pci_stage
  }

  role_name            = local.tfc_cross_account_stage_role
  role_description     = "Cross-account role for Terraform Cloud"
  policy_type          = local.policy_type
  trusted_arns         = [aws_iam_user.terraform_user_stage.arn]
  managed_policy_names = local.environment_account_managed_policies
  inline_policies      = local.environment_account_custom_policies
}
module "terraform_cloud_nrg_pci_prelive_role" {
  source = "../../modules/cross-account-role"
  providers = {
    aws = aws.nrg_pci_prelive
  }

  role_name            = local.tfc_cross_account_prelive_role
  role_description     = "Cross-account role for Terraform Cloud"
  policy_type          = local.policy_type
  trusted_arns         = [aws_iam_user.terraform_user_prelive.arn]
  managed_policy_names = local.environment_account_managed_policies
  inline_policies      = local.environment_account_custom_policies
}

####################
# Cross-Account Roles for datalake tolling Accounts
####################
module "terraform_cloud_nrg_datalake_tools_dev_role" {
  source = "../../modules/cross-account-role"
  providers = {
    aws = aws.nrg_datalake_tools_dev
  }

  role_name            = local.tfc_cross_account_dev_role
  role_description     = "Cross-account role for Terraform Cloud"
  policy_type          = local.policy_type
  trusted_arns         = [aws_iam_user.terraform_user_dev.arn]
  managed_policy_names = local.environment_account_managed_policies
  inline_policies      = local.environment_account_custom_policies
}
module "terraform_cloud_nrg_datalake_tools_prod_role" {
  source = "../../modules/cross-account-role"
  providers = {
    aws = aws.nrg_datalake_tools_prod
  }

  role_name            = local.tfc_cross_account_prod_role
  role_description     = "Cross-account role for Terraform Cloud"
  policy_type          = local.policy_type
  trusted_arns         = [aws_iam_user.terraform_user_prod.arn]
  managed_policy_names = local.environment_account_managed_policies
  inline_policies      = local.environment_account_custom_policies
}


####################
##Cross Account Roles for NRG EAST Accounts
####################
module "terraform_cloud_nrg_east_dev_role" {
  source = "../../modules/cross-account-role"
  providers = {
    aws = aws.nrg_east_dev
  }

  role_name            = local.tfc_cross_account_dev_role
  role_description     = "Cross-account role for Terraform Cloud"
  policy_type          = local.policy_type
  trusted_arns         = [aws_iam_user.terraform_user_dev.arn]
  managed_policy_names = local.environment_account_managed_policies
  inline_policies      = local.environment_account_custom_policies
}
module "terraform_cloud_nrg_east_stage_role" {
  source = "../../modules/cross-account-role"
  providers = {
    aws = aws.nrg_east_stage
  }

  role_name            = local.tfc_cross_account_stage_role
  role_description     = "Cross-account role for Terraform Cloud"
  policy_type          = local.policy_type
  trusted_arns         = [aws_iam_user.terraform_user_stage.arn]
  managed_policy_names = local.environment_account_managed_policies
  inline_policies      = local.environment_account_custom_policies
}
module "terraform_cloud_nrg_east_prelive_role" {
  source = "../../modules/cross-account-role"
  providers = {
    aws = aws.nrg_east_prelive
  }

  role_name            = local.tfc_cross_account_prelive_role
  role_description     = "Cross-account role for Terraform Cloud"
  policy_type          = local.policy_type
  trusted_arns         = [aws_iam_user.terraform_user_prelive.arn]
  managed_policy_names = local.environment_account_managed_policies
  inline_policies      = local.environment_account_custom_policies
}

module "terraform_cloud_nrg_east_prod_role" {
  source = "../../modules/cross-account-role"
  providers = {
    aws = aws.nrg_east_prod
  }

  role_name            = local.tfc_cross_account_prod_role
  role_description     = "Cross-account role for Terraform Cloud"
  policy_type          = local.policy_type
  trusted_arns         = [aws_iam_user.terraform_user_prod.arn]
  managed_policy_names = local.environment_account_managed_policies
  inline_policies      = local.environment_account_custom_policies
}

module "terraform_cloud_goal_zero_dev_role" {
  source = "../../modules/cross-account-role"
  providers = {
    aws = aws.goal_zero_dev
  }

  role_name            = local.tfc_cross_account_dev_role
  role_description     = "Cross-account role for Terraform Cloud"
  policy_type          = local.policy_type
  trusted_arns         = [aws_iam_user.terraform_user_dev.arn]
  managed_policy_names = local.environment_account_managed_policies
  inline_policies      = local.environment_account_custom_policies
}


module "terraform_cloud_goal_zero_stage_role" {
  source = "../../modules/cross-account-role"
  providers = {
    aws = aws.goal_zero_stage
  }

  role_name            = local.tfc_cross_account_stage_role
  role_description     = "Cross-account role for Terraform Cloud"
  policy_type          = local.policy_type
  trusted_arns         = [aws_iam_user.terraform_user_stage.arn]
  managed_policy_names = local.environment_account_managed_policies
  inline_policies      = local.environment_account_custom_policies
}

module "terraform_cloud_goal_zero_alpha_role" {
  source = "../../modules/cross-account-role"
  providers = {
    aws = aws.goal_zero_alpha
  }

  role_name            = local.tfc_cross_account_dev_role
  role_description     = "Cross-account role for Terraform Cloud"
  policy_type          = local.policy_type
  trusted_arns         = [aws_iam_user.terraform_user_dev.arn]
  managed_policy_names = local.environment_account_managed_policies
  inline_policies      = local.environment_account_custom_policies
}

module "terraform_cloud_goal_zero_beta_role" {
  source = "../../modules/cross-account-role"
  providers = {
    aws = aws.goal_zero_beta
  }

  role_name            = local.tfc_cross_account_dev_role
  role_description     = "Cross-account role for Terraform Cloud"
  policy_type          = local.policy_type
  trusted_arns         = [aws_iam_user.terraform_user_dev.arn]
  managed_policy_names = local.environment_account_managed_policies
  inline_policies      = local.environment_account_custom_policies
}

module "terraform_cloud_goal_zero_test_role" {
  source = "../../modules/cross-account-role"
  providers = {
    aws = aws.goal_zero_test
  }

  role_name            = local.tfc_cross_account_dev_role
  role_description     = "Cross-account role for Terraform Cloud"
  policy_type          = local.policy_type
  trusted_arns         = [aws_iam_user.terraform_user_dev.arn]
  managed_policy_names = local.environment_account_managed_policies
  inline_policies      = local.environment_account_custom_policies
}

module "terraform_cloud_aft_management_role" {
  source = "../../modules/cross-account-role"
  providers = {
    aws = aws.aft_management
  }

  role_name            = local.tfc_cross_account_prod_role
  role_description     = "Cross-account role for Terraform Cloud"
  policy_type          = local.policy_type
  trusted_arns         = [aws_iam_user.terraform_user_prod.arn]
  managed_policy_names = local.environment_account_managed_policies
  inline_policies      = local.environment_account_custom_policies
}

module "terraform_cloud_codepipeline_dehq_brokerapi_role" {
  source = "../../modules/cross-account-role"
  providers = {
    aws = aws.codepipeline_dehq_brokerapi
  }

  role_name            = local.tfc_cross_account_prod_role
  role_description     = "Cross-account role for Terraform Cloud"
  policy_type          = local.policy_type
  trusted_arns         = [aws_iam_user.terraform_user_prod.arn]
  managed_policy_names = local.environment_account_managed_policies
  inline_policies      = local.environment_account_custom_policies
}

module "terraform_cloud_de_datalake_prod_role" {
  source = "../../modules/cross-account-role"
  providers = {
    aws = aws.de_datalake_prod
  }

  role_name            = local.tfc_cross_account_prod_role
  role_description     = "Cross-account role for Terraform Cloud"
  policy_type          = local.policy_type
  trusted_arns         = [aws_iam_user.terraform_user_prod.arn]
  managed_policy_names = local.environment_account_managed_policies
  inline_policies      = local.environment_account_custom_policies
}

module "terraform_cloud_de_hess_prod_role" {
  source = "../../modules/cross-account-role"
  providers = {
    aws = aws.de_hess_prod
  }

  role_name            = local.tfc_cross_account_prod_role
  role_description     = "Cross-account role for Terraform Cloud"
  policy_type          = local.policy_type
  trusted_arns         = [aws_iam_user.terraform_user_prod.arn]
  managed_policy_names = local.environment_account_managed_policies
  inline_policies      = local.environment_account_custom_policies
}

module "terraform_cloud_dev_alberta_oam_role" {
  source = "../../modules/cross-account-role"
  providers = {
    aws = aws.dev_alberta_oam
  }

  role_name            = local.tfc_cross_account_dev_role
  role_description     = "Cross-account role for Terraform Cloud"
  policy_type          = local.policy_type
  trusted_arns         = [aws_iam_user.terraform_user_dev.arn]
  managed_policy_names = local.environment_account_managed_policies
  inline_policies      = local.environment_account_custom_policies
}

module "terraform_cloud_devtest_de_digital_role" {
  source = "../../modules/cross-account-role"
  providers = {
    aws = aws.devtest_de_digital
  }

  role_name            = local.tfc_cross_account_dev_role
  role_description     = "Cross-account role for Terraform Cloud"
  policy_type          = local.policy_type
  trusted_arns         = [aws_iam_user.terraform_user_dev.arn]
  managed_policy_names = local.environment_account_managed_policies
  inline_policies      = local.environment_account_custom_policies
}

module "terraform_cloud_devtest_de_digital_legacy_role" {
  source = "../../modules/cross-account-role"
  providers = {
    aws = aws.devtest_de_digital_legacy
  }

  role_name            = local.tfc_cross_account_dev_role
  role_description     = "Cross-account role for Terraform Cloud"
  policy_type          = local.policy_type
  trusted_arns         = [aws_iam_user.terraform_user_dev.arn]
  managed_policy_names = local.environment_account_managed_policies
  inline_policies      = local.environment_account_custom_policies
}

module "terraform_cloud_dev_test_dehq_brokerapi_role" {
  source = "../../modules/cross-account-role"
  providers = {
    aws = aws.dev_test_dehq_brokerapi
  }

  role_name            = local.tfc_cross_account_dev_role
  role_description     = "Cross-account role for Terraform Cloud"
  policy_type          = local.policy_type
  trusted_arns         = [aws_iam_user.terraform_user_dev.arn]
  managed_policy_names = local.environment_account_managed_policies
  inline_policies      = local.environment_account_custom_policies
}

module "terraform_cloud_na_coreservices_role" {
  source = "../../modules/cross-account-role"
  providers = {
    aws = aws.na_coreservices
  }

  role_name            = local.tfc_cross_account_prod_role
  role_description     = "Cross-account role for Terraform Cloud"
  policy_type          = local.policy_type
  trusted_arns         = [aws_iam_user.terraform_user_prod.arn]
  managed_policy_names = local.environment_account_managed_policies
  inline_policies      = local.environment_account_custom_policies
}

module "terraform_cloud_na_networkservices_prod_role" {
  source = "../../modules/cross-account-role"
  providers = {
    aws = aws.na_networkservices_prod
  }

  role_name            = local.tfc_cross_account_prod_role
  role_description     = "Cross-account role for Terraform Cloud"
  policy_type          = local.policy_type
  trusted_arns         = [aws_iam_user.terraform_user_prod.arn]
  managed_policy_names = local.environment_account_managed_policies
  inline_policies      = local.environment_account_custom_policies
}

module "terraform_cloud_nrg_business_appdev_role" {
  source = "../../modules/cross-account-role"
  providers = {
    aws = aws.nrg_business_appdev
  }

  role_name            = local.tfc_cross_account_dev_role
  role_description     = "Cross-account role for Terraform Cloud"
  policy_type          = local.policy_type
  trusted_arns         = [aws_iam_user.terraform_user_dev.arn]
  managed_policy_names = local.environment_account_managed_policies
  inline_policies      = local.environment_account_custom_policies
}


module "terraform_cloud_nrg_ccoe_sandbox1_role" {
  source = "../../modules/cross-account-role"
  providers = {
    aws = aws.nrg_ccoe_sandbox1
  }

  role_name            = local.tfc_cross_account_dev_role
  role_description     = "Cross-account role for Terraform Cloud"
  policy_type          = local.policy_type
  trusted_arns         = [aws_iam_user.terraform_user_dev.arn]
  managed_policy_names = local.environment_account_managed_policies
  inline_policies      = local.environment_account_custom_policies
}

module "terraform_cloud_nrg_management_role" {
  source = "../../modules/cross-account-role"
  providers = {
    aws = aws.nrg_management
  }

  role_name            = local.tfc_cross_account_prod_role
  role_description     = "Cross-account role for Terraform Cloud"
  policy_type          = local.policy_type
  trusted_arns         = [aws_iam_user.terraform_user_prod.arn]
  managed_policy_names = local.environment_account_managed_policies
  inline_policies      = local.environment_account_custom_policies
}

module "terraform_cloud_nrg_reliant_digital_role" {
  source = "../../modules/cross-account-role"
  providers = {
    aws = aws.nrg_reliant_digital
  }

  role_name            = local.tfc_cross_account_prod_role
  role_description     = "Cross-account role for Terraform Cloud"
  policy_type          = local.policy_type
  trusted_arns         = [aws_iam_user.terraform_user_prod.arn]
  managed_policy_names = local.environment_account_managed_policies
  inline_policies      = local.environment_account_custom_policies
}

module "terraform_cloud_nrg_retail_analytics_role" {
  source = "../../modules/cross-account-role"
  providers = {
    aws = aws.nrg_retail_analytics
  }

  role_name            = local.tfc_cross_account_prod_role
  role_description     = "Cross-account role for Terraform Cloud"
  policy_type          = local.policy_type
  trusted_arns         = [aws_iam_user.terraform_user_prod.arn]
  managed_policy_names = local.environment_account_managed_policies
  inline_policies      = local.environment_account_custom_policies
}

module "terraform_cloud_nrg_retail_solar_dev_role" {
  source = "../../modules/cross-account-role"
  providers = {
    aws = aws.nrg_retail_solar_dev
  }

  role_name            = local.tfc_cross_account_dev_role
  role_description     = "Cross-account role for Terraform Cloud"
  policy_type          = local.policy_type
  trusted_arns         = [aws_iam_user.terraform_user_dev.arn]
  managed_policy_names = local.environment_account_managed_policies
  inline_policies      = local.environment_account_custom_policies
}

module "terraform_cloud_nrg_security_role" {
  source = "../../modules/cross-account-role"
  providers = {
    aws = aws.nrg_security
  }

  role_name            = local.tfc_cross_account_prod_role
  role_description     = "Cross-account role for Terraform Cloud"
  policy_type          = local.policy_type
  trusted_arns         = [aws_iam_user.terraform_user_prod.arn]
  managed_policy_names = local.environment_account_managed_policies
  inline_policies      = local.environment_account_custom_policies
}

module "terraform_cloud_preprod_de_digital_role" {
  source = "../../modules/cross-account-role"
  providers = {
    aws = aws.preprod_de_digital
  }

  role_name            = local.tfc_cross_account_prelive_role
  role_description     = "Cross-account role for Terraform Cloud"
  policy_type          = local.policy_type
  trusted_arns         = [aws_iam_user.terraform_user_prelive.arn]
  managed_policy_names = local.environment_account_managed_policies
  inline_policies      = local.environment_account_custom_policies
}

module "terraform_cloud_preprod_dehq_brokerapi_role" {
  source = "../../modules/cross-account-role"
  providers = {
    aws = aws.preprod_dehq_brokerapi
  }

  role_name            = local.tfc_cross_account_prelive_role
  role_description     = "Cross-account role for Terraform Cloud"
  policy_type          = local.policy_type
  trusted_arns         = [aws_iam_user.terraform_user_prelive.arn]
  managed_policy_names = local.environment_account_managed_policies
  inline_policies      = local.environment_account_custom_policies
}

module "terraform_cloud_prod_alberta_oam_role" {
  source = "../../modules/cross-account-role"
  providers = {
    aws = aws.prod_alberta_oam
  }

  role_name            = local.tfc_cross_account_prod_role
  role_description     = "Cross-account role for Terraform Cloud"
  policy_type          = local.policy_type
  trusted_arns         = [aws_iam_user.terraform_user_prod.arn]
  managed_policy_names = local.environment_account_managed_policies
  inline_policies      = local.environment_account_custom_policies
}

module "terraform_cloud_prod_de_digital_role" {
  source = "../../modules/cross-account-role"
  providers = {
    aws = aws.prod_de_digital
  }

  role_name            = local.tfc_cross_account_prod_role
  role_description     = "Cross-account role for Terraform Cloud"
  policy_type          = local.policy_type
  trusted_arns         = [aws_iam_user.terraform_user_prod.arn]
  managed_policy_names = local.environment_account_managed_policies
  inline_policies      = local.environment_account_custom_policies
}

module "terraform_cloud_prod_de_digital_legacy_role" {
  source = "../../modules/cross-account-role"
  providers = {
    aws = aws.prod_de_digital_legacy
  }

  role_name            = local.tfc_cross_account_prod_role
  role_description     = "Cross-account role for Terraform Cloud"
  policy_type          = local.policy_type
  trusted_arns         = [aws_iam_user.terraform_user_prod.arn]
  managed_policy_names = local.environment_account_managed_policies
  inline_policies      = local.environment_account_custom_policies
}

module "terraform_cloud_prod_dehq_brokerapi_role" {
  source = "../../modules/cross-account-role"
  providers = {
    aws = aws.prod_dehq_brokerapi
  }

  role_name            = local.tfc_cross_account_prod_role
  role_description     = "Cross-account role for Terraform Cloud"
  policy_type          = local.policy_type
  trusted_arns         = [aws_iam_user.terraform_user_prod.arn]
  managed_policy_names = local.environment_account_managed_policies
  inline_policies      = local.environment_account_custom_policies
}

module "terraform_cloud_test_alberta_oam_role" {
  source = "../../modules/cross-account-role"
  providers = {
    aws = aws.test_alberta_oam
  }

  role_name            = local.tfc_cross_account_dev_role
  role_description     = "Cross-account role for Terraform Cloud"
  policy_type          = local.policy_type
  trusted_arns         = [aws_iam_user.terraform_user_dev.arn]
  managed_policy_names = local.environment_account_managed_policies
  inline_policies      = local.environment_account_custom_policies
}

# Attach Cross-Account Roles for all Accounts
####################
resource "aws_iam_user_policy" "terraform_user_assume_role_policy" {
  user = aws_iam_user.terraform_user.id
  name = "CrossAccountRoles"

  policy = <<-POLICY
    {
      "Version": "2012-10-17",
      "Statement": {
        "Effect": "Allow",
        "Action": "sts:AssumeRole",
        "Resource": [
          "${module.terraform_cloud_identity_role.role_arn}",
          "${module.terraform_cloud_master_role.role_arn}",
          "${module.terraform_cloud_audit_role.role_arn}",
          "${module.terraform_cloud_log_archive_role.role_arn}",
          "${module.terraform_cloud_shared_network_role.role_arn}",
          "${module.terraform_cloud_cni_dev_role.role_arn}",
          "${module.terraform_cloud_cni_prod_role.role_arn}",
          "${module.terraform_cloud_cni_stage_role.role_arn}",
          "${module.terraform_cloud_ee_dev_role.role_arn}",
          "${module.terraform_cloud_ee_prod_role.role_arn}",
          "${module.terraform_cloud_ee_stage_role.role_arn}",
          "${module.terraform_cloud_reliant_dev_role.role_arn}",
          "${module.terraform_cloud_reliant_prelive_role.role_arn}",
          "${module.terraform_cloud_reliant_prod_role.role_arn}",
          "${module.terraform_cloud_reliant_sandbox_role.role_arn}",
          "${module.terraform_cloud_reliant_stage_role.role_arn}",
          "${module.terraform_cloud_nei_dev_role.role_arn}",
          "${module.terraform_cloud_nei_prod_role.role_arn}",
          "${module.terraform_cloud_nei_stage_role.role_arn}",
          "${module.terraform_cloud_nrg_dev_role.role_arn}",
          "${module.terraform_cloud_nrg_prod_role.role_arn}",
          "${module.terraform_cloud_nrg_sandbox_role.role_arn}",
          "${module.terraform_cloud_nrg_stage_role.role_arn}",
          "${module.terraform_cloud_nrg_prelive_role.role_arn}",         
          "${module.terraform_cloud_nrg_datalake_dev_role.role_arn}",
          "${module.terraform_cloud_nrg_datalake_prod_role.role_arn}",
          "${module.terraform_cloud_nrg_datalake_sandbox_role.role_arn}",
          "${module.terraform_cloud_nrg_datalake_stage_role.role_arn}",
          "${module.terraform_cloud_nrg_pci_prod_role.role_arn}",
          "${module.terraform_cloud_nrg_ccoe_governance_role.role_arn}",                   
          "${module.terraform_cloud_nrg_virtualdesktop_dr_role.role_arn}",
          "${module.terraform_cloud_nrg_sap_finance_role.role_arn}"
        ]
      }
    }
  POLICY
}

resource "aws_iam_user_policy" "terraform_user_assume_role_policy_dev" {
  user = aws_iam_user.terraform_user_dev.id
  name = "CrossAccountRoles"

  policy = <<-POLICY
    {
      "Version": "2012-10-17",
      "Statement": {
        "Effect": "Allow",
        "Action": "sts:AssumeRole",
        "Resource": [
          "${module.terraform_cloud_dehq_dev_role.role_arn}",
          "${module.terraform_cloud_cni_dev_role.role_arn}",
          "${module.terraform_cloud_ee_dev_role.role_arn}",
          "${module.terraform_cloud_reliant_dev_role.role_arn}",
          "${module.terraform_cloud_reliant_sandbox_role.role_arn}",
          "${module.terraform_cloud_nei_dev_role.role_arn}",
          "${module.terraform_cloud_nei_sandbox_role.role_arn}",
          "${module.terraform_cloud_nrg_dev_role.role_arn}",
          "${module.terraform_cloud_nrg_sandbox_role.role_arn}",
          "${module.terraform_cloud_nrg_datalake_dev_role.role_arn}",
          "${module.terraform_cloud_nrg_datalake_sandbox_role.role_arn}",
          "${module.terraform_cloud_ne_retail_dev_role.role_arn}",
          "${module.terraform_cloud_nrg_de_dc_dev_role.role_arn}",
          "${module.terraform_cloud_homeprotection_dev_role.role_arn}",
          "${module.terraform_cloud_de_canada_dev_role.role_arn}",
          "${module.terraform_cloud_gme_dev_role.role_arn}",
          "${module.terraform_cloud_de_dev_role.role_arn}", 
          "${module.terraform_cloud_nrg_east_dev_role.role_arn}", 
          "${module.terraform_cloud_nrg_pci_dev_role.role_arn}", 
          "${module.terraform_cloud_nrg_datalake_tools_dev_role.role_arn}",                            
          "${module.terraform_cloud_nrg_ccr_dev_role.role_arn}",          
          "${module.terraform_cloud_nrg_shared_tooling_dev_role.role_arn}",           
          "${module.terraform_cloud_terraform_dev_role.role_arn}",
          "${module.terraform_cloud_nrg_ccoe_sandbox_role.role_arn}",
          "${module.terraform_cloud_nrg_aem_sandbox_role.role_arn}",
          "${module.terraform_cloud_goal_zero_dev_role.role_arn}",
          "${module.terraform_cloud_goal_zero_alpha_role.role_arn}",
          "${module.terraform_cloud_goal_zero_beta_role.role_arn}",
          "${module.terraform_cloud_goal_zero_test_role.role_arn}",
          "${module.terraform_cloud_dev_alberta_oam_role.role_arn}",
          "${module.terraform_cloud_devtest_de_digital_role.role_arn}",
          "${module.terraform_cloud_devtest_de_digital_legacy_role.role_arn}",
          "${module.terraform_cloud_dev_test_dehq_brokerapi_role.role_arn}",
          "${module.terraform_cloud_nrg_aem_sandbox_role.role_arn}",
          "${module.terraform_cloud_nrg_business_appdev_role.role_arn}",
          "${module.terraform_cloud_nrg_ccoe_sandbox_role.role_arn}",
          "${module.terraform_cloud_nrg_ccoe_sandbox1_role.role_arn}",
          "${module.terraform_cloud_nrg_retail_solar_dev_role.role_arn}",
          "${module.terraform_cloud_test_alberta_oam_role.role_arn}"
        ]
      }
    }
  POLICY
}

resource "aws_iam_user_policy" "terraform_user_assume_role_policy_stage" {
  user = aws_iam_user.terraform_user_stage.id
  name = "CrossAccountRoles"

  policy = <<-POLICY
    {
      "Version": "2012-10-17",
      "Statement": {
        "Effect": "Allow",
        "Action": "sts:AssumeRole",
        "Resource": [
          "${module.terraform_cloud_dehq_stage_role.role_arn}",
          "${module.terraform_cloud_cni_stage_role.role_arn}",
          "${module.terraform_cloud_ee_stage_role.role_arn}",
          "${module.terraform_cloud_reliant_stage_role.role_arn}",
          "${module.terraform_cloud_nei_stage_role.role_arn}",
          "${module.terraform_cloud_nrg_stage_role.role_arn}",
          "${module.terraform_cloud_nrg_datalake_stage_role.role_arn}",
          "${module.terraform_cloud_ne_retail_stage_role.role_arn}",
          "${module.terraform_cloud_homeprotection_stage_role.role_arn}",
          "${module.terraform_cloud_de_canada_stage_role.role_arn}",
          "${module.terraform_cloud_gme_stage_role.role_arn}",  
          "${module.terraform_cloud_de_stage_role.role_arn}",  
          "${module.terraform_cloud_nrg_east_stage_role.role_arn}",
          "${module.terraform_cloud_nrg_pci_stage_role.role_arn}",                  
          "${module.terraform_cloud_nrg_ccr_stage_role.role_arn}",          
          "${module.terraform_cloud_cloudops_testing_spoke_role.role_arn}",  
          "${module.terraform_cloud_cloudops_testing_role.role_arn}",
          "${module.terraform_cloud_goal_zero_stage_role.role_arn}"                    
        ]
      }
    }
  POLICY
}
resource "aws_iam_user_policy" "terraform_user_assume_role_policy_prelive" {
  user = aws_iam_user.terraform_user_prelive.id
  name = "CrossAccountRoles"

  policy = <<-POLICY
    {
      "Version": "2012-10-17",
      "Statement": {
        "Effect": "Allow",
        "Action": "sts:AssumeRole",
        "Resource": [
          "${module.terraform_cloud_master_role.role_arn}",
          "${module.terraform_cloud_audit_role.role_arn}",
          "${module.terraform_cloud_log_archive_role.role_arn}",
          "${module.terraform_cloud_shared_network_role.role_arn}",
          "${module.terraform_cloud_identity_role.role_arn}",
          "${module.terraform_cloud_nrg_virtualdesktop_dr_role.role_arn}",
          "${module.terraform_cloud_nrg_sap_finance_role.role_arn}",
          "${module.terraform_cloud_nrg_ccoe_governance_role.role_arn}",

          "${module.terraform_cloud_de_canada_prelive_role.role_arn}",
          "${module.terraform_cloud_reliant_prelive_role.role_arn}",
          "${module.terraform_cloud_nrg_prelive_role.role_arn}",
          "${module.terraform_cloud_gme_prelive_role.role_arn}",
          "${module.terraform_cloud_de_prelive_role.role_arn}",
          "${module.terraform_cloud_nrg_east_prelive_role.role_arn}",
          "${module.terraform_cloud_nrg_pci_prelive_role.role_arn}",
          "${module.terraform_cloud_preprod_de_digital_role.role_arn}",
          "${module.terraform_cloud_preprod_dehq_brokerapi_role.role_arn}",
          "${module.terraform_cloud_preprod_dehq_brokerapi_role.role_arn}"          
        ]
      }
    }
  POLICY
}
resource "aws_iam_user_policy" "terraform_user_assume_role_policy_prod" {
  user = aws_iam_user.terraform_user_prod.id
  name = "CrossAccountRoles"

  policy = <<-POLICY
    {
      "Version": "2012-10-17",
      "Statement": {
        "Effect": "Allow",
        "Action": "sts:AssumeRole",
        "Resource": [
 
          "${module.terraform_cloud_nrg_pci_prod_role.role_arn}",
          "${module.terraform_cloud_nei_prod_role.role_arn}",
          "${module.terraform_cloud_nrg_datalake_prod_role.role_arn}",
          "${module.terraform_cloud_reliant_prod_role.role_arn}",
          "${module.terraform_cloud_nrg_prod_role.role_arn}",
          "${module.terraform_cloud_ee_prod_role.role_arn}",
          "${module.terraform_cloud_cni_prod_role.role_arn}",
          "${module.terraform_cloud_dehq_prod_role.role_arn}",
          "${module.terraform_cloud_ne_retail_prod_role.role_arn}",
          "${module.terraform_cloud_nrg_archive_role.role_arn}",
          "${module.terraform_cloud_nrg_de_dc_prod_role.role_arn}",
          "${module.terraform_cloud_nrg_core_identity_role.role_arn}",
          "${module.terraform_cloud_homeprotection_prod_role.role_arn}",
          "${module.terraform_cloud_de_canada_prod_role.role_arn}",
          "${module.terraform_cloud_gme_prod_role.role_arn}",
          "${module.terraform_cloud_de_prod_role.role_arn}", 
          "${module.terraform_cloud_nrg_east_prod_role.role_arn}", 
          "${module.terraform_cloud_nrg_datalake_tools_prod_role.role_arn}",                             
          "${module.terraform_cloud_nrg_ccr_prod_role.role_arn}",
          "${module.terraform_cloud_nrg_shared_tooling_prod_role.role_arn}",
          "${module.terraform_cloud_de_nadecorp_prod_role.role_arn}",
          "${module.terraform_cloud_aft_management_role.role_arn}",
          "${module.terraform_cloud_codepipeline_dehq_brokerapi_role.role_arn}",
          "${module.terraform_cloud_de_datalake_prod_role.role_arn}",
          "${module.terraform_cloud_de_hess_prod_role.role_arn}",
          "${module.terraform_cloud_na_coreservices_role.role_arn}",
          "${module.terraform_cloud_na_networkservices_prod_role.role_arn}",
          "${module.terraform_cloud_nrg_management_role.role_arn}",
          "${module.terraform_cloud_nrg_reliant_digital_role.role_arn}",
          "${module.terraform_cloud_nrg_retail_analytics_role.role_arn}",
          "${module.terraform_cloud_nrg_retail_analytics_role.role_arn}",
          "${module.terraform_cloud_nrg_security_role.role_arn}",
          "${module.terraform_cloud_prod_alberta_oam_role.role_arn}",
          "${module.terraform_cloud_prod_de_digital_role.role_arn}",
          "${module.terraform_cloud_prod_de_digital_legacy_role.role_arn}",
          "${module.terraform_cloud_prod_dehq_brokerapi_role.role_arn}"                          
        ]
      }
    }
  POLICY
}

