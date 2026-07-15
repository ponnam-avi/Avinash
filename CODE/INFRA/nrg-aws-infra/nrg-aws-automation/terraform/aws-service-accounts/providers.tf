##
# This is the default provider where the ADO service account will be created,
# the rest of the accounts leverage STS Assume Role to perform actions in AWS accounts.
# All service accounts exist in the Identity AWS Account
##
provider "aws" {
  #alias = "identity"
  region              = local.aws_region
  allowed_account_ids = [local.aws_account_id.identity]
  assume_role {
    role_arn     = "arn:aws:iam::${local.aws_account_id.identity}:role/TerraformCloudExecutionRole"
    session_name = "svc-terraform-cloud"
  }
}

####################
# Create Providers for CNI AWS Accounts
####################
provider "aws" {
  alias               = "cni_dev"
  region              = local.aws_region
  allowed_account_ids = [local.aws_account_id.cni_dev]
  assume_role {
    role_arn     = "arn:aws:iam::${local.aws_account_id.cni_dev}:role/TFC"
    session_name = "svc-terraform-cloud"
  }
}

provider "aws" {
  alias               = "cni_stage"
  region              = local.aws_region
  allowed_account_ids = [local.aws_account_id.cni_stage]
  assume_role {
    role_arn     = "arn:aws:iam::${local.aws_account_id.cni_stage}:role/TFC"
    session_name = "svc-terraform-cloud"
  }
}

provider "aws" {
  alias               = "cni_prod"
  region              = local.aws_region
  allowed_account_ids = [local.aws_account_id.cni_prod]
  assume_role {
    role_arn     = "arn:aws:iam::${local.aws_account_id.cni_prod}:role/TerraformCloudExecutionRole"
    session_name = "svc-terraform-cloud"
  }
}

####################
# Create Providers for Everything Energy AWS Accounts
####################
provider "aws" {
  alias               = "ee_dev"
  region              = local.aws_region
  allowed_account_ids = [local.aws_account_id.ee_dev]
  assume_role {
    role_arn     = "arn:aws:iam::${local.aws_account_id.ee_dev}:role/TFC"
    session_name = "svc-terraform-cloud"
  }
}
provider "aws" {
  alias               = "ee_stage"
  region              = local.aws_region
  allowed_account_ids = [local.aws_account_id.ee_stage]
  assume_role {
    role_arn     = "arn:aws:iam::${local.aws_account_id.ee_stage}:role/TerraformCloudExecutionRole"
    session_name = "svc-terraform-cloud"
  }
}

provider "aws" {
  alias               = "ee_prod"
  region              = local.aws_region
  allowed_account_ids = [local.aws_account_id.ee_prod]
  assume_role {
    role_arn     = "arn:aws:iam::${local.aws_account_id.ee_prod}:role/TerraformCloudExecutionRole"
    session_name = "svc-terraform-cloud"
  }
}


####################
# Create Providers for GMD AWS Accounts
####################
provider "aws" {
  alias               = "gmd_dev"
  region              = local.aws_region
  allowed_account_ids = [local.aws_account_id.gmd_dev]
  assume_role {
    role_arn     = "arn:aws:iam::${local.aws_account_id.gmd_dev}:role/TerraformCloudExecutionRole"
    session_name = "svc-terraform-cloud"
  }
}

####################
# Create Providers for NEI AWS Accounts
####################
# provider "aws" {
#   alias               = "nei_dev"
#   region              = local.aws_region
#   allowed_account_ids = [local.aws_account_id.nei_dev]
#   assume_role {
#     role_arn     = "arn:aws:iam::${local.aws_account_id.nei_dev}:role/TerraformCloudExecutionRole"
#     session_name = "svc-terraform-cloud"
#   }
# }

# provider "aws" {
#   alias               = "nei_prod"
#   region              = local.aws_region
#   allowed_account_ids = [local.aws_account_id.nei_prod]
#   assume_role {
#     role_arn     = "arn:aws:iam::${local.aws_account_id.nei_prod}:role/TerraformCloudExecutionRole"
#     session_name = "svc-terraform-cloud"
#   }
# }

# provider "aws" {
#   alias               = "nei_stage"
#   region              = local.aws_region
#   allowed_account_ids = [local.aws_account_id.nei_stage]
#   assume_role {
#     role_arn     = "arn:aws:iam::${local.aws_account_id.nei_stage}:role/TerraformCloudExecutionRole"
#     session_name = "svc-terraform-cloud"
#   }
# }

####################
# Create Providers for NRG PCI Dev AWS Account
####################
provider "aws" {
  alias               = "nrg_pci_dev"
  region              = local.aws_region
  allowed_account_ids = [local.aws_account_id.nrg_pci_dev]
  access_key          = local.aws_credentials_dev.access_key_id
  secret_key          = local.aws_credentials_dev.secret_access_key
  assume_role {
    role_arn     = "arn:aws:iam::${local.aws_account_id.nrg_pci_dev}:role/TFC-Dev"
    session_name = "svc-terraform-cloud-dev"
  }
}

