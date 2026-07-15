##
# This is the default provider to the NRG Shared Network account.
# Use profile aliases for each account to connect into and manage resources in that account
##
provider "aws" {
  region              = local.aws_region
  allowed_account_ids = [local.aws_account_id.shared_network]
  assume_role {
    role_arn     = "arn:aws:iam::${local.aws_account_id.shared_network}:role/TerraformCloudExecutionRole"
    session_name = "svc-terraform-cloud"
  }
}

####################
# CNI Accounts
####################
provider "aws" {
  region              = local.aws_region
  allowed_account_ids = [local.aws_account_id.cni_dev]
  assume_role {
    role_arn     = "arn:aws:iam::${local.aws_account_id.cni_dev}:role/TFC"
    session_name = "svc-terraform-cloud"
  }
  alias = "cni_dev"
}

provider "aws" {
  region              = local.aws_region
  allowed_account_ids = [local.aws_account_id.cni_stage]
  assume_role {
    role_arn     = "arn:aws:iam::${local.aws_account_id.cni_stage}:role/TFC"
    session_name = "svc-terraform-cloud"
  }
  alias = "cni_stage"
}

provider "aws" {
  region              = local.aws_region
  allowed_account_ids = [local.aws_account_id.cni_prod]
  assume_role {
    role_arn     = "arn:aws:iam::${local.aws_account_id.cni_prod}:role/TerraformCloudExecutionRole"
    session_name = "svc-terraform-cloud"
  }
  alias = "cni_prod"
}

####################
# EE Accounts
####################
provider "aws" {
  region              = local.aws_region
  allowed_account_ids = [local.aws_account_id.ee_dev]
  assume_role {
    role_arn     = "arn:aws:iam::${local.aws_account_id.ee_dev}:role/TFC"
    session_name = "svc-terraform-cloud"
  }
  alias = "ee_dev"
}

provider "aws" {
  region              = local.aws_region
  allowed_account_ids = [local.aws_account_id.ee_stage]
  assume_role {
    role_arn     = "arn:aws:iam::${local.aws_account_id.ee_stage}:role/TerraformCloudExecutionRole"
    session_name = "svc-terraform-cloud"
  }
  alias = "ee_stage"
}

provider "aws" {
  region              = local.aws_region
  allowed_account_ids = [local.aws_account_id.ee_prod]
  assume_role {
    role_arn     = "arn:aws:iam::${local.aws_account_id.ee_prod}:role/TerraformCloudExecutionRole"
    session_name = "svc-terraform-cloud"
  }
  alias = "ee_prod"
}
####################
# GMD Accounts
####################
provider "aws" {
  region              = local.aws_region
  allowed_account_ids = [local.aws_account_id.gmd_dev]
  assume_role {
    role_arn     = "arn:aws:iam::${local.aws_account_id.gmd_dev}:role/TerraformCloudExecutionRole"
    session_name = "svc-terraform-cloud"
  }
  alias = "gmd_dev"
}

####################
# NEI Accounts
####################
provider "aws" {
  region              = local.aws_region
  allowed_account_ids = [local.aws_account_id.nei_dev]
  assume_role {
    role_arn     = "arn:aws:iam::${local.aws_account_id.nei_dev}:role/TerraformCloudExecutionRole"
    session_name = "svc-terraform-cloud"
  }
  alias = "nei_dev"
}

provider "aws" {
  region              = local.aws_region
  allowed_account_ids = [local.aws_account_id.nei_prod]
  assume_role {
    role_arn     = "arn:aws:iam::${local.aws_account_id.nei_prod}:role/TerraformCloudExecutionRole"
    session_name = "svc-terraform-cloud"
  }
  alias = "nei_prod"
}

provider "aws" {
  region              = local.aws_region
  allowed_account_ids = [local.aws_account_id.nei_stage]
  assume_role {
    role_arn     = "arn:aws:iam::${local.aws_account_id.nei_stage}:role/TerraformCloudExecutionRole"
    session_name = "svc-terraform-cloud"
  }
  alias = "nei_stage"
}

####################
# NRG Accounts
####################
provider "aws" {
  region              = local.aws_region
  allowed_account_ids = [local.aws_account_id.nrg_dev]
  assume_role {
    role_arn     = "arn:aws:iam::${local.aws_account_id.nrg_dev}:role/TerraformCloudExecutionRole"
    session_name = "svc-terraform-cloud"
  }
  alias = "nrg_dev"
}

