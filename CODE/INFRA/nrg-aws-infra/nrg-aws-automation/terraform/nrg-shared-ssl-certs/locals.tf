locals {
  aws_account_id = {
    shared_network              = "957172867324"
    ee_prod                     = "256785994672"
    nrg_dev                     = "637526694717"
    nrg_prod                    = "696972039301"
    nrg_stage                   = "225754802699"
    nrg_datalake_prod           = "558224281434"
    nrg_ccr_dev                 = "631825484016"
    nrg_ccr_stage               = "013386291780"
    nrg_ccr_prod                = "816353946394"
    nrg_sandbox                 = "584304440172"
    nrg_shared_tooling_dev      = "683617076577"
    nrg_shared_tooling_prod     = "093085101558"
    reliant_dev                 = "238455410366"
    reliant_prelive             = "906035210033"
    reliant_prod                = "712690437286"
    reliant_sandbox             = "750089980934"
    reliant_stage               = "954395512151"
    dptx_dev                    = "339713022096"
    dptx_stage                  = "590184045627"
    dptx_prelive                = "590183696527"
    dptx_prod                   = "058264450259"
    de_canada_dev               = "193241385549"
    de_canada_stage             = "988316026609"
    de_canada_prelive           = "576696469393"
    de_canada_prod              = "512713925502"
    nrg_ccr_dev                 = "631825484016"
    nrg_ccr_stage               = "013386291780"
    nrg_ccr_prod                = "816353946394"
    nrg_shared_tooling_dev      = "683617076577"
    nrg_shared_tooling_prod     = "093085101558"
    gme_dev                     = "265357431303"
    gme_stage                   = "520547606145"
    gme_prelive                 = "627895539472"
    gme_prod                    = "378089717335"
    de_dev                      = "555145400920"
    de_stage                    = "262262043861"
    de_prelive                  = "834019731457"
    de_prod                     = "623893955691"
    nrg_pci_dev                 = "132995725112"
    nrg_pci_stage               = "014981965549"
    nrg_pci_prelive             = "273221498527"
    nrg_pci_prod                = "523045131764"
    nrg_digital_marketing_stage = "863429051581"
    nrg_digital_marketing_prod  = "298483610099"

  }

  aws_region = "us-east-1"

  # CCoE Naming Standards
  ccoe_naming_standards = {
    site           = "awu1"
    cloud_provider = "aw"
  }

  # CCoE Mandatory Tags
  ccoe_mandatory_tags = {
    OWBusinessApplication = "nrg-ccoe"
    OWCostCenter          = "275374"
    OWCompanyCode         = "6"
    OWRegion              = local.aws_region
    OWEnvironment         = local.environment
  }

  # Insert Terraform metadata tags to better track resources managed by Terraform.
  terraform_tags = {
    TerraformWorkspace = terraform.workspace
  }

  project_tags = {
    Application = "${local.brand}-${local.project}"
    Environment = title(local.environment)
    Account     = replace(local.account, "_", "-")
    ManagedBy   = "Terraform"
    ADOProject  = "Cloud Architecture Platform"
    Repository  = "nrg-aws-infra"
  }

  # Placeholder for future tags
  audit_tags = {
    Compliance = "N/A"
  }

  # Merge tag maps into common_tags used on all resources
  common_tags = merge(local.terraform_tags, local.project_tags, local.audit_tags, local.ccoe_mandatory_tags)

  # Used in tagging resourcse
  common_name_prefix = "${local.company}-${local.brand}-${local.project}-${local.environment}"

  environment = "prod"

  company = "nrg"
  brand   = "nrg"
  project = "ssl-certs"
  account = "shared_network"

  nrg_network_cidr = "10.0.0.0/8"

  # Config values for NRG Default KMS Key Attributes
  nrg_default_kms = {
    key_usage                = "ENCRYPT_DECRYPT"
    customer_master_key_spec = "SYMMETRIC_DEFAULT"
    deletion_window_in_days  = 30
    is_enabled               = true
    enable_key_rotation      = true
  }

  # Settings used to define custom IAM policies for application specific service accounts

  # Used in Cross-Account-Role module
  policy_type = "Service"

  kms_full_access = [
    "kms:*"
  ]

  kms_actions = [
    "kms:Describe*",
    "kms:GenerateDataKey",
    "kms:Decrypt"
  ]

ssl_certs = {
        ### DEV CERTS ###
        dptx_dev = {
          host_aws_account_id = local.aws_account_id.dptx_dev
          host_aws_account_tfc_principals = ["arn:aws:sts::${local.aws_account_id.dptx_dev}:assumed-role/${data.terraform_remote_state.terraform_cloud_user_workspace.outputs.terraform_TFC_dev_role_name}/${data.terraform_remote_state.terraform_cloud_user_workspace.outputs.terraform_cloud_user_name_dev}", "arn:aws:sts::${local.aws_account_id.dptx_dev}:assumed-role/${data.terraform_remote_state.terraform_cloud_user_workspace.outputs.terraform_TFC_dev_role_name}/${data.terraform_remote_state.terraform_cloud_user_workspace.outputs.terraform_cloud_user_name}"]
          cert_fqdns = ["dev-api-oe.discountpowertx.com",
                        "dev-api-oam.discountpowertx.com",
                        "dev-oam.discountpowertx.com",
                        "dev-signup.discountpowertx.com",
                        "dev-shop.discountpowertx.com"
                       ]
        },
        reliant_dev = {
          host_aws_account_id = local.aws_account_id.reliant_dev
          host_aws_account_tfc_principals = ["arn:aws:sts::${local.aws_account_id.reliant_dev}:assumed-role/${data.terraform_remote_state.terraform_cloud_user_workspace.outputs.terraform_cloud_user_role_name}/${data.terraform_remote_state.terraform_cloud_user_workspace.outputs.terraform_cloud_user_name}"]
          cert_fqdns = ["dev-api-oam.reliant.com",
                        "dev-api.reliant.com",
                        "dev-oam.reliant.com",
                        "dev-signup.reliant.com"                     
                      ]
        },    
        ### STAGE CERTS ###
        dptx_stage = {
          host_aws_account_id = local.aws_account_id.dptx_stage
          host_aws_account_tfc_principals = ["arn:aws:sts::${local.aws_account_id.dptx_stage}:assumed-role/${data.terraform_remote_state.terraform_cloud_user_workspace.outputs.terraform_TFC_stage_role_name}/${data.terraform_remote_state.terraform_cloud_user_workspace.outputs.terraform_cloud_user_name}"]
          cert_fqdns = ["stg-api-oe.discountpowertx.com",
                        "stg-api-oam.discountpowertx.com",
                        "stg-oam.discountpowertx.com",
                        "stg-signup.discountpowertx.com",
                        "stg-shop.discountpowertx.com"
                       ]     
        },
        reliant_stage = {
          host_aws_account_id = local.aws_account_id.reliant_stage
          host_aws_account_tfc_principals = ["arn:aws:sts::${local.aws_account_id.reliant_stage}:assumed-role/${data.terraform_remote_state.terraform_cloud_user_workspace.outputs.terraform_TFC_role_name}/${data.terraform_remote_state.terraform_cloud_user_workspace.outputs.terraform_cloud_user_name}"]
          cert_fqdns = ["stg-api-oam.reliant.com",
                        "stg-api.reliant.com",
                        "stg-oam.reliant.com",
                        "stg-signup.reliant.com"
                       ]            
        },
        ### Storybook STAGE CERTS ###
        nrg_digital_marketing_stage = {
          host_aws_account_id = local.aws_account_id.nrg_digital_marketing_stage
          host_aws_account_tfc_principals = ["arn:aws:sts::${local.aws_account_id.nrg_digital_marketing_stage}:assumed-role/${data.terraform_remote_state.terraform_cloud_user_workspace.outputs.terraform_TFC_stage_role_name}/${data.terraform_remote_state.terraform_cloud_user_workspace.outputs.terraform_cloud_user_name}"]
          cert_fqdns = ["stg-leads.nrg.com",
                        "stg-wheelock.nrg.com"                     
                       ]
        }, 
        ### PRELIVE CERTS ###
        dptx_prelive = {
          host_aws_account_id = local.aws_account_id.dptx_prelive
          host_aws_account_tfc_principals = ["arn:aws:sts::${local.aws_account_id.dptx_prelive}:assumed-role/${data.terraform_remote_state.terraform_cloud_user_workspace.outputs.terraform_TFC_prelive_role_name}/${data.terraform_remote_state.terraform_cloud_user_workspace.outputs.terraform_cloud_user_name}"]
          cert_fqdns = ["prelive-api-oe.discountpowertx.com",
                        "prelive-api-oam.discountpowertx.com",
                        "prelive-oam.discountpowertx.com",
                        "prelive-signup.discountpowertx.com",
                        "prelive-shop.discountpowertx.com"
                      ]                  
        },
        reliant_prelive = {
          host_aws_account_id = local.aws_account_id.reliant_prelive
          host_aws_account_tfc_principals = ["arn:aws:sts::${local.aws_account_id.reliant_prelive}:assumed-role/${data.terraform_remote_state.terraform_cloud_user_workspace.outputs.terraform_cloud_user_role_name}/${data.terraform_remote_state.terraform_cloud_user_workspace.outputs.terraform_cloud_user_name}"]
          cert_fqdns = ["prelive-api-oam.reliant.com",
                        "prelive-api.reliant.com",
                        "prelive-oam.reliant.com",
                        "prelive-signup.reliant.com"
                       ]              
        }, 
        dptx_prod = {
          host_aws_account_id = local.aws_account_id.dptx_prod
          host_aws_account_tfc_principals = ["arn:aws:sts::${local.aws_account_id.dptx_prod}:assumed-role/${data.terraform_remote_state.terraform_cloud_user_workspace.outputs.terraform_TFC_prod_role_name}/${data.terraform_remote_state.terraform_cloud_user_workspace.outputs.terraform_cloud_user_name}"]
          cert_fqdns = ["api-oe.discountpowertx.com",
                        "api-oam.discountpowertx.com",
                        "oam.discountpowertx.com",
                        "signup.discountpowertx.com",
                        "shop.discountpowertx.com"
                       ]
        },
        reliant_prod = {
          host_aws_account_id = local.aws_account_id.reliant_prod
          host_aws_account_tfc_principals = ["arn:aws:sts::${local.aws_account_id.reliant_prod}:assumed-role/${data.terraform_remote_state.terraform_cloud_user_workspace.outputs.terraform_cloud_user_role_name}/${data.terraform_remote_state.terraform_cloud_user_workspace.outputs.terraform_cloud_user_name}"]
          cert_fqdns = ["api-oam.reliant.com",
                        "api.reliant.com",
                        "oam.reliant.com",
                        "signup.reliant.com"
                       ]              
        },
        ### Storybook Prod CERTS ###
        nrg_digital_marketing_prod = {
          host_aws_account_id = local.aws_account_id.nrg_digital_marketing_prod
          host_aws_account_tfc_principals = ["arn:aws:sts::${local.aws_account_id.nrg_digital_marketing_prod}:assumed-role/${data.terraform_remote_state.terraform_cloud_user_workspace.outputs.terraform_TFC_prod_role_name}/${data.terraform_remote_state.terraform_cloud_user_workspace.outputs.terraform_cloud_user_name_prod}"]
          cert_fqdns = ["leads.nrg.com",
                        "wheelock.nrg.com"
                       ]
        }
  }
}