####################
# Create Providers for NRG PCI Stage AWS Account
####################
provider "aws" {
  alias               = "nrg_pci_stage"
  region              = local.aws_region
  allowed_account_ids = [local.aws_account_id.nrg_pci_stage]
  access_key          = local.aws_credentials_stage.access_key_id
  secret_key          = local.aws_credentials_stage.secret_access_key
  assume_role {
    role_arn     = "arn:aws:iam::${local.aws_account_id.nrg_pci_stage}:role/TFC-Stage"
    session_name = "svc-terraform-cloud"
  }
}

####################
# Create Providers for NRG PCI Stage AWS Account
####################
provider "aws" {
  alias               = "nrg_pci_prelive"
  region              = local.aws_region
  allowed_account_ids = [local.aws_account_id.nrg_pci_prelive]
  access_key          = local.aws_credentials_prelive.access_key_id
  secret_key          = local.aws_credentials_prelive.secret_access_key
  assume_role {
    role_arn     = "arn:aws:iam::${local.aws_account_id.nrg_pci_prelive}:role/TFC-PreLive"
    session_name = "svc-terraform-cloud"
  }
}

####################
# Create Providers for NRG PCI Prod AWS Account
####################
provider "aws" {
  alias               = "nrg_pci_prod"
  region              = local.aws_region
  allowed_account_ids = [local.aws_account_id.nrg_pci_prod]
  assume_role {
    role_arn     = "arn:aws:iam::${local.aws_account_id.nrg_pci_prod}:role/TFC"
    session_name = "svc-terraform-cloud"
  }
}

####################
# Create Providers for NRG AWS Accounts
####################
provider "aws" {
  alias               = "nrg_sandbox"
  region              = local.aws_region
  allowed_account_ids = [local.aws_account_id.nrg_sandbox]
  assume_role {
    role_arn     = "arn:aws:iam::${local.aws_account_id.nrg_sandbox}:role/TerraformCloudExecutionRole"
    session_name = "svc-terraform-cloud"
  }
}

provider "aws" {
  alias               = "nrg_dev"
  region              = local.aws_region
  allowed_account_ids = [local.aws_account_id.nrg_dev]
  assume_role {
    role_arn     = "arn:aws:iam::${local.aws_account_id.nrg_dev}:role/TerraformCloudExecutionRole"
    session_name = "svc-terraform-cloud"
  }
}

provider "aws" {
  alias               = "nrg_stage"
  region              = local.aws_region
  allowed_account_ids = [local.aws_account_id.nrg_stage]
  assume_role {
    role_arn     = "arn:aws:iam::${local.aws_account_id.nrg_stage}:role/TerraformCloudExecutionRole"
    session_name = "svc-terraform-cloud"
  }
}

provider "aws" {
  alias               = "nrg_prelive"
  region              = local.aws_region
  allowed_account_ids = [local.aws_account_id.nrg_prelive]
  assume_role {
    role_arn     = "arn:aws:iam::${local.aws_account_id.nrg_prelive}:role/TerraformCloudExecutionRole"
    session_name = "svc-terraform-cloud"
  }
}

provider "aws" {
  alias               = "nrg_prod"
  region              = local.aws_region
  allowed_account_ids = [local.aws_account_id.nrg_prod]
  assume_role {
    role_arn     = "arn:aws:iam::${local.aws_account_id.nrg_prod}:role/TerraformCloudExecutionRole"
    session_name = "svc-terraform-cloud"
  }
}

####################
# Create Providers for NRG Datalake AWS Accounts
####################
provider "aws" {
  alias               = "nrg_datalake_dev"
  region              = local.aws_region
  allowed_account_ids = [local.aws_account_id.nrg_datalake_dev]
  assume_role {
    role_arn     = "arn:aws:iam::${local.aws_account_id.nrg_datalake_dev}:role/TFC"
    session_name = "svc-terraform-cloud"
  }
}

provider "aws" {
  alias               = "nrg_datalake_prod"
  region              = local.aws_region
  allowed_account_ids = [local.aws_account_id.nrg_datalake_prod]
  assume_role {
    role_arn     = "arn:aws:iam::${local.aws_account_id.nrg_datalake_prod}:role/TFC"
    session_name = "svc-terraform-cloud"
  }
}

provider "aws" {
  alias               = "nrg_datalake_sandbox"
  region              = local.aws_region
  allowed_account_ids = [local.aws_account_id.nrg_datalake_sandbox]
  assume_role {
    role_arn     = "arn:aws:iam::${local.aws_account_id.nrg_datalake_sandbox}:role/TFC"
    session_name = "svc-terraform-cloud"
  }
}