provider "aws" {
  region              = local.aws_region
  allowed_account_ids = [local.aws_account_id.nrg_prod]
  assume_role {
    role_arn     = "arn:aws:iam::${local.aws_account_id.nrg_prod}:role/TerraformCloudExecutionRole"
    session_name = "svc-terraform-cloud"
  }
  alias = "nrg_prod"
}

provider "aws" {
  region              = local.aws_region
  allowed_account_ids = [local.aws_account_id.nrg_sandbox]
  assume_role {
    role_arn     = "arn:aws:iam::${local.aws_account_id.nrg_sandbox}:role/TerraformCloudExecutionRole"
    session_name = "svc-terraform-cloud"
  }
  alias = "nrg_sandbox"
}

provider "aws" {
  region              = local.aws_region
  allowed_account_ids = [local.aws_account_id.nrg_stage]
  assume_role {
    role_arn     = "arn:aws:iam::${local.aws_account_id.nrg_stage}:role/TerraformCloudExecutionRole"
    session_name = "svc-terraform-cloud"
  }
  alias = "nrg_stage"
}

####################
# NRG Datalake Accounts
####################
provider "aws" {
  region              = local.aws_region
  allowed_account_ids = [local.aws_account_id.nrg_datalake_dev]
  assume_role {
    role_arn     = "arn:aws:iam::${local.aws_account_id.nrg_datalake_dev}:role/TFC"
    session_name = "svc-terraform-cloud"
  }
  alias = "nrg_datalake_dev"
}

provider "aws" {
  region              = local.aws_region
  allowed_account_ids = [local.aws_account_id.nrg_datalake_sandbox]
  assume_role {
    role_arn     = "arn:aws:iam::${local.aws_account_id.nrg_datalake_sandbox}:role/TFC"
    session_name = "svc-terraform-cloud"
  }
  alias = "nrg_datalake_sandbox"
}

provider "aws" {
  region              = local.aws_region
  allowed_account_ids = [local.aws_account_id.nrg_datalake_stage]
  assume_role {
    role_arn     = "arn:aws:iam::${local.aws_account_id.nrg_datalake_stage}:role/TFC"
    session_name = "svc-terraform-cloud"
  }
  alias = "nrg_datalake_stage"
}

provider "aws" {
  region              = local.aws_region
  allowed_account_ids = [local.aws_account_id.nrg_datalake_prod]
  assume_role {
    role_arn     = "arn:aws:iam::${local.aws_account_id.nrg_datalake_prod}:role/TFC"
    session_name = "svc-terraform-cloud"
  }
  alias = "nrg_datalake_prod"
}

####################
# NRG PCI Prod Account
####################
provider "aws" {
  region              = local.aws_region
  allowed_account_ids = [local.aws_account_id.nrg_pci_prod]
  assume_role {
    role_arn     = "arn:aws:iam::${local.aws_account_id.nrg_pci_prod}:role/TFC"
    session_name = "svc-terraform-cloud"
  }
  alias = "nrg_pci_prod"
}

####################
# NRG SAP Finance Account
####################
provider "aws" {
  region              = local.aws_region
  allowed_account_ids = [local.aws_account_id.nrg_sap_finance]
  assume_role {
    role_arn     = "arn:aws:iam::${local.aws_account_id.nrg_sap_finance}:role/TFC"
    session_name = "svc-terraform-cloud"
  }
  alias = "nrg_sap_finance"
}

####################
# NRG Virtal Desktop DR Account
####################
provider "aws" {
  region              = local.aws_region
  allowed_account_ids = [local.aws_account_id.nrg_virtualdesktop_dr]
  assume_role {
    role_arn     = "arn:aws:iam::${local.aws_account_id.nrg_virtualdesktop_dr}:role/TFC"
    session_name = "svc-terraform-cloud"
  }
  alias = "nrg_virtualdesktop_dr"
}

####################
# Reliant Accounts
####################
provider "aws" {
  region              = local.aws_region
  allowed_account_ids = [local.aws_account_id.reliant_dev]
  assume_role {
    role_arn     = "arn:aws:iam::${local.aws_account_id.reliant_dev}:role/TerraformCloudExecutionRole"
    session_name = "svc-terraform-cloud"
  }
  alias = "reliant_dev"
}