provider "aws" {
  alias               = "nrg_datalake_stage"
  region              = local.aws_region
  allowed_account_ids = [local.aws_account_id.nrg_datalake_stage]
  assume_role {
    role_arn     = "arn:aws:iam::${local.aws_account_id.nrg_datalake_stage}:role/TFC"
    session_name = "svc-terraform-cloud"
  }
}

####################
# Create Providers for Reliant AWS Accounts
####################
provider "aws" {
  alias               = "reliant_dev"
  region              = local.aws_region
  allowed_account_ids = [local.aws_account_id.reliant_dev]
  assume_role {
    role_arn     = "arn:aws:iam::${local.aws_account_id.reliant_dev}:role/TerraformCloudExecutionRole"
    session_name = "svc-terraform-cloud"
  }
}

provider "aws" {
  alias               = "reliant_prelive"
  region              = local.aws_region
  allowed_account_ids = [local.aws_account_id.reliant_prelive]
  assume_role {
    role_arn     = "arn:aws:iam::${local.aws_account_id.reliant_prelive}:role/TerraformCloudExecutionRole"
    session_name = "svc-terraform-cloud"
  }
}

provider "aws" {
  alias               = "reliant_prod"
  region              = local.aws_region
  allowed_account_ids = [local.aws_account_id.reliant_prod]
  assume_role {
    role_arn     = "arn:aws:iam::${local.aws_account_id.reliant_prod}:role/TerraformCloudExecutionRole"
    session_name = "svc-terraform-cloud"
  }
}

provider "aws" {
  alias               = "reliant_stage"
  region              = local.aws_region
  allowed_account_ids = [local.aws_account_id.reliant_stage]
  assume_role {
    role_arn     = "arn:aws:iam::${local.aws_account_id.reliant_stage}:role/TFC"
    session_name = "svc-terraform-cloud"
  }
}

provider "aws" {
  alias               = "reliant_sandbox"
  region              = local.aws_region
  allowed_account_ids = [local.aws_account_id.reliant_sandbox]
  assume_role {
    role_arn     = "arn:aws:iam::${local.aws_account_id.reliant_sandbox}:role/TFC"
    session_name = "svc-terraform-cloud"
  }
}

####################
# Create Providers for NRG SAP Finance AWS Account
####################
provider "aws" {
  alias               = "nrg_sap_finance"
  region              = local.aws_region
  allowed_account_ids = [local.aws_account_id.nrg_sap_finance]
  assume_role {
    role_arn     = "arn:aws:iam::${local.aws_account_id.nrg_sap_finance}:role/TerraformCloudExecutionRole"
    session_name = "svc-terraform-cloud"
  }
}

####################
# Create Providers for NRG VDI DR AWS Account
####################
provider "aws" {
  alias               = "nrg_vdi_dr"
  region              = local.aws_region
  allowed_account_ids = [local.aws_account_id.nrg_vdi_dr]
  assume_role {
    role_arn     = "arn:aws:iam::${local.aws_account_id.nrg_vdi_dr}:role/TerraformCloudExecutionRole"
    session_name = "svc-terraform-cloud"
  }
}
####################
# Create Providers for NRG NE Retail AWS Account
####################
provider "aws" {
  alias               = "ne_retail_dev"
  region              = local.aws_region
  allowed_account_ids = [local.aws_account_id.ne_retail_dev]
  access_key          = local.aws_credentials_dev.access_key_id
  secret_key          = local.aws_credentials_dev.secret_access_key
  assume_role {
    role_arn     = "arn:aws:iam::${local.aws_account_id.ne_retail_dev}:role/TFC-Dev"
    session_name = "svc-terraform-cloud-dev"
  }
}

provider "aws" {
  alias               = "ne_retail_stage"
  region              = local.aws_region
  allowed_account_ids = [local.aws_account_id.ne_retail_stage]
  access_key          = local.aws_credentials_stage.access_key_id
  secret_key          = local.aws_credentials_stage.secret_access_key
  assume_role {
    role_arn     = "arn:aws:iam::${local.aws_account_id.ne_retail_stage}:role/TFC-Stage"
    session_name = "svc-terraform-cloud-stage"
  }
}

provider "aws" {
  alias               = "ne_retail_prod"
  region              = local.aws_region
  allowed_account_ids = [local.aws_account_id.ne_retail_prod]
  access_key          = local.aws_credentials_prod.access_key_id
  secret_key          = local.aws_credentials_prod.secret_access_key
  assume_role {
    role_arn     = "arn:aws:iam::${local.aws_account_id.ne_retail_prod}:role/TFC-Prod"
    session_name = "svc-terraform-cloud-prod"
  }
}

####################
# Create Providers for NRG-archive account
####################
provider "aws" {
  alias               = "nrg_archive"
  region              = local.aws_region
  allowed_account_ids = [local.aws_account_id.nrg_archive]
  access_key          = local.aws_credentials_prod.access_key_id
  secret_key          = local.aws_credentials_prod.secret_access_key
  assume_role {
    role_arn     = "arn:aws:iam::${local.aws_account_id.nrg_archive}:role/TFC-Prod"
    session_name = "svc-terraform-cloud-prod"
  }
}

####################
# Create Providers for Homeprotection AWS Accounts
####################
provider "aws" {
  alias               = "homeprotection_dev"
  region              = local.aws_region
  allowed_account_ids = [local.aws_account_id.homeprotection_dev]
  access_key          = local.aws_credentials_dev.access_key_id
  secret_key          = local.aws_credentials_dev.secret_access_key
  assume_role {
    role_arn     = "arn:aws:iam::${local.aws_account_id.homeprotection_dev}:role/TFC-Dev"
    session_name = "svc-terraform-cloud-dev"
  }
}

provider "aws" {
  alias               = "homeprotection_stage"
  region              = local.aws_region
  allowed_account_ids = [local.aws_account_id.homeprotection_stage]
  access_key          = local.aws_credentials_stage.access_key_id
  secret_key          = local.aws_credentials_stage.secret_access_key
  assume_role {
    role_arn     = "arn:aws:iam::${local.aws_account_id.homeprotection_stage}:role/TFC-Stage"
    session_name = "svc-terraform-cloud-stage"
  }
}

provider "aws" {
  alias               = "homeprotection_prod"
  region              = local.aws_region
  allowed_account_ids = [local.aws_account_id.homeprotection_prod]
  access_key          = local.aws_credentials_prod.access_key_id
  secret_key          = local.aws_credentials_prod.secret_access_key
  assume_role {
    role_arn     = "arn:aws:iam::${local.aws_account_id.homeprotection_prod}:role/TFC-Prod"
    session_name = "svc-terraform-cloud-prod"
  }
}

####################
# Create Providers for DE Canada AWS Accounts
####################
provider "aws" {
  alias               = "de_canada_dev"
  region              = local.aws_region
  allowed_account_ids = [local.aws_account_id.de_canada_dev]
  access_key          = local.aws_credentials_dev.access_key_id
  secret_key          = local.aws_credentials_dev.secret_access_key
  assume_role {
    role_arn     = "arn:aws:iam::${local.aws_account_id.de_canada_dev}:role/TFC-Dev"
    session_name = "svc-terraform-cloud-dev"
  }
}

provider "aws" {
  alias               = "de_canada_stage"
  region              = local.aws_region
  allowed_account_ids = [local.aws_account_id.de_canada_stage]
  access_key          = local.aws_credentials_stage.access_key_id
  secret_key          = local.aws_credentials_stage.secret_access_key
  assume_role {
    role_arn     = "arn:aws:iam::${local.aws_account_id.de_canada_stage}:role/TFC-Stage"
    session_name = "svc-terraform-cloud-stage"
  }
}



provider "aws" {
  alias               = "de_nadecorp_prod"
  region              = local.aws_region
  allowed_account_ids = [local.aws_account_id.de_nadecorp_prod]
  access_key          = local.aws_credentials_prod.access_key_id
  secret_key          = local.aws_credentials_prod.secret_access_key
  assume_role {
    role_arn     = "arn:aws:iam::${local.aws_account_id.de_nadecorp_prod}:role/TFC-Prod"
    session_name = "svc-terraform-cloud-prod"
  }
}




provider "aws" {
  alias               = "de_canada_prelive"
  region              = local.aws_region
  allowed_account_ids = [local.aws_account_id.de_canada_prelive]
  access_key          = local.aws_credentials_prelive.access_key_id
  secret_key          = local.aws_credentials_prelive.secret_access_key
  assume_role {
    role_arn     = "arn:aws:iam::${local.aws_account_id.de_canada_prelive}:role/TFC-PreLive"
    session_name = "svc-terraform-cloud-prelive"
  }
}

provider "aws" {
  alias               = "de_canada_prod"
  region              = local.aws_region
  allowed_account_ids = [local.aws_account_id.de_canada_prod]
  access_key          = local.aws_credentials_prod.access_key_id
  secret_key          = local.aws_credentials_prod.secret_access_key
  assume_role {
    role_arn     = "arn:aws:iam::${local.aws_account_id.de_canada_prod}:role/TFC-Prod"
    session_name = "svc-terraform-cloud-prod"
  }
}




provider "aws" {
  alias               = "nrg_shared_infra_dev"
  region              = local.aws_region
  allowed_account_ids = [local.aws_account_id.nrg_shared_infra_dev]
  access_key          = local.aws_credentials_dev.access_key_id
  secret_key          = local.aws_credentials_dev.secret_access_key
  assume_role {
    role_arn     = "arn:aws:iam::${local.aws_account_id.nrg_shared_infra_dev}:role/TFC-Dev"
    session_name = "svc-terraform-cloud-dev"
  }
}