provider "aws" {
  region              = local.aws_region
  allowed_account_ids = [local.aws_account_id.reliant_prelive]
  assume_role {
    role_arn     = "arn:aws:iam::${local.aws_account_id.reliant_prelive}:role/TerraformCloudExecutionRole"
    session_name = "svc-terraform-cloud"
  }
  alias = "reliant_prelive"
}

provider "aws" {
  region              = local.aws_region
  allowed_account_ids = [local.aws_account_id.reliant_prod]
  assume_role {
    role_arn     = "arn:aws:iam::${local.aws_account_id.reliant_prod}:role/TerraformCloudExecutionRole"
    session_name = "svc-terraform-cloud"
  }
  alias = "reliant_prod"
}

provider "aws" {
  region              = local.aws_region
  allowed_account_ids = [local.aws_account_id.reliant_sandbox]
  assume_role {
    role_arn     = "arn:aws:iam::${local.aws_account_id.reliant_sandbox}:role/TFC"
    session_name = "svc-terraform-cloud"
  }
  alias = "reliant_sandbox"
}

provider "aws" {
  region              = local.aws_region
  allowed_account_ids = [local.aws_account_id.reliant_stage]
  assume_role {
    role_arn     = "arn:aws:iam::${local.aws_account_id.reliant_stage}:role/TFC"
    session_name = "svc-terraform-cloud"
  }
  alias = "reliant_stage"
}

####################
# NE Retail Accounts
####################
provider "aws" {
  region              = local.aws_region
  access_key          = var.aws_access_key_id_dev
  secret_key          = var.aws_secret_access_key_dev
  allowed_account_ids = [local.aws_account_id.ne_retail_dev]

  assume_role {
    role_arn     = "arn:aws:iam::${local.aws_account_id.ne_retail_dev}:role/TFC-Dev"
    session_name = "svc-terraform-cloud-dev"
  }
  alias = "ne_retail_dev"
}
provider "aws" {
  region              = local.aws_region
  access_key          = var.aws_access_key_id_stage
  secret_key          = var.aws_secret_access_key_stage
  allowed_account_ids = [local.aws_account_id.ne_retail_stage]
  assume_role {
    role_arn     = "arn:aws:iam::${local.aws_account_id.ne_retail_stage}:role/TFC-Stage"
    session_name = "svc-terraform-cloud-stage"
  }
  alias = "ne_retail_stage"
}
provider "aws" {
  region              = local.aws_region
  access_key          = var.aws_access_key_id_prod
  secret_key          = var.aws_secret_access_key_prod
  allowed_account_ids = [local.aws_account_id.ne_retail_prod]
  assume_role {
    role_arn     = "arn:aws:iam::${local.aws_account_id.ne_retail_prod}:role/TFC-Prod"
    session_name = "svc-terraform-cloud-prod"
  }
  alias = "ne_retail_prod"
}
####################
# DEHQ Accounts
####################
provider "aws" {
  region              = local.aws_region
  allowed_account_ids = [local.aws_account_id.nrg_dehq_dev]
  access_key          = var.aws_access_key_id_dev
  secret_key          = var.aws_secret_access_key_dev
  assume_role {
    role_arn     = "arn:aws:iam::${local.aws_account_id.nrg_dehq_dev}:role/TFC-Dev"
    session_name = "svc-terraform-cloud-dev"
  }
  alias = "dehq_dev"
}
provider "aws" {
  region              = local.aws_region
  access_key          = var.aws_access_key_id_stage
  secret_key          = var.aws_secret_access_key_stage
  allowed_account_ids = [local.aws_account_id.nrg_dehq_stage]
  assume_role {
    role_arn     = "arn:aws:iam::${local.aws_account_id.dehq_stage}:role/TFC-Stage"
    session_name = "svc-terraform-cloud-stage"
  }
  alias = "dehq_stage"
}
provider "aws" {
  region              = local.aws_region
  access_key          = var.aws_access_key_id_prod
  secret_key          = var.aws_secret_access_key_prod
  allowed_account_ids = [local.aws_account_id.nrg_dehq_prod]
  assume_role {
    role_arn     = "arn:aws:iam::${local.aws_account_id.dehq_prod}:role/TFC-Prod"
    session_name = "svc-terraform-cloud-prod"
  }
  alias = "dehq_prod"
}