provider "aws" {
  alias               = "nrg_shared_infra_prod"
  region              = local.aws_region
  allowed_account_ids = [local.aws_account_id.nrg_shared_infra_prod]
  access_key          = local.aws_credentials_prod.access_key_id
  secret_key          = local.aws_credentials_prod.secret_access_key
  assume_role {
    role_arn     = "arn:aws:iam::${local.aws_account_id.nrg_shared_infra_prod}:role/TFC-Prod"
    session_name = "svc-terraform-cloud-prod"
  }
}

####################
# Create Providers for NRG API (DEHQ) AWS Accounts
####################
provider "aws" {
  alias               = "dehq_dev"
  region              = local.aws_region
  allowed_account_ids = [local.aws_account_id.dehq_dev]
  assume_role {
    role_arn     = "arn:aws:iam::${local.aws_account_id.dehq_dev}:role/TFC"
    session_name = "svc-terraform-cloud"
  }
}

####################
# Create Providers for NRG API (DEHQ) AWS Accounts
####################
provider "aws" {
  alias               = "nrg_api_dev"
  region              = local.aws_region
  allowed_account_ids = [local.aws_account_id.nrg_api_dev]
  access_key          = local.aws_credentials_dev.access_key_id
  secret_key          = local.aws_credentials_dev.secret_access_key
  assume_role {
    role_arn     = "arn:aws:iam::${local.aws_account_id.nrg_api_dev}:role/TFC-Dev"
    session_name = "svc-terraform-cloud-dev"
  }
}

####################
# Create Providers for NRG API (DEHQ) Stage AWS Accounts
####################
provider "aws" {
  alias               = "nrg_api_stage"
  region              = local.aws_region
  allowed_account_ids = [local.aws_account_id.nrg_api_stage]
  access_key          = local.aws_credentials_stage.access_key_id
  secret_key          = local.aws_credentials_stage.secret_access_key
  assume_role {
    role_arn     = "arn:aws:iam::${local.aws_account_id.nrg_api_stage}:role/TFC-Stage"
    session_name = "svc-terraform-cloud-stage"
  }
}

####################
# Create Providers for NRG API (DEHQ) Stage AWS Accounts
####################
provider "aws" {
  alias               = "nrg_api_prelive"
  region              = local.aws_region
  allowed_account_ids = [local.aws_account_id.nrg_api_prelive]
  access_key          = local.aws_credentials_prelive.access_key_id
  secret_key          = local.aws_credentials_prelive.secret_access_key
  assume_role {
    role_arn     = "arn:aws:iam::${local.aws_account_id.nrg_api_prelive}:role/TFC-PreLive"
    session_name = "svc-terraform-cloud-prelive"
  }
}

####################
# Create Providers for NRG API (DEHQ) Prod AWS Accounts
####################
provider "aws" {
  alias               = "nrg_api_prod"
  region              = local.aws_region
  allowed_account_ids = [local.aws_account_id.nrg_api_prod]
  access_key          = local.aws_credentials_prod.access_key_id
  secret_key          = local.aws_credentials_prod.secret_access_key
  assume_role {
    role_arn     = "arn:aws:iam::${local.aws_account_id.nrg_api_prod}:role/TFC-Prod"
    session_name = "svc-terraform-cloud-prod"
  }
}

####################
# Create Providers for NRG API (DEHQ) Prod AWS Accounts
####################
provider "aws" {
  alias               = "nrg_business_oam_dev"
  region              = local.aws_region
  allowed_account_ids = [local.aws_account_id.nrg_business_oam_dev]
  access_key          = local.aws_credentials_dev.access_key_id
  secret_key          = local.aws_credentials_dev.secret_access_key
  assume_role {
    role_arn     = "arn:aws:iam::${local.aws_account_id.nrg_business_oam_dev}:role/TFC-Dev"
    session_name = "svc-terraform-cloud-dev"
  }
}

####################
# Create Providers for NRG API (DEHQ) Prod AWS Accounts
####################
provider "aws" {
  alias               = "nrg_business_oam_stage"
  region              = local.aws_region
  allowed_account_ids = [local.aws_account_id.nrg_business_oam_stage]
  access_key          = local.aws_credentials_stage.access_key_id
  secret_key          = local.aws_credentials_stage.secret_access_key
  assume_role {
    role_arn     = "arn:aws:iam::${local.aws_account_id.nrg_business_oam_stage}:role/TFC-Stage"
    session_name = "svc-terraform-cloud-stage"
  }
}

####################
# Create Providers for NRG API (DEHQ) Prod AWS Accounts
####################
provider "aws" {
  alias               = "nrg_business_oam_prod"
  region              = local.aws_region
  allowed_account_ids = [local.aws_account_id.nrg_business_oam_prod]
  access_key          = local.aws_credentials_prod.access_key_id
  secret_key          = local.aws_credentials_prod.secret_access_key
  assume_role {
    role_arn     = "arn:aws:iam::${local.aws_account_id.nrg_business_oam_prod}:role/TFC-Prod"
    session_name = "svc-terraform-cloud-prod"
  }
}

####################
# Create Providers for NRG CCR DEV AWS Account
####################
provider "aws" {
  alias               = "nrg_ccr_dev"
  region              = local.aws_region
  allowed_account_ids = [local.aws_account_id.nrg_ccr_dev]
  access_key          = local.aws_credentials_dev.access_key_id
  secret_key          = local.aws_credentials_dev.secret_access_key
  assume_role {
    role_arn     = "arn:aws:iam::${local.aws_account_id.nrg_ccr_dev}:role/TFC-Dev"
    session_name = "svc-terraform-cloud-dev"
  }
}

####################
# Create Providers for NRG CCR Stage AWS Account
####################
provider "aws" {
  alias               = "nrg_ccr_stage"
  region              = local.aws_region
  allowed_account_ids = [local.aws_account_id.nrg_ccr_stage]
  access_key          = local.aws_credentials_stage.access_key_id
  secret_key          = local.aws_credentials_stage.secret_access_key
  assume_role {
    role_arn     = "arn:aws:iam::${local.aws_account_id.nrg_ccr_stage}:role/TFC-Stage"
    session_name = "svc-terraform-cloud-stage"
  }
}

####################
# Create Providers for NRG CCR PROD AWS Account
####################
provider "aws" {
  alias               = "nrg_ccr_prod"
  region              = local.aws_region
  allowed_account_ids = [local.aws_account_id.nrg_ccr_prod]
  access_key          = local.aws_credentials_prod.access_key_id
  secret_key          = local.aws_credentials_prod.secret_access_key
  assume_role {
    role_arn     = "arn:aws:iam::${local.aws_account_id.nrg_ccr_prod}:role/TFC-Prod"
    session_name = "svc-terraform-cloud-prod"
  }
}

####################
# Create Providers for NRG Digital Home Shared Tooling AWS Account
####################
provider "aws" {
  alias               = "nrg_shared_tooling_dev"
  region              = local.aws_region
  allowed_account_ids = [local.aws_account_id.nrg_shared_tooling_dev]
  access_key          = local.aws_credentials_dev.access_key_id
  secret_key          = local.aws_credentials_dev.secret_access_key
  assume_role {
    role_arn     = "arn:aws:iam::${local.aws_account_id.nrg_shared_tooling_dev}:role/TFC-Dev"
    session_name = "svc-terraform-cloud-dev"
  }
}

provider "aws" {
  alias               = "nrg_shared_tooling_prod"
  region              = local.aws_region
  allowed_account_ids = [local.aws_account_id.nrg_shared_tooling_prod]
  access_key          = local.aws_credentials_prod.access_key_id
  secret_key          = local.aws_credentials_prod.secret_access_key
  assume_role {
    role_arn     = "arn:aws:iam::${local.aws_account_id.nrg_shared_tooling_prod}:role/TFC-Prod"
    session_name = "svc-terraform-cloud-prod"
  }
}

####################
# Create Providers for GME AWS Accounts
####################
provider "aws" {
  alias               = "gme_dev"
  region              = local.aws_region
  allowed_account_ids = [local.aws_account_id.gme_dev]
  access_key          = local.aws_credentials_dev.access_key_id
  secret_key          = local.aws_credentials_dev.secret_access_key
  assume_role {
    role_arn     = "arn:aws:iam::${local.aws_account_id.gme_dev}:role/TFC-Dev"
    session_name = "svc-terraform-cloud-dev"
  }
}

provider "aws" {
  alias               = "gme_stage"
  region              = local.aws_region
  allowed_account_ids = [local.aws_account_id.gme_stage]
  access_key          = local.aws_credentials_stage.access_key_id
  secret_key          = local.aws_credentials_stage.secret_access_key
  assume_role {
    role_arn     = "arn:aws:iam::${local.aws_account_id.gme_stage}:role/TFC-Stage"
    session_name = "svc-terraform-cloud-stage"
  }
}

provider "aws" {
  alias               = "gme_prelive"
  region              = local.aws_region
  allowed_account_ids = [local.aws_account_id.gme_prelive]
  access_key          = local.aws_credentials_prelive.access_key_id
  secret_key          = local.aws_credentials_prelive.secret_access_key
  assume_role {
    role_arn     = "arn:aws:iam::${local.aws_account_id.gme_prelive}:role/TFC-PreLive"
    session_name = "svc-terraform-cloud-prelive"
  }
}