####################
# Janis Accounts
####################
provider "aws" {
  region              = local.aws_region
  access_key          = var.aws_access_key_id_dev
  secret_key          = var.aws_secret_access_key_dev
  allowed_account_ids = [local.aws_account_id.nrg_janis_dev]
  assume_role {
    role_arn     = "arn:aws:iam::${local.aws_account_id.nrg_janis_dev}:role/TFC-Dev"
    session_name = "svc-terraform-cloud-dev"
  }
  alias = "nrg_janis_dev"
}

####################
# DEHQ Accounts
####################
provider "aws" {
  region              = local.aws_region
  access_key          = var.aws_access_key_id_dev
  secret_key          = var.aws_secret_access_key_dev
  allowed_account_ids = [local.aws_account_id.nrg_dehq_dev]
  assume_role {
    role_arn     = "arn:aws:iam::${local.aws_account_id.nrg_dehq_dev}:role/TFC-Dev"
    session_name = "svc-terraform-cloud-dev"
  }
  alias = "nrg_dehq_dev"
}

provider "aws" {
  region              = local.aws_region
  access_key          = var.aws_access_key_id_stage
  secret_key          = var.aws_secret_access_key_stage
  allowed_account_ids = [local.aws_account_id.nrg_dehq_stage]
  assume_role {
    role_arn     = "arn:aws:iam::${local.aws_account_id.nrg_dehq_stage}:role/TFC-Stage"
    session_name = "svc-terraform-cloud-stage"
  }
  alias = "nrg_dehq_stage"
}

provider "aws" {
  region              = local.aws_region
  access_key          = var.aws_access_key_id_prod
  secret_key          = var.aws_secret_access_key_prod
  allowed_account_ids = [local.aws_account_id.nrg_dehq_prod]
  assume_role {
    role_arn     = "arn:aws:iam::${local.aws_account_id.nrg_dehq_prod}:role/TFC-Prod"
    session_name = "svc-terraform-cloud-prod"
  }
  alias = "nrg_dehq_prod"
}
####################
# NRG Archive Accounts
####################
provider "aws" {
  region              = local.aws_region
  access_key          = var.aws_access_key_id_prod
  secret_key          = var.aws_secret_access_key_prod
  allowed_account_ids = [local.aws_account_id.nrg_archive]
  assume_role {
    role_arn     = "arn:aws:iam::${local.aws_account_id.nrg_archive}:role/TFC-Prod"
    session_name = "svc-terraform-cloud-prod"
  }
  alias = "nrg_archive"
}

####################
# NRG DC Account
####################
provider "aws" {
  region              = local.aws_region
  access_key          = var.aws_access_key_id_prod
  secret_key          = var.aws_secret_access_key_prod
  allowed_account_ids = [local.aws_account_id.nrg_core_identity]
  assume_role {
    role_arn     = "arn:aws:iam::${local.aws_account_id.nrg_core_identity}:role/TFC-Prod"
    session_name = "svc-terraform-cloud-prod"
  }
  alias = "nrg_core_identity"
}

####################
# NRG CCoE Governance Account
####################
provider "aws" {
  region = local.aws_region
  # access_key          = var.aws_access_key_id
  # secret_key          = var.aws_secret_access_key_id
  allowed_account_ids = [local.aws_account_id.nrg_ccoe_governance]
  assume_role {
    role_arn     = "arn:aws:iam::${local.aws_account_id.nrg_ccoe_governance}:role/TFC"
    session_name = "svc-terraform-cloud"
  }
  alias = "nrg_ccoe_governance"
}

####################
# NRG homeProtection dev
####################
provider "aws" {
  region              = local.aws_region
  access_key          = var.aws_access_key_id_dev
  secret_key          = var.aws_secret_access_key_dev
  allowed_account_ids = [local.aws_account_id.homeprotection_dev]
  assume_role {
    role_arn     = "arn:aws:iam::${local.aws_account_id.homeprotection_dev}:role/TFC-Dev"
    session_name = "svc-terraform-cloud"
  }
  alias = "homeprotection_dev"
}


####################
# NRG homeProtection stage
####################
provider "aws" {
  region              = local.aws_region
  access_key          = var.aws_access_key_id_stage
  secret_key          = var.aws_secret_access_key_stage
  allowed_account_ids = [local.aws_account_id.homeprotection_stage]
  assume_role {
    role_arn     = "arn:aws:iam::${local.aws_account_id.homeprotection_stage}:role/TFC-Stage"
    session_name = "svc-terraform-cloud-stage"
  }
  alias = "homeprotection_stage"
}