provider "aws" {
  alias               = "gme_prod"
  region              = local.aws_region
  allowed_account_ids = [local.aws_account_id.gme_prod]
  access_key          = local.aws_credentials_prod.access_key_id
  secret_key          = local.aws_credentials_prod.secret_access_key
  assume_role {
    role_arn     = "arn:aws:iam::${local.aws_account_id.gme_prod}:role/TFC-Prod"
    session_name = "svc-terraform-cloud-prod"
  }
}

####################
# Create Providers for DE Texas AWS Accounts
####################
provider "aws" {
  alias               = "de_dev"
  region              = local.aws_region
  allowed_account_ids = [local.aws_account_id.de_dev]
  access_key          = local.aws_credentials_dev.access_key_id
  secret_key          = local.aws_credentials_dev.secret_access_key
  assume_role {
    role_arn     = "arn:aws:iam::${local.aws_account_id.de_dev}:role/TFC-Dev"
    session_name = "svc-terraform-cloud-dev"
  }
}

provider "aws" {
  alias               = "de_stage"
  region              = local.aws_region
  allowed_account_ids = [local.aws_account_id.de_stage]
  access_key          = local.aws_credentials_stage.access_key_id
  secret_key          = local.aws_credentials_stage.secret_access_key
  assume_role {
    role_arn     = "arn:aws:iam::${local.aws_account_id.de_stage}:role/TFC-Stage"
    session_name = "svc-terraform-cloud-stage"
  }
}

provider "aws" {
  alias               = "de_prelive"
  region              = local.aws_region
  allowed_account_ids = [local.aws_account_id.de_prelive]
  access_key          = local.aws_credentials_prelive.access_key_id
  secret_key          = local.aws_credentials_prelive.secret_access_key
  assume_role {
    role_arn     = "arn:aws:iam::${local.aws_account_id.de_prelive}:role/TFC-PreLive"
    session_name = "svc-terraform-cloud-prelive"
  }
}

provider "aws" {
  alias               = "de_prod"
  region              = local.aws_region
  allowed_account_ids = [local.aws_account_id.de_prod]
  access_key          = local.aws_credentials_prod.access_key_id
  secret_key          = local.aws_credentials_prod.secret_access_key
  assume_role {
    role_arn     = "arn:aws:iam::${local.aws_account_id.de_prod}:role/TFC-Prod"
    session_name = "svc-terraform-cloud-prod"
  }
}

#################################
###### Providers nrg-datalake-tools account
#######################################

provider "aws" {
  alias               = "nrg_datalake_tools_dev"
  region              = local.aws_region
  allowed_account_ids = [local.aws_account_id.nrg_datalake_tools_dev]
  access_key          = local.aws_credentials_dev.access_key_id
  secret_key          = local.aws_credentials_dev.secret_access_key
  assume_role {
    role_arn     = "arn:aws:iam::${local.aws_account_id.nrg_datalake_tools_dev}:role/TFC-Dev"
    session_name = "svc-terraform-cloud-dev"
  }
}

provider "aws" {
  alias               = "nrg_datalake_tools_prod"
  region              = local.aws_region
  allowed_account_ids = [local.aws_account_id.nrg_datalake_tools_prod]
  access_key          = local.aws_credentials_prod.access_key_id
  secret_key          = local.aws_credentials_prod.secret_access_key
  assume_role {
    role_arn     = "arn:aws:iam::${local.aws_account_id.nrg_datalake_tools_prod}:role/TFC-Prod"
    session_name = "svc-terraform-cloud-prod"
  }
}

###################
# Create Providers for nrg east mynrgapp AWS Accounts
####################
provider "aws" {
  alias               = "nrg_east_dev"
  region              = local.aws_region
  allowed_account_ids = [local.aws_account_id.nrg_east_dev]
  access_key          = local.aws_credentials_dev.access_key_id
  secret_key          = local.aws_credentials_dev.secret_access_key
  assume_role {
    role_arn     = "arn:aws:iam::${local.aws_account_id.nrg_east_dev}:role/TFC-Dev"
    session_name = "svc-terraform-cloud-dev"
  }
}

provider "aws" {
  alias               = "nrg_east_stage"
  region              = local.aws_region
  allowed_account_ids = [local.aws_account_id.nrg_east_stage]
  access_key          = local.aws_credentials_stage.access_key_id
  secret_key          = local.aws_credentials_stage.secret_access_key
  assume_role {
    role_arn     = "arn:aws:iam::${local.aws_account_id.nrg_east_stage}:role/TFC-Stage"
    session_name = "svc-terraform-cloud-stage"
  }
}

provider "aws" {
  alias               = "nrg_east_prelive"
  region              = local.aws_region
  allowed_account_ids = [local.aws_account_id.nrg_east_prelive]
  access_key          = local.aws_credentials_prelive.access_key_id
  secret_key          = local.aws_credentials_prelive.secret_access_key
  assume_role {
    role_arn     = "arn:aws:iam::${local.aws_account_id.nrg_east_prelive}:role/TFC-PreLive"
    session_name = "svc-terraform-cloud-prelive"
  }
}