####################
# NRG homeProtection prod
####################
provider "aws" {
  region              = local.aws_region
  access_key          = var.aws_access_key_id_prod
  secret_key          = var.aws_secret_access_key_prod
  allowed_account_ids = [local.aws_account_id.homeprotection_prod]
  assume_role {
    role_arn     = "arn:aws:iam::${local.aws_account_id.homeprotection_prod}:role/TFC-Prod"
    session_name = "svc-terraform-cloud-prod"
  }
  alias = "homeprotection_prod"
}

####################
# NRG nrg-shared-infra prod
####################
provider "aws" {
  region              = local.aws_region
  access_key          = var.aws_access_key_id_prod
  secret_key          = var.aws_secret_access_key_prod
  allowed_account_ids = [local.aws_account_id.nrg_shared_infra_prod]
  assume_role {
    role_arn     = "arn:aws:iam::${local.aws_account_id.nrg_shared_infra_prod}:role/TFC-Prod"
    session_name = "svc-terraform-cloud-prod"
  }
  alias = "nrg_shared_infra_prod"
}

####################
# NRG nrg-shared-infra dev
####################
provider "aws" {
  region              = local.aws_region
  access_key          = var.aws_access_key_id_dev
  secret_key          = var.aws_secret_access_key_dev
  allowed_account_ids = [local.aws_account_id.nrg_shared_infra_dev]
  assume_role {
    role_arn     = "arn:aws:iam::${local.aws_account_id.nrg_shared_infra_dev}:role/TFC-Dev"
    session_name = "svc-terraform-cloud-dev"
  }
  alias = "nrg_shared_infra_dev"
}

#####################
# NRG cirro dev
#####################
provider "aws" {
  region              = local.aws_region
  access_key          = var.aws_access_key_id_dev
  secret_key          = var.aws_secret_access_key_dev
  allowed_account_ids = [local.aws_account_id.cirro_dev]
  assume_role {
    role_arn     = "arn:aws:iam::${local.aws_account_id.cirro_dev}:role/TFC-Dev"
    session_name = "svc-terraform-cloud-dev"
  }
  alias = "cirro_dev"
}
#####################
# NRG cirro stage
#####################
provider "aws" {
  region              = local.aws_region
  access_key          = var.aws_access_key_id_stage
  secret_key          = var.aws_secret_access_key_stage
  allowed_account_ids = [local.aws_account_id.cirro_stage]
  assume_role {
    role_arn     = "arn:aws:iam::${local.aws_account_id.cirro_stage}:role/TFC-Stage"
    session_name = "svc-terraform-cloud-stage"
  }
  alias = "cirro_stage"
}
#####################
# NRG cirro prod
#####################
provider "aws" {
  region              = local.aws_region
  access_key          = var.aws_access_key_id_prod
  secret_key          = var.aws_secret_access_key_prod
  allowed_account_ids = [local.aws_account_id.cirro_prod]
  assume_role {
    role_arn     = "arn:aws:iam::${local.aws_account_id.cirro_prod}:role/TFC-Prod"
    session_name = "svc-terraform-cloud-prod"
  }
  alias = "cirro_prod"
}
#####################
# Terraform Dev
# TODO: replace allowed _ account ids with account being implemented (nrg_terraform_dev) with (new account id)
# TODO: Also make sure to change the role arn TFC-DEV with (Dev/Stage/Prod) based on environment.
# TODO: replace alias as per account id.
#####################
provider "aws" {
  region              = local.aws_region
  access_key          = var.aws_access_key_id_dev
  secret_key          = var.aws_secret_access_key_dev
  allowed_account_ids = [local.aws_account_id.nrg_terraform_dev]
  assume_role {
    role_arn     = "arn:aws:iam::${local.aws_account_id.nrg_terraform_dev}:role/TFC-Dev"
    session_name = "svc-terraform-cloud-dev"
  }
  alias = "nrg_terraform_dev"
}
#####################
# NRG de-canada prod
#####################
provider "aws" {
  region              = local.aws_region
  access_key          = var.aws_access_key_id_prod
  secret_key          = var.aws_secret_access_key_prod
  allowed_account_ids = [local.aws_account_id.de_canada_prod]
  assume_role {
    role_arn     = "arn:aws:iam::${local.aws_account_id.de_canada_prod}:role/TFC-Prod"
    session_name = "svc-terraform-cloud-prod"
  }
  alias = "de_canada_prod"
}

#####################
# NRG de_canada stage
#####################
provider "aws" {
  region              = local.aws_region
  access_key          = var.aws_access_key_id_stage
  secret_key          = var.aws_secret_access_key_stage
  allowed_account_ids = [local.aws_account_id.de_canada_stage]
  assume_role {
    role_arn     = "arn:aws:iam::${local.aws_account_id.de_canada_stage}:role/TFC-Stage"
    session_name = "svc-terraform-cloud-stage"
  }
  alias = "de_canada_stage"
}

#####################
# NRG de_canada dev
#####################
provider "aws" {
  region              = local.aws_region
  access_key          = var.aws_access_key_id_dev
  secret_key          = var.aws_secret_access_key_dev
  allowed_account_ids = [local.aws_account_id.de_canada_dev]
  assume_role {
    role_arn     = "arn:aws:iam::${local.aws_account_id.de_canada_dev}:role/TFC-Dev"
    session_name = "svc-terraform-cloud-dev"
  }
  alias = "de_canada_dev"
}

#####################
# NRG de_canada prelive
#####################
provider "aws" {
  region              = local.aws_region
  access_key          = var.aws_access_key_id_prelive
  secret_key          = var.aws_secret_access_key_prelive
  allowed_account_ids = [local.aws_account_id.de_canada_prelive]
  assume_role {
    role_arn     = "arn:aws:iam::${local.aws_account_id.de_canada_prelive}:role/TFC-PreLive"
    session_name = "svc-terraform-cloud-prelive"
  }
  alias = "de_canada_prelive"
}

#####################
# nrg-datalake-tools-dev
#####################
provider "aws" {
  region              = local.aws_region
  access_key          = var.aws_access_key_id_dev
  secret_key          = var.aws_secret_access_key_dev
  allowed_account_ids = [local.aws_account_id.nrg_datalake_tools_dev]
  assume_role {
    role_arn     = "arn:aws:iam::${local.aws_account_id.nrg_datalake_tools_dev}:role/TFC-Dev"
    session_name = "svc-terraform-cloud-dev"
  }
  alias = "nrg_datalake_tools_dev"
}

#####################
# nrg-pci-dev
#####################
provider "aws" {
  region              = local.aws_region
  access_key          = var.aws_access_key_id_dev
  secret_key          = var.aws_secret_access_key_dev
  allowed_account_ids = [local.aws_account_id.nrg_pci_dev]
  assume_role {
    role_arn     = "arn:aws:iam::${local.aws_account_id.nrg_pci_dev}:role/TFC-Dev"
    session_name = "svc-terraform-cloud-dev"
  }
  alias = "nrg_pci_dev"
}

#####################
# nrg-datalake-tools-prod
#####################
provider "aws" {
  region              = local.aws_region
  access_key          = var.aws_access_key_id_prod
  secret_key          = var.aws_secret_access_key_prod
  allowed_account_ids = [local.aws_account_id.nrg_datalake_tools_prod]
  assume_role {
    role_arn     = "arn:aws:iam::${local.aws_account_id.nrg_datalake_tools_prod}:role/TFC-prod"
    session_name = "svc-terraform-cloud-prod"
  }
  alias = "nrg_datalake_tools_prod"
}

#####################
# nrg-pci-stage
#####################
provider "aws" {
  region              = local.aws_region
  access_key          = var.aws_access_key_id_stage
  secret_key          = var.aws_secret_access_key_stage
  allowed_account_ids = [local.aws_account_id.nrg_pci_stage]
  assume_role {
    role_arn     = "arn:aws:iam::${local.aws_account_id.nrg_pci_stage}:role/TFC-stage"
    session_name = "svc-terraform-cloud-stage"
  }
  alias = "nrg_pci_stage"
}

#####################
# nrg-pci-prelive
#####################
provider "aws" {
  region              = local.aws_region
  access_key          = var.aws_access_key_id_prelive
  secret_key          = var.aws_secret_access_key_prelive
  allowed_account_ids = [local.aws_account_id.nrg_pci_prelive]
  assume_role {
    role_arn     = "arn:aws:iam::${local.aws_account_id.nrg_pci_prelive}:role/TFC-prelive"
    session_name = "svc-terraform-cloud-prelive"
  }
  alias = "nrg_pci_prelive"
}