provider "aws" {
  alias               = "nrg_east_prod"
  region              = local.aws_region
  allowed_account_ids = [local.aws_account_id.nrg_east_prod]
  access_key          = local.aws_credentials_prod.access_key_id
  secret_key          = local.aws_credentials_prod.secret_access_key
  assume_role {
    role_arn     = "arn:aws:iam::${local.aws_account_id.nrg_east_prod}:role/TFC-Prod"
    session_name = "svc-terraform-cloud-prod"
  }
}

####################
# Create Providers for NRG VPP AWS Accounts
####################

provider "aws" {
  alias               = "nrg_vpp_registration_dev"
  region              = local.aws_region
  allowed_account_ids = [local.aws_account_id.nrg_vpp_registration_dev]
  access_key          = local.aws_credentials_dev.access_key_id
  secret_key          = local.aws_credentials_dev.secret_access_key
  assume_role {
    role_arn     = "arn:aws:iam::${local.aws_account_id.nrg_vpp_registration_dev}:role/TFC-Dev"
    session_name = "svc-terraform-cloud-dev"
  }
}

####################
# Create Providers for DPTX AWS Accounts
####################
provider "aws" {
  alias               = "dptx_dev"
  region              = local.aws_region
  allowed_account_ids = [local.aws_account_id.dptx_dev]
  access_key          = local.aws_credentials_dev.access_key_id
  secret_key          = local.aws_credentials_dev.secret_access_key
  assume_role {
    role_arn     = "arn:aws:iam::${local.aws_account_id.dptx_dev}:role/TFC-Dev"
    session_name = "svc-terraform-cloud-dev"
  }
}

provider "aws" {
  alias               = "dptx_stage"
  region              = local.aws_region
  allowed_account_ids = [local.aws_account_id.dptx_stage]
  access_key          = local.aws_credentials_stage.access_key_id
  secret_key          = local.aws_credentials_stage.secret_access_key
  assume_role {
    role_arn     = "arn:aws:iam::${local.aws_account_id.dptx_stage}:role/TFC-Stage"
    session_name = "svc-terraform-cloud-stage"
  }
}

provider "aws" {
  alias               = "dptx_prelive"
  region              = local.aws_region
  allowed_account_ids = [local.aws_account_id.dptx_prelive]
  access_key          = local.aws_credentials_prelive.access_key_id
  secret_key          = local.aws_credentials_prelive.secret_access_key
  assume_role {
    role_arn     = "arn:aws:iam::${local.aws_account_id.dptx_prelive}:role/TFC-PreLive"
    session_name = "svc-terraform-cloud-prelive"
  }
}

provider "aws" {
  alias               = "dptx_prod"
  region              = local.aws_region
  allowed_account_ids = [local.aws_account_id.dptx_prod]
  access_key          = local.aws_credentials_prod.access_key_id
  secret_key          = local.aws_credentials_prod.secret_access_key
  assume_role {
    role_arn     = "arn:aws:iam::${local.aws_account_id.dptx_prod}:role/TFC-Prod"
    session_name = "svc-terraform-cloud-prod"
  }
}

####################
# Create Providers for Digital Marketing AWS Accounts
####################
provider "aws" {
  alias               = "digital_marketing_stage"
  region              = local.aws_region
  allowed_account_ids = [local.aws_account_id.digital_marketing_stage]
  access_key          = local.aws_credentials_stage.access_key_id
  secret_key          = local.aws_credentials_stage.secret_access_key
  assume_role {
    role_arn     = "arn:aws:iam::${local.aws_account_id.digital_marketing_stage}:role/TFC-Stage"
    session_name = "svc-terraform-cloud"
  }
}

####################
# Create Providers for Digital Marketing AWS Accounts
####################
provider "aws" {
  alias               = "digital_marketing_prod"
  region              = local.aws_region
  allowed_account_ids = [local.aws_account_id.digital_marketing_prod]
  access_key          = local.aws_credentials_prod.access_key_id
  secret_key          = local.aws_credentials_prod.secret_access_key
  assume_role {
    role_arn     = "arn:aws:iam::${local.aws_account_id.digital_marketing_prod}:role/TFC-Prod"
    session_name = "svc-terraform-cloud-prod"
  }
}

provider "aws" {
  alias               = "nrg_shared_network"
  region              = local.aws_region
  allowed_account_ids = [local.aws_account_id.nrg_shared_network]
  #access_key          = local.aws_credentials.access_key_id
  #secret_key          = local.aws_credentials.secret_access_key
  assume_role {
    role_arn     = "arn:aws:iam::${local.aws_account_id.nrg_shared_network}:role/TerraformCloudExecutionRole"
    session_name = "svc-terraform-cloud"
  }
}
