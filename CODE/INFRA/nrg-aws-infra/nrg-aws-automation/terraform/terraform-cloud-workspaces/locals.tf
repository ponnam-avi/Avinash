locals {
  terraform_organization        = "nrg-digital"
  softserve_golden_image        = "digital-it-apps/cloud-iac-it-project/_git/terraform-packer-ado-agent"
  terraform_softserve_repo      = "digital-it-apps/cloud-iac-it-project/_git/terraform-aws-tagging-summary"
  terraform_core_repo           = "digital-it-apps/cloud-iac-it-project/_git/core-aws-infra"
  terraform_linux_repo          = "digital-it-apps/cloud-iac-it-project/_git/core-unix-infra"
  terraform_shared_tooling_repo = "digital-it-apps/cloud-iac-it-project/_git/shared-tooling-aws-infra"
  terraform_repo                = "digital-it-apps/Digital-IT-Projects/_git/nrg-aws-infra"
  northeast_it_repo             = "digital-it-apps/Northeast%20IT/_git/ner-aws-app-infra"
  datalake_eda_repo             = "digital-it-apps/Enterprise%20Data%20And%20Analytics/_git/eda-aws-infra"
  centrica_ccoe_repo            = "CentricaEngineeringServicesNA/Cloud_Center_of_Excellence/_git/Cloud_Center_of_Excellence"
  standard_terraform_version    = "1.0.7"

  aws_credentials = {
    access_key_id     = var.aws_access_key_id
    secret_access_key = var.aws_secret_access_key
  }
  aws_credentials_dev = {
    access_key_id     = var.aws_access_key_id_dev
    secret_access_key = var.aws_secret_access_key_dev
  }
  aws_credentials_stage = {
    access_key_id     = var.aws_access_key_id_stage
    secret_access_key = var.aws_secret_access_key_stage
  }

  aws_credentials_prelive = {
    access_key_id     = var.aws_access_key_id_prelive
    secret_access_key = var.aws_secret_access_key_prelive
  }
  aws_credentials_prod = {
    access_key_id     = var.aws_access_key_id_prod
    secret_access_key = var.aws_secret_access_key_prod
  }

  vcs_oath_token_id = "ot-2rNduehXxRbAz7ch" #"ot-RF3P2ARWw9MAV2KW"


  aws_account_id = {
    master                = "064447660393"
    audit                 = "769962010353"
    log_archive           = "095335634914"
    identity              = "554569679915"
    shared_network        = "957172867324"
    cni_dev               = "304290274547"
    cni_prod              = "093770558507"
    cni_stage             = "800960598020"
    ee_dev                = "516766560851"
    ee_prod               = "256785994672"
    ee_stage              = "193192731455"
#     gmd_dev               = "334511024431"
    nei_dev               = "869161966180"
    nei_prod              = "668134750218"
    nei_sandbox           = "626528079077"
    nei_stage             = "630148108362"
    nrg_ccoe_governance   = "270022030881"
    nrg_dev               = "637526694717"
    nrg_prod              = "696972039301"
    nrg_sandbox           = "584304440172"
    nrg_stage             = "225754802699"
    nrg_datalake_dev      = "125501863445"
    nrg_datalake_prod     = "558224281434"
    nrg_datalake_sandbox  = "688747297709"
    nrg_datalake_stage    = "330491591159"
    nrg_pci_prod          = "523045131764"
    reliant_dev           = "238455410366"
    reliant_prelive       = "906035210033"
    reliant_prod          = "712690437286"
    reliant_sandbox       = "750089980934"
    reliant_stage         = "954395512151"
    nrg_virtualdesktop_dr = "787205648225"
    nrg_sap_finance       = "626199284241"
    ne_retail_dev           = "389410116134"
    ne_retail_stage         = "709159888633"
    ne_retail_prod          = "115460861271"
    nrg_dehq_dev            = "883240998200"
    nrg_dehq_stage          = "130766781326"
    nrg_dehq_prod           = "746885600131"
    nrg_archive             = "491492812201"
    nrg_shared_infra_dev    = "411441956033"
    nrg_shared_infra_prod   = "883476370907"
    nrg_core_identity       = "516897679176"
    homeprotection_dev      = "490244157609"
    homeprotection_stage    = "729259867350"
    homeprotection_prod     = "484809419074"
    de_canada_dev           = "193241385549"
    de_canada_stage         = "988316026609"
    de_canada_prelive       = "576696469393"
    de_canada_prod          = "512713925502"
    nrg_ccr_dev             = "631825484016"
    nrg_ccr_stage           = "013386291780"
    nrg_ccr_prod            = "816353946394"
    nrg_shared_tooling_dev  = "683617076577"
    nrg_shared_tooling_prod = "093085101558"
    gme_dev                 = "265357431303"
    gme_stage               = "520547606145"
    gme_prelive             = "627895539472"
    gme_prod                = "378089717335"
  }

  # Map of terraform versions to by workspace to support Terraform upgrade
  terraform_version = {
    aws_service_accounts                 = "1.0.7"
    aws_sso                              = "1.0.7"
    cni_businessapi_dev                  = "1.0.7"
    cni_businessapi_prod                 = "1.0.7"
    cni_businessapi_stage                = "1.0.7"
    ee_compareplans_dev                  = "1.0.7"
    ee_compareplans_prod                 = "1.0.7"
    ee_compareplans_stage                = "1.0.7"
#     gmd_retailchoice_dev                 = "1.0.7"
    infrastructure_cni_dev               = "1.0.7"
    infrastructure_cni_prod              = "1.0.7"
    infrastructure_cni_stage             = "1.0.7"
    infrastructure_ee_dev                = "1.0.7"
    infrastructure_ee_prod               = "1.0.7"
    infrastructure_ee_stage              = "1.0.7"
#     infrastructure_gmd_dev               = "1.0.7"
    infrastructure_nei_dev               = "0.13.6"
    infrastructure_nei_prod              = "0.13.6"
    infrastructure_nei_sandbox           = "0.15.5"
    infrastructure_nei_stage             = "0.13.6"
    infrastructure_nrg_datalake_dev      = "0.13.6"
    infrastructure_nrg_datalake_prod     = "0.14.8"
    infrastructure_nrg_datalake_sandbox  = "1.0.7"
    infrastructure_nrg_datalake_stage    = "0.14.8"
    infrastructure_nrg_dev               = "1.0.7"
    infrastructure_nrg_pci_prod          = "1.0.7"
    infrastructure_nrg_prod              = "1.0.7"
    infrastructure_nrg_sandbox           = "1.0.7"
    infrastructure_nrg_sap_finance       = "1.0.7"
    infrastructure_nrg_stage             = "1.0.7"
    infrastructure_nrg_virtualdesktop_dr = "1.0.7"
    infrastructure_reliant_dev           = "0.14.8"
    infrastructure_reliant_prelive       = "1.0.7"
    infrastructure_reliant_prod          = "1.0.7"
    infrastructure_reliant_sandbox       = "0.14.8"
    infrastructure_reliant_stage         = "1.0.7"
    #    infrastructure_nrg_janis_dev           = "1.0.7"
    nei_simplysmart_dev                 = "0.13.6"
    nei_simplysmart_prod                = "0.13.6"
    nei_simplysmart_stage               = "0.13.6"
    nrg_aem_dev                         = "1.0.7"
    nrg_aws_datalake_poc                = "1.0.7"
    nrg_ccoe_governance                 = "1.1.5"
    nrg_databricks_dev                  = "1.0.7"
    nrg_databricks_poc                  = "0.14.8"
    nrg_databricks_prod                 = "1.0.7"
    nrg_databricks_stage                = "1.0.7"
    nrg_databricks_sandbox              = "1.0.7"
    nrg_datalake_data_marketplace_dev   = "1.0.7"
    nrg_datalake_data_marketplace_poc   = "1.0.7"
    nrg_datalake_data_marketplace_prod  = "1.0.7"
    nrg_datalake_data_marketplace_stage = "1.0.7"
    nrg_datalake_dev                    = "1.0.7"
    nrg_datalake_prod                   = "1.0.7"
    nrg_datalake_sandbox                = "1.0.7"
    nrg_datalake_stage                  = "1.0.7"
    nrg_genesys_purecloud_integration   = "1.0.7"
    nrg_sap_finance                     = "1.0.7"
    nrg_shared_network                  = "1.0.7"
    nrg_shared_ssl_certs                = "1.0.7"
    nrg_shared_wintel                   = "1.0.7"
    nrg_sitecore_dev                    = "1.0.7"
    nrg_sitecore_prod                   = "1.0.7"
    nrg_sitecore_sandbox                = "1.0.7"
    nrg_sitecore_stage                  = "1.0.7"
    nrg_virtualdesktop_dr               = "1.0.7"
    nrg_weekly_summary_email_dev        = "1.0.7"
    nrg_weekly_summary_email_stage      = "1.0.7"
    nrg_weekly_summary_email_prod       = "1.0.7"
    reliant_online_enrollment_dev       = "1.0.7"
    reliant_online_enrollment_prelive   = "1.0.7"
    reliant_online_enrollment_prod      = "1.0.7"
    reliant_online_enrollment_stage     = "1.0.7"
    #    nrg_janis_dev                          = "1.0.7"
    infrastructure_ne_retail_dev           = "1.0.7"
    infrastructure_ne_retail_stage         = "1.0.7"
    infrastructure_ne_retail_prod          = "1.0.7"
    ne_retail_dev                          = "1.2.4"
    ne_retail_stage                        = "1.2.4"
    ne_retail_prod                         = "1.2.4"
    infrastructure_nrg_dehq_dev            = "1.1.5"
    infrastructure_nrg_dehq_stage          = "1.1.5"
    infrastructure_nrg_dehq_prod           = "1.1.5"
    nrg_dehq_dev                           = "1.1.5"
    nrg_dehq_stage                         = "1.1.5"
    nrg_dehq_prod                          = "1.1.5"
    infrastructure_nrg_archive             = "1.1.5"
    infrastructure_nrg_shared_infra_dev    = "1.2.3"
    infrastructure_nrg_shared_infra_prod   = "1.2.3"
    nrg_archive                            = "1.1.7"
    nrg_shared_infra_dev                   = "1.2.3"
    nrg_shared_infra_prod                  = "1.2.3"
    nrg_server_infra_non_prod              = "1.2.3"
    nrg-server-infra-prod                  = "1.2.3"
    terraform_sentinel_policy_set          = "1.1.5"
    nrg_core_identity                      = "1.1.5"
    infrastructure_nrg_core_identity       = "1.1.5"
    infrastructure_homeprotection_dev      = "1.2.3"
    infrastructure_homeprotection_stage    = "1.2.3"
    infrastructure_homeprotection_prod     = "1.2.3"
    nrgp_hpwl_dev                          = "1.2.3"
    nrgp_hpwl_stage                        = "1.2.3"
    nrgp_hpwl_prod                         = "1.2.3"
    infrastructure_cirro_dev               = "1.2.3"
    infrastructure_cirro_stage             = "1.2.3"
    infrastructure_cirro_prod              = "1.2.3"
    cirro_dev                              = "1.2.3"
    cirro_stage                            = "1.2.3"
    cirro_prod                             = "1.2.3"
    infrastructure_nrg_terraform_dev       = "1.2.3"
    infrastructure_nrg_terraform_stage     = "1.2.3"
    de_canada_dev                          = "1.2.3"
    de_canada_stage                        = "1.2.3"
    de_canada_prelive                      = "1.2.3"
    de_canada_prod                         = "1.2.3"
    infrastructure_de_canada_dev           = "1.2.3"
    infrastructure_de_canada_stage         = "1.2.3"
    infrastructure_de_canada_prelive       = "1.2.3"
    infrastructure_de_canada_prod          = "1.2.3"
    nrg_shared_network_env                 = "1.0.7"
    nrg_api_dev                            = "1.0.7"
    nrg_api_prod                           = "1.0.7"
    nrg_api_stage                          = "1.0.7"
    infrastructure_cloudops_testing        = "1.2.3"
    nrg_ccoe_sandbox                       = "1.2.3"
    nrg_aem_sandbox                        = "1.2.3",
    nrg_aem_dev                            = "1.2.3",
    nrg_aem_stage                          = "1.2.3",
    nrg_aem_prod                           = "1.2.3",
    infrastructure_nrg_ccr_dev             = "1.2.3"
    infrastructure_nrg_ccr_stage           = "1.2.3"
    infrastructure_nrg_ccr_prod            = "1.2.3"
    nrg_ccr_dev                            = "1.2.3"
    nrg_ccr_stage                          = "1.2.3"
    nrg_ccr_prod                           = "1.2.3"
    infrastructure_nrg_shared_tooling_dev  = "1.2.3"
    infrastructure_nrg_shared_tooling_prod = "1.2.3"
    nrg_shared_tooling_dev                 = "1.2.3"
    nrg_shared_tooling_prod                = "1.2.3"
    infrastructure_gme_dev                 = "1.4.2"
    infrastructure_gme_stage               = "1.4.2"
    infrastructure_gme_prelive             = "1.4.2"
    infrastructure_gme_prod                = "1.4.2"
    gme_dev                                = "1.4.2"
    gme_stage                              = "1.4.2"
    gme_prelive                            = "1.4.2"
    gme_prod                               = "1.4.2"
  }

  terraform_tags = {
    aws_service_accounts                 = ["ou:core", "env:prod"]
    aws_sso                              = ["ou:core", "env:prod"]
    cni_businessapi_dev                  = ["ou:digital", "env:dev"]
    cni_businessapi_prod                 = ["ou:digital", "env:prod"]
    cni_businessapi_stage                = ["ou:digital", "env:stage"]
    ee_compareplans_dev                  = ["ou:digital", "env:dev"]
    ee_compareplans_prod                 = ["ou:digital", "env:prod"]
    ee_compareplans_stage                = ["ou:digital", "env:stage"]
#     gmd_retailchoice_dev                 = ["ou:digital", "env:dev"]
    infrastructure_cni_dev               = ["ou:digital", "env:dev", "svc:infra"]
    infrastructure_cni_prod              = ["ou:digital", "env:prod", "svc:infra"]
    infrastructure_cni_stage             = ["ou:digital", "env:stage", "svc:infra"]
    infrastructure_ee_dev                = ["ou:digital", "env:dev", "svc:infra"]
    infrastructure_ee_prod               = ["ou:digital", "env:prod", "svc:infra"]
    infrastructure_ee_stage              = ["ou:digital", "env:stage", "svc:infra"]
#     infrastructure_gmd_dev               = ["ou:digital", "env:dev", "svc:infra"]
    infrastructure_nei_dev               = ["ou:digital", "env:dev", "svc:infra"]
    infrastructure_nei_prod              = ["ou:digital", "env:prod", "svc:infra"]
    infrastructure_nei_sandbox           = ["ou:digital", "env:sandbox", "svc:infra"]
    infrastructure_nei_stage             = ["ou:digital", "env:stage", "svc:infra"]
    infrastructure_nrg_datalake_dev      = ["ou:data", "env:dev", "svc:infra"]
    infrastructure_nrg_datalake_prod     = ["ou:data", "env:prod", "svc:infra"]
    infrastructure_nrg_datalake_sandbox  = ["ou:data", "env:sandbox", "svc:infra"]
    infrastructure_nrg_datalake_stage    = ["ou:data", "env:stage", "svc:infra"]
    infrastructure_nrg_dev               = ["ou:digital", "env:dev", "svc:infra"]
    infrastructure_nrg_pci_prod          = ["ou:digital", "env:prod"]
    infrastructure_nrg_prod              = ["ou:digital", "env:prod", "svc:infra"]
    infrastructure_nrg_sandbox           = ["ou:digital", "env:sandbox", "svc:infra"]
    infrastructure_nrg_sap_finance       = ["ou:sap", "env:prod", "svc:infra"]
    infrastructure_nrg_stage             = ["ou:digital", "env:stage", "svc:infra"]
    infrastructure_nrg_virtualdesktop_dr = ["ou:infra", "env:prod", "svc:infra"]
    infrastructure_reliant_dev           = ["ou:digital", "env:dev", "svc:infra"]
    infrastructure_reliant_prelive       = ["ou:digital", "env:prelive", "svc:infra"]
    infrastructure_reliant_prod          = ["ou:digital", "env:prod", "svc:infra"]
    infrastructure_reliant_sandbox       = ["ou:digital", "env:sandbox", "svc:infra"]
    infrastructure_reliant_stage         = ["ou:digital", "env:stage", "svc:infra"]
    #    infrastructure_nrg_janis_dev           = ["ou:natgas", "env:dev", "svc:infra"]
    nei_simplysmart_dev                 = ["ou:digital", "env:dev"]
    nei_simplysmart_prod                = ["ou:digital", "env:prod"]
    nei_simplysmart_stage               = ["ou:digital", "env:stage"]
    nrg_aem_dev                         = ["ou:digital", "env:dev"]
    nrg_aws_datalake_poc                = ["ou:data", "env:poc"]
    nrg_ccoe_governance                 = ["ou:core", "env:prod"]
    nrg_databricks_dev                  = ["ou:data", "env:dev", "svc:databricks"]
    nrg_databricks_poc                  = ["ou:data", "env:poc", "svc:databricks"]
    nrg_databricks_prod                 = ["ou:data", "env:prod", "svc:databricks"]
    nrg_databricks_stage                = ["ou:data", "env:stage", "svc:databricks"]
    nrg_databricks_sandbox              = ["ou:data", "env:sandbox", "svc:databricks"]
    nrg_datalake_data_marketplace_dev   = ["ou:data", "env:dev", "svc:datalake"]
    nrg_datalake_data_marketplace_poc   = ["ou:data", "env:poc", "svc:datalake"]
    nrg_datalake_data_marketplace_prod  = ["ou:data", "env:prod", "svc:datalake"]
    nrg_datalake_data_marketplace_stage = ["ou:data", "env:stage", "svc:datalake"]
    nrg_datalake_dev                    = ["ou:data", "env:dev", "svc:datalake"]
    nrg_datalake_prod                   = ["ou:data", "env:prod", "svc:datalake"]
    nrg_datalake_sandbox                = ["ou:data", "env:sandbox", "svc:datalake"]
    nrg_datalake_stage                  = ["ou:data", "env:stage", "svc:datalake"]
    nrg_genesys_purecloud_integration   = ["ou:digital", "env:prod"]
    nrg_sap_finance                     = ["ou:sap", "env:prod"]
    nrg_shared_network                  = ["ou:core", "env:prod"]
    nrg_shared_network_env              = ["ou:core", "env:prod"]
    nrg_shared_ssl_certs                = ["ou:core", "env:prod"]
    nrg_shared_wintel                   = ["ou:core", "env:prod"]
    nrg_sitecore_dev                    = ["ou:digital", "env:dev"]
    nrg_sitecore_prod                   = ["ou:digital", "env:prod"]
    nrg_sitecore_sandbox                = ["ou:digital", "env:sandbox"]
    nrg_sitecore_stage                  = ["ou:digital", "env:stage"]
    nrg_virtualdesktop_dr               = ["ou:infra", "env:prod", ]
    nrg_weekly_summary_email_dev        = ["ou:digital", "env:dev"]
    nrg_weekly_summary_email_stage      = ["ou:digital", "env:stage"]
    nrg_weekly_summary_email_prod       = ["ou:digital", "env:prod"]
    reliant_online_enrollment_dev       = ["ou:digital", "env:dev"]
    reliant_online_enrollment_prelive   = ["ou:digital", "env:prelive"]
    reliant_online_enrollment_prod      = ["ou:digital", "env:prod"]
    reliant_online_enrollment_stage     = ["ou:digital", "env:stage"]
    #    nrg_janis_dev                          = ["ou:natgas", "env:dev", "svc:janis"]
    infrastructure_ne_retail_dev           = ["ou:neretail", "env:dev", "svc:infra"]
    infrastructure_ne_retail_stage         = ["ou:neretail", "env:stage", "svc:infra"]
    infrastructure_ne_retail_prod          = ["ou:neretail", "env:prod", "svc:infra"]
    ne_retail_dev                          = ["ou:neretail", "env:dev"]
    ne_retail_stage                        = ["ou:neretail", "env:stage"]
    ne_retail_prod                         = ["ou:neretail", "env:prod"]
    infrastructure_nrg_dehq_dev            = ["ou:dehq", "env:dev", "svc:infra"]
    infrastructure_nrg_dehq_stage          = ["ou:dehq", "env:stage", "svc:infra"]
    infrastructure_nrg_dehq_prod           = ["ou:dehq", "env:prod", "svc:infra"]
    nrg_dehq_dev                           = ["ou:dehq", "env:dev"]
    nrg_dehq_stage                         = ["ou:dehq", "env:stage"]
    nrg_dehq_prod                          = ["ou:dehq", "env:prod"]
    infrastructure_nrg_archive             = ["ou:infra", "env:prod"]
    infrastructure_nrg_shared_infra_dev    = ["ou:infra", "env:dev"]
    infrastructure_nrg_shared_infra_prod   = ["ou:infra", "env:prod"]
    nrg_archive                            = ["ou:infra", "env:prod"]
    nrg_shared_infra_dev                   = ["ou:infra", "env:dev"]
    nrg_shared_infra_prod                  = ["ou:infra", "env:prod"]
    nrg_server_infra_non_prod              = ["ou:infra", "env:dev"]
    nrg-server-infra-prod                  = ["ou:infra", "env:prod"]
    nrg_core_identity                      = ["ou:core", "env:prod"]
    infrastructure_nrg_core_identity       = ["ou:core", "env:prod"]
    terraform_sentinel_policy_set          = ["ou:infra", "env:prod"]
    infrastructure_homeprotection_dev      = ["ou:digital", "env:dev", "svc:infra"]
    infrastructure_homeprotection_stage    = ["ou:digital", "env:stage", "svc:infra"]
    infrastructure_homeprotection_prod     = ["ou:digital", "env:prod", "svc:infra"]
    nrgp_hpwl_dev                          = ["ou:digital", "env:dev"]
    nrgp_hpwl_stage                        = ["ou:digital", "env:stage"]
    nrgp_hpwl_prod                         = ["ou:digital", "env:prod"]
    nrgp_gz_prod                           = ["ou:digital", "project:gz", "ac:484809419074"]
    infrastructure_cirro_dev               = ["ou:digital", "env:dev", "svc:infra"]
    infrastructure_cirro_stage             = ["ou:digital", "env:stage", "svc:infra"]
    infrastructure_cirro_prod              = ["ou:digital", "env:prod", "svc:infra"]
    cirro_dev                              = ["ou:digital", "env:dev"]
    cirro_stage                            = ["ou:digital", "env:stage"]
    cirro_prod                             = ["ou:digital", "env:prod"]
    infrastructure_nrg_terraform_dev       = ["ou:digital", "env:dev", "svc:infra"]
    infrastructure_nrg_terraform_stage     = ["ou:digital", "env:stage", "svc:infra"]
    infrastructure_de_canada_dev           = ["ou:digital", "env:dev", "svc:infra"]
    infrastructure_de_canada_stage         = ["ou:digital", "env:stage", "svc:infra"]
    infrastructure_de_canada_prelive       = ["ou:digital", "env:prelice", "svc:infra"]
    infrastructure_de_canada_prod          = ["ou:digital", "env:prod", "svc:infra"]
    de_canada_dev                          = ["ou:digital", "env:dev"]
    de_canada_stage                        = ["ou:digital", "env:stage"]
    de_canada_prelive                      = ["ou:digital", "env:prelive"]
    de_canada_prod                         = ["ou:digital", "env:prod"]
    nrg_api_dev                            = ["ou:digital", "env:dev"]
    nrg_api_prod                           = ["ou:digital", "env:prod"]
    nrg_api_stage                          = ["ou:digital", "env:stage"]
    infrastructure_cloudops_testing        = ["ou:digital", "env:stage", "svc:infra"]
    nrg_ccoe_sandbox                       = ["ou:core", "env:sandbox"]
    nrg_aem_sandbox                        = ["ou:digital", "env:sandbox"]
    nrg_aem_dev                            = ["ou:digital", "env:dev"]
    nrg_aem_stage                          = ["ou:digital", "env:stage"]
    nrg_aem_prod                           = ["ou:digital", "env:prod"]
    infrastructure_nrg_ccr_dev             = ["ou:digital", "env:dev", "svc:infra"]
    infrastructure_nrg_ccr_stage           = ["ou:digital", "env:stage", "svc:infra"]
    infrastructure_nrg_ccr_prod            = ["ou:digital", "env:prod", "svc:infra"]
    nrg_ccr_dev                            = ["ou:digital", "env:dev"]
    nrg_ccr_stage                          = ["ou:digital", "env:stage"]
    nrg_ccr_prod                           = ["ou:digital", "env:prod"]
    infrastructure_nrg_shared_tooling_dev  = ["ou:shared", "env:dev", "svc:infra"]
    infrastructure_nrg_shared_tooling_prod = ["ou:shared", "env:prod", "svc:infra"]
    nrg_shared_tooling_dev                 = ["ou:shared", "env:dev"]
    nrg_shared_tooling_prod                = ["ou:shared", "env:prod"]
    infrastructure_gme_dev                 = ["ou:digital", "env:dev", "svc:infra"]
    infrastructure_gme_stage               = ["ou:digital", "env:stage", "svc:infra"]
    infrastructure_gme_prelive             = ["ou:digital", "env:prelice", "svc:infra"]
    infrastructure_gme_prod                = ["ou:digital", "env:prod", "svc:infra"]
    gme_dev                                = ["ou:digital", "env:dev"]
    gme_stage                              = ["ou:digital", "env:stage"]
    gme_prelive                            = ["ou:digital", "env:prelive"]
    gme_prod                               = ["ou:digital", "env:prod"]
    nrg_digital_api_prelive                = ["ou:digital", "ac:834019731457"]
    
                       
  }

  terraform_teams = [
    "ccoe-engineer",
    "digital-admins",
    "digital-readers",
    "digital-writers",
    "datalake-admins",
    "ccoe-admins",
    "terraform-admins",
    "datalake-readers",
    "neretail-admins",
    "neretail-readers",
    "dehq-admins",
    "dehq-readers",
    #   "janis-admins",
    #    "janis-readers",
    "cloudops-admins",
    "infrastructure-admins",
    "deb-digital-admins",
    "business-devops",
    "devops-home-reader",
    "devops-home-admin",
    "softserve-writers"
  ]

  agent_pool_id = "apool-fQjdsM2PaS52DRf9"
  
 ################## Workspace list using module stored locally.########
 ####### This Workspace list was utilised prior to publishing module in private registry
 ##### All new workspaces should be created using the workspace_new list pointing to the module in the private registry
  workspaces = {
        de = {
          workspace_name          = "de",
          terraform_version       = "1.5.2",
          terraform_tags       = ["ou:digital"]
          source_control = {
                repo              = local.terraform_repo
                branch            = "master"
                oauth_token_id    = local.vcs_oath_token_id
                working_directory = "nrg-aws-automation/terraform"
                infra_working_directory = "nrg-aws-automation/terraform/infrastructure"
              }
          aws_account_id_list     = {dev="555145400920", stage="262262043861", prelive="834019731457", prod="623893955691", sandbox=""} 
          aws_credential_list     =  {
                                      dev = {
                                            access_key_id     = local.aws_credentials_dev.access_key_id
                                            secret_access_key = local.aws_credentials_dev.secret_access_key                                    
                                      }
                                      stage = {
                                            access_key_id     = local.aws_credentials_stage.access_key_id
                                            secret_access_key = local.aws_credentials_stage.secret_access_key                                      
                                      }
                                      prelive = {
                                            access_key_id     = local.aws_credentials_prelive.access_key_id
                                            secret_access_key = local.aws_credentials_prelive.secret_access_key                                      
                                      }
                                      prod = {
                                            access_key_id     = local.aws_credentials_prod.access_key_id
                                            secret_access_key = local.aws_credentials_prod.secret_access_key                                      
                                      }
                                      sandbox = {
                                            access_key_id     = "sandbox_access_key"
                                            secret_access_key = "sandbox_secret_key"                                    
                                      }                                  
          }
          admin_team_ids           = [tfe_team.nrg_terraform_teams["digital-writers"].id]
          read_team_ids            = [tfe_team.nrg_terraform_teams["digital-readers"].id]
          infra_admin_team_ids     = [tfe_team.nrg_terraform_teams["ccoe-admins"].id, tfe_team.nrg_terraform_teams["cloudops-admins"].id]
          infra_read_team_ids      = [tfe_team.nrg_terraform_teams["digital-readers"].id, tfe_team.nrg_terraform_teams["digital-writers"].id]
          terraform_infrastructure_tags = ["ou:digital"]
    }
    
    
    

    
////////////////// Workspace Homeprotection Goal zero /////////////////
    homeprotection_nrgp_gz = {
          workspace_name          = "nrgp-gz",
          terraform_version       = "1.5.2",
          terraform_tags       =  local.terraform_tags.nrgp_gz_prod
          source_control = {
                repo              = local.terraform_repo
                branch            = "master"
                oauth_token_id    = local.vcs_oath_token_id
                working_directory = "nrg-aws-automation/terraform"
                infra_working_directory = "nrg-aws-automation/terraform/infrastructure"
              }
          aws_account_id_list     = {dev="", stage="", prelive="", prod="484809419074", sandbox=""} 
          environments            = {dev = false, stage = false, prelive = false, prod = true, sandbox = false}
                                    
          aws_credential_list     =  {
                                      dev = {
                                            access_key_id     = local.aws_credentials_dev.access_key_id
                                            secret_access_key = local.aws_credentials_dev.secret_access_key                                    
                                      }
                                      stage = {
                                            access_key_id     = local.aws_credentials_stage.access_key_id
                                            secret_access_key = local.aws_credentials_stage.secret_access_key                                      
                                      }
                                      prelive = {
                                            access_key_id     = local.aws_credentials_prelive.access_key_id
                                            secret_access_key = local.aws_credentials_prelive.secret_access_key                                      
                                      }
                                      prod = {
                                            access_key_id     = local.aws_credentials_prod.access_key_id
                                            secret_access_key = local.aws_credentials_prod.secret_access_key                                      
                                      }
                                      sandbox = {
                                            access_key_id     = "sandbox_access_key"
                                            secret_access_key = "sandbox_secret_key"                                    
                                      }                                  
          }
          create_infra_workspaces        =  false
          admin_team_ids           = [tfe_team.nrg_terraform_teams["digital-writers"].id]
          plan_team_ids            = [tfe_team.nrg_terraform_teams["ccoe-engineer"].id]
          read_team_ids            = [tfe_team.nrg_terraform_teams["digital-readers"].id]
          #infra_plan_team_ids      = [tfe_team.nrg_terraform_teams["ccoe-engineer"].id]
          #infra_admin_team_ids     = [tfe_team.nrg_terraform_teams["ccoe-admins"].id, tfe_team.nrg_terraform_teams["cloudops-admins"].id]
          #infra_read_team_ids      = [tfe_team.nrg_terraform_teams["digital-readers"].id, tfe_team.nrg_terraform_teams["digital-writers"].id]
          #terraform_infrastructure_tags = ["ou:digital"]
    }
   
 }

############################# New workspace list utulising module stored in private registry
################3 All new workspaces should be created in this list##################
 workspaces_new ={
      ############### Workspace reliant account nrg-prelive
  nrg_prelive = {
          workspace_name          = "nrg",
          terraform_version       = "1.5.2",
          terraform_tags       = ["ou:digital"]
          source_control = {
                repo              = local.terraform_repo
                branch            = "master"
                oauth_token_id    = local.vcs_oath_token_id
                working_directory = "nrg-aws-automation/terraform"
                infra_working_directory = "nrg-aws-automation/terraform/infrastructure"
              }
          aws_account_id_list     = {dev="", stage="", prelive="834019731457", prod="", sandbox=""} 
          environments            = {dev = false, stage = false, prelive = true, prod = false, sandbox = false}
                                    
          aws_credential_list     =  {
                                      dev = {
                                            access_key_id     = local.aws_credentials.access_key_id
                                            secret_access_key = local.aws_credentials.secret_access_key                                    
                                      }
                                      stage = {
                                            access_key_id     = local.aws_credentials.access_key_id
                                            secret_access_key = local.aws_credentials.secret_access_key                                      
                                      }
                                      prelive = {
                                            access_key_id     = local.aws_credentials.access_key_id
                                            secret_access_key = local.aws_credentials.secret_access_key                                      
                                      }
                                      prod = {
                                            access_key_id     = local.aws_credentials.access_key_id
                                            secret_access_key = local.aws_credentials.secret_access_key                                      
                                      }
                                      sandbox = {
                                            access_key_id     = "sandbox_access_key"
                                            secret_access_key = "sandbox_secret_key"                                    
                                      }                                  
          }
          
          admin_team_ids           = [tfe_team.nrg_terraform_teams["digital-writers"].id]
          plan_team_ids            = [tfe_team.nrg_terraform_teams["ccoe-engineer"].id]
          read_team_ids            = [tfe_team.nrg_terraform_teams["digital-readers"].id]
          infra_plan_team_ids      = [tfe_team.nrg_terraform_teams["ccoe-engineer"].id]
          infra_admin_team_ids     = [tfe_team.nrg_terraform_teams["ccoe-admins"].id, tfe_team.nrg_terraform_teams["cloudops-admins"].id]
          infra_read_team_ids      = [tfe_team.nrg_terraform_teams["digital-readers"].id, tfe_team.nrg_terraform_teams["digital-writers"].id]
          terraform_infrastructure_tags = ["ou:digital"]
    }
  

    ############### Non Infra Workspace reliant account nrg-dev; nrg-stage; nrg-prelive; nrg-prod
  nrg_digital_api = {
          workspace_name          = "nrg-digital-apis",
          terraform_version       = "1.5.2",
          terraform_tags       = ["ou:digital"]
          source_control = {
                repo              = local.terraform_repo
                branch            = "master"
                oauth_token_id    = local.vcs_oath_token_id
                working_directory = "nrg-aws-automation/terraform"
                infra_working_directory = "nrg-aws-automation/terraform/infrastructure"
              }
          aws_account_id_list     = {dev="637526694717", stage="225754802699", prelive="834019731457", prod="696972039301", sandbox=""} 
          environments            = {dev = true, stage = true, prelive = true, prod = true, sandbox = false}
          create_infra_workspaces = false                          
          aws_credential_list     =  {
                                      dev = {
                                            access_key_id     = local.aws_credentials.access_key_id
                                            secret_access_key = local.aws_credentials.secret_access_key                                    
                                      }
                                      stage = {
                                            access_key_id     = local.aws_credentials.access_key_id
                                            secret_access_key = local.aws_credentials.secret_access_key                                      
                                      }
                                      prelive = {
                                            access_key_id     = local.aws_credentials.access_key_id
                                            secret_access_key = local.aws_credentials.secret_access_key                                      
                                      }
                                      prod = {
                                            access_key_id     = local.aws_credentials.access_key_id
                                            secret_access_key = local.aws_credentials.secret_access_key                                      
                                      }
                                      sandbox = {
                                            access_key_id     = "sandbox_access_key"
                                            secret_access_key = "sandbox_secret_key"                                    
                                      }                                  
          }
          
          admin_team_ids           = [tfe_team.nrg_terraform_teams["digital-writers"].id]
          plan_team_ids            = [tfe_team.nrg_terraform_teams["ccoe-engineer"].id]
          read_team_ids            = [tfe_team.nrg_terraform_teams["digital-readers"].id]
          #infra_plan_team_ids      = [tfe_team.nrg_terraform_teams["ccoe-engineer"].id]
          #infra_admin_team_ids     = [tfe_team.nrg_terraform_teams["ccoe-admins"].id, tfe_team.nrg_terraform_teams["cloudops-admins"].id]
          #infra_read_team_ids      = [tfe_team.nrg_terraform_teams["digital-readers"].id, tfe_team.nrg_terraform_teams["digital-writers"].id]
          #terraform_infrastructure_tags = ["ou:digital"]
    }

############### Workspace  nrg-datalake-tools-dev/prod
/*
  nrg-datalake-tools = {
          workspace_name          = "nrg-datalake-tools",
          terraform_version       = "1.5.2",
          terraform_tags          = ["ou:data"]
          source_control = {
                repo              = local.terraform_repo
                branch            = "master"
                oauth_token_id    = local.vcs_oath_token_id
                working_directory = "nrg-aws-automation/terraform"
                infra_working_directory = "nrg-aws-automation/terraform/infrastructure"
              }
          aws_account_id_list     = {dev="883342541022", stage="", prelive="", prod="680359174418", sandbox=""} 
          environments            = {dev = true, stage = false, prelive = false, prod = true, sandbox = false}
                                    
          aws_credential_list     =  {
                                      dev = {
                                            access_key_id     = local.aws_credentials_dev.access_key_id
                                            secret_access_key = local.aws_credentials_dev.secret_access_key                                    
                                      }
                                      stage = {
                                            access_key_id     = local.aws_credentials_stage.access_key_id
                                            secret_access_key = local.aws_credentials_stage.secret_access_key                                      
                                      }
                                      prelive = {
                                            access_key_id     = local.aws_credentials_prelive.access_key_id
                                            secret_access_key = local.aws_credentials_prelive.secret_access_key                                      
                                      }
                                      prod = {
                                            access_key_id     = local.aws_credentials_prod.access_key_id
                                            secret_access_key = local.aws_credentials_prod.secret_access_key                                      
                                      }
                                      sandbox = {
                                            access_key_id     = "sandbox_access_key"
                                            secret_access_key = "sandbox_secret_key"                                    
                                      }                                  
          }
          
          admin_team_ids           = [tfe_team.nrg_terraform_teams["datalake-admins"].id]
          plan_team_ids            = [tfe_team.nrg_terraform_teams["ccoe-engineer"].id]
          read_team_ids            = [tfe_team.nrg_terraform_teams["datalake-readers"].id]
          infra_plan_team_ids      = [tfe_team.nrg_terraform_teams["ccoe-engineer"].id]
          infra_admin_team_ids     = [tfe_team.nrg_terraform_teams["ccoe-admins"].id, tfe_team.nrg_terraform_teams["cloudops-admins"].id]
          infra_read_team_ids      = [tfe_team.nrg_terraform_teams["datalake-readers"].id, tfe_team.nrg_terraform_teams["datalake-admins"].id]
          terraform_infrastructure_tags = ["ou:data"]
    }
    */

    ############### Workspace  nrg-datalake-tools-dev/prod pointing to a different repo
  nrg-datalake-tools_non_infra = {
          workspace_name          = "nrg-datalake-tools",
          terraform_version       = "1.5.2",
          terraform_tags          = ["ou:data"]
          source_control = {
                repo              = local.datalake_eda_repo
                branch            = "master"
                oauth_token_id    = local.vcs_oath_token_id
                #working_directory = "nrg-aws-automation/terraform"
                working_directory = "terraform"
                infra_working_directory = "nrg-aws-automation/terraform/infrastructure"
              }
          aws_account_id_list     = {dev="883342541022", stage="", prelive="", prod="680359174418", sandbox=""} 
          environments            = {dev = true, stage = false, prelive = false, prod = true, sandbox = false}
          create_infra_workspaces = false                         
          aws_credential_list     =  {
                                      dev = {
                                            access_key_id     = local.aws_credentials_dev.access_key_id
                                            secret_access_key = local.aws_credentials_dev.secret_access_key                                    
                                      }
                                      stage = {
                                            access_key_id     = local.aws_credentials_stage.access_key_id
                                            secret_access_key = local.aws_credentials_stage.secret_access_key                                      
                                      }
                                      prelive = {
                                            access_key_id     = local.aws_credentials_prelive.access_key_id
                                            secret_access_key = local.aws_credentials_prelive.secret_access_key                                      
                                      }
                                      prod = {
                                            access_key_id     = local.aws_credentials_prod.access_key_id
                                            secret_access_key = local.aws_credentials_prod.secret_access_key                                      
                                      }
                                      sandbox = {
                                            access_key_id     = "sandbox_access_key"
                                            secret_access_key = "sandbox_secret_key"                                    
                                      }                                  
          }
          
          admin_team_ids           = [tfe_team.nrg_terraform_teams["datalake-admins"].id]
          plan_team_ids            = [tfe_team.nrg_terraform_teams["ccoe-engineer"].id]
          read_team_ids            = [tfe_team.nrg_terraform_teams["datalake-readers"].id]
          #infra_plan_team_ids      = [tfe_team.nrg_terraform_teams["ccoe-engineer"].id]
          #infra_admin_team_ids     = [tfe_team.nrg_terraform_teams["ccoe-admins"].id, tfe_team.nrg_terraform_teams["cloudops-admins"].id]
          #infra_read_team_ids      = [tfe_team.nrg_terraform_teams["datalake-readers"].id, tfe_team.nrg_terraform_teams["datalake-admins"].id]
          #terraform_infrastructure_tags = ["ou:data"]
    }

nrg-datalake-tools-infra-dev = {
          workspace_name          = "infrastructure-nrg-datalake-tools-dev",
          terraform_version       = "1.5.2",
          terraform_tags       = ["ou:data", "env-dev"]
          source_control = {
                repo              = local.terraform_repo
                branch            = "master"
                oauth_token_id    = local.vcs_oath_token_id
                working_directory = "nrg-aws-automation/terraform/infrastructure/nrg-datalake-tools-dev"
                #infra_working_directory = "nrg-aws-automation/terraform/infrastructure"
            
              }
          aws_account_id     = "883342541022"
          include_environments    = false  
          create_infra_workspaces = false                      
          aws_credentials     = {
                                      
                                            access_key_id     = local.aws_credentials_dev.access_key_id
                                            secret_access_key = local.aws_credentials_dev.secret_access_key                                    
          }  
          
          plan_team_ids      = [tfe_team.nrg_terraform_teams["ccoe-engineer"].id]
          admin_team_ids     = [tfe_team.nrg_terraform_teams["ccoe-admins"].id, tfe_team.nrg_terraform_teams["cloudops-admins"].id]
          read_team_ids      = [tfe_team.nrg_terraform_teams["datalake-readers"].id, tfe_team.nrg_terraform_teams["datalake-admins"].id]
          terraform_infrastructure_tags = ["ou:data", "env-dev"]
}

    
nrg-datalake-tools-infra-prod = {
          workspace_name          = "infrastructure-nrg-datalake-tools-prod",
          terraform_version       = "1.5.2",
          terraform_tags       = ["ou:data", "env-prod"]
          source_control = {
                repo              = local.terraform_repo
                branch            = "master"
                oauth_token_id    = local.vcs_oath_token_id
                working_directory = "nrg-aws-automation/terraform/infrastructure/nrg-datalake-tools-prod"
                #infra_working_directory = "nrg-aws-automation/terraform/infrastructure"
            
              }
          aws_account_id     = "680359174418"
          include_environments    = false  
          create_infra_workspaces = false                      
          aws_credentials     = {
                                      
                                            access_key_id     = local.aws_credentials_prod.access_key_id
                                            secret_access_key = local.aws_credentials_prod.secret_access_key                                    
          }  
          
          plan_team_ids      = [tfe_team.nrg_terraform_teams["ccoe-engineer"].id]
          admin_team_ids     = [tfe_team.nrg_terraform_teams["ccoe-admins"].id, tfe_team.nrg_terraform_teams["cloudops-admins"].id]
          read_team_ids      = [tfe_team.nrg_terraform_teams["datalake-readers"].id, tfe_team.nrg_terraform_teams["datalake-admins"].id]
          terraform_infrastructure_tags = ["ou:data", "env-prod"]
}

    ############### Workspace nrg-pci-dev/stage/prelive
  nrg_pci = {
          workspace_name          = "nrg-pci",
          terraform_version       = "1.5.2",
          terraform_tags          = ["ou:digital"]
          source_control = {
                repo              = local.terraform_repo
                branch            = "master"
                oauth_token_id    = local.vcs_oath_token_id
                working_directory = "nrg-aws-automation/terraform"
                infra_working_directory = "nrg-aws-automation/terraform/infrastructure"
              }
          aws_account_id_list     = {dev="132995725112", stage="014981965549", prelive="273221498527", prod="", sandbox=""} 
          environments            = {dev = true, stage = true, prelive = true, prod = false, sandbox = false}
                                   
          aws_credential_list     =  {
                                      dev = {
                                            access_key_id     = local.aws_credentials_dev.access_key_id
                                            secret_access_key = local.aws_credentials_dev.secret_access_key                                    
                                      }
                                      stage = {
                                            access_key_id     = local.aws_credentials_stage.access_key_id
                                            secret_access_key = local.aws_credentials_stage.secret_access_key                                      
                                      }
                                      prelive = {
                                            access_key_id     = local.aws_credentials_prelive.access_key_id
                                            secret_access_key = local.aws_credentials_prelive.secret_access_key                                      
                                      }
                                      prod = {
                                            access_key_id     = local.aws_credentials_prod.access_key_id
                                            secret_access_key = local.aws_credentials_prod.secret_access_key                                      
                                      }
                                      sandbox = {
                                            access_key_id     = "sandbox_access_key"
                                            secret_access_key = "sandbox_secret_key"                                    
                                      }                                  
          }
          
          admin_team_ids           = [tfe_team.nrg_terraform_teams["digital-writers"].id]
          plan_team_ids            = [tfe_team.nrg_terraform_teams["ccoe-engineer"].id]
          read_team_ids            = [tfe_team.nrg_terraform_teams["digital-readers"].id]
          infra_plan_team_ids      = [tfe_team.nrg_terraform_teams["ccoe-engineer"].id]
          infra_admin_team_ids     = [tfe_team.nrg_terraform_teams["ccoe-admins"].id, tfe_team.nrg_terraform_teams["cloudops-admins"].id]
          infra_read_team_ids      = [tfe_team.nrg_terraform_teams["digital-readers"].id, tfe_team.nrg_terraform_teams["digital-writers"].id]
          terraform_infrastructure_tags = ["ou:digital"]
    }

    ############### Workspace  nrg-pci-call-recordings-dev/stage/prelive
  nrg_pci_call_recordings = {
          workspace_name          = "nrg-pci-call-recordings",
          terraform_version       = "1.5.2",
          terraform_tags          = ["ou:digital"]
          source_control = {
                repo              = local.terraform_repo
                branch            = "master"
                oauth_token_id    = local.vcs_oath_token_id
                working_directory = "nrg-aws-automation/terraform"
                infra_working_directory = "nrg-aws-automation/terraform/infrastructure"
              }
          aws_account_id_list     = {dev="132995725112", stage="014981965549", prelive="273221498527", prod="523045131764", sandbox=""} 
          environments            = {dev = true, stage = true, prelive = true, prod = true, sandbox = false}
          create_infra_workspaces = false                          
          aws_credential_list     =  {
                                      dev = {
                                            access_key_id     = local.aws_credentials_dev.access_key_id
                                            secret_access_key = local.aws_credentials_dev.secret_access_key                                    
                                      }
                                      stage = {
                                            access_key_id     = local.aws_credentials_stage.access_key_id
                                            secret_access_key = local.aws_credentials_stage.secret_access_key                                      
                                      }
                                      prelive = {
                                            access_key_id     = local.aws_credentials_prelive.access_key_id
                                            secret_access_key = local.aws_credentials_prelive.secret_access_key                                      
                                      }
                                      prod = {
                                            access_key_id     = local.aws_credentials.access_key_id
                                            secret_access_key = local.aws_credentials.secret_access_key                                      
                                      }
                                      sandbox = {
                                            access_key_id     = "sandbox_access_key"
                                            secret_access_key = "sandbox_secret_key"                                    
                                      }                                  
          }
          
          admin_team_ids           = [tfe_team.nrg_terraform_teams["digital-writers"].id]
          plan_team_ids            = [tfe_team.nrg_terraform_teams["ccoe-engineer"].id]
          read_team_ids            = [tfe_team.nrg_terraform_teams["digital-readers"].id]
          infra_plan_team_ids      = [tfe_team.nrg_terraform_teams["ccoe-engineer"].id]
          infra_admin_team_ids     = [tfe_team.nrg_terraform_teams["ccoe-admins"].id, tfe_team.nrg_terraform_teams["cloudops-admins"].id]
          infra_read_team_ids      = [tfe_team.nrg_terraform_teams["digital-readers"].id, tfe_team.nrg_terraform_teams["digital-writers"].id]
          terraform_infrastructure_tags = ["ou:digital"]
    }

        ////////////////// Workspace reliant-sandbox  /////////////////
    reliant-sandbox  = {
          workspace_name          = "reliant-sandbox-oam-poc",
          terraform_version       = "1.5.2",
          terraform_tags       =  ["ou:digital"]
          source_control = {
                repo              = local.terraform_repo
                branch            = "master"
                oauth_token_id    = local.vcs_oath_token_id
                working_directory = "nrg-aws-automation/terraform"
                infra_working_directory = "nrg-aws-automation/terraform/infrastructure"
              }
          aws_account_id_list     = {dev="", stage="", prelive="", prod="", sandbox="750089980934"} 
          environments            = {dev = false, stage = false, prelive = false, prod = false, sandbox = true}
                                    
          aws_credential_list     =  {
                                     dev = {
                                            access_key_id     = local.aws_credentials_dev.access_key_id
                                            secret_access_key = local.aws_credentials_dev.secret_access_key                                    
                                      }
                                      stage = {
                                            access_key_id     = local.aws_credentials_stage.access_key_id
                                            secret_access_key = local.aws_credentials_stage.secret_access_key                                      
                                      }
                                      prelive = {
                                            access_key_id     = local.aws_credentials_prelive.access_key_id
                                            secret_access_key = local.aws_credentials_prelive.secret_access_key                                      
                                      }
                                      prod = {
                                            access_key_id     = local.aws_credentials_prod.access_key_id
                                            secret_access_key = local.aws_credentials_prod.secret_access_key                                      
                                      }
                                      
                                      sandbox = {
                                            access_key_id     = local.aws_credentials.access_key_id
                                            secret_access_key = local.aws_credentials.secret_access_key                                    
                                      }                                  
          }
          create_infra_workspaces        =  false
          admin_team_ids           = [tfe_team.nrg_terraform_teams["digital-writers"].id]
          plan_team_ids            = [tfe_team.nrg_terraform_teams["ccoe-engineer"].id]
          read_team_ids            = [tfe_team.nrg_terraform_teams["digital-readers"].id]
          
    }

    ##################### Softserve Workspace################

nrg-compliance-tagging = {
          workspace_name          = "nrg-compliance-tagging",
          terraform_version       = "1.5.2",
          terraform_tags       = ["ou:core"]
          source_control = {
                repo              = local.terraform_softserve_repo
                branch            = "master"
                oauth_token_id    = local.vcs_oath_token_id
                working_directory = ""
            
              }
          aws_account_id     = "095335634914"
          include_environments    = false                        
          aws_credentials     = {
                                      
                                            access_key_id     = local.aws_credentials.access_key_id
                                            secret_access_key = local.aws_credentials.secret_access_key                                    
          }  
          create_infra_workspaces        =  false                                 
          
          admin_team_ids                = [tfe_team.nrg_terraform_teams["ccoe-admins"].id, tfe_team.nrg_terraform_teams["softserve-writers"].id]
          read_team_ids                 = [tfe_team.nrg_terraform_teams["business-devops"].id, tfe_team.nrg_terraform_teams["digital-readers"].id, tfe_team.nrg_terraform_teams["infrastructure-admins"].id]
          plan_team_ids                 = [tfe_team.nrg_terraform_teams["ccoe-engineer"].id]
          
    }
nrg-compliance-tagging-audit = {
          workspace_name          = "nrg-compliance-tagging-audit",
          terraform_version       = "1.5.2",
          terraform_tags       = ["ou:core"]
          source_control = {
                repo              = local.terraform_softserve_repo
                branch            = "master"
                oauth_token_id    = local.vcs_oath_token_id
                working_directory = ""
            
              }
          aws_account_id     = "769962010353"
          include_environments    = false                        
          aws_credentials     = {
                                      
                                            access_key_id     = local.aws_credentials.access_key_id
                                            secret_access_key = local.aws_credentials.secret_access_key                                    
          }  
          create_infra_workspaces        =  false                                 
          
          admin_team_ids                = [tfe_team.nrg_terraform_teams["ccoe-admins"].id, tfe_team.nrg_terraform_teams["softserve-writers"].id]
          read_team_ids                 = [tfe_team.nrg_terraform_teams["business-devops"].id, tfe_team.nrg_terraform_teams["digital-readers"].id, tfe_team.nrg_terraform_teams["infrastructure-admins"].id]
          plan_team_ids                 = [tfe_team.nrg_terraform_teams["ccoe-engineer"].id]
          
    }
nrg-compliance-tagging-governance = {
          workspace_name          = "nrg-compliance-tagging-governance",
          terraform_version       = "1.5.2",
          terraform_tags       = ["ou:core"]
          source_control = {
                repo              = local.terraform_softserve_repo
                branch            = "master"
                oauth_token_id    = local.vcs_oath_token_id
                working_directory = ""
            
              }
          aws_account_id     = "270022030881"
          include_environments    = false                        
          aws_credentials     = {
                                      
                                            access_key_id     = local.aws_credentials.access_key_id
                                            secret_access_key = local.aws_credentials.secret_access_key                                    
          }  
          create_infra_workspaces        =  false                                 
          
          admin_team_ids                = [tfe_team.nrg_terraform_teams["ccoe-admins"].id, tfe_team.nrg_terraform_teams["softserve-writers"].id]
          read_team_ids                 = [tfe_team.nrg_terraform_teams["business-devops"].id, tfe_team.nrg_terraform_teams["digital-readers"].id, tfe_team.nrg_terraform_teams["infrastructure-admins"].id]
          plan_team_ids                 = [tfe_team.nrg_terraform_teams["ccoe-engineer"].id]
          
    }

    ###########Test workspace for new terraform workflow###############
nrg-terraform-workflow = {
          workspace_name          = "nrg-terraform-workflow",
          terraform_version       = "1.5.2",
          terraform_tags       = ["ou:dev"]
          source_control = {
                repo              = local.terraform_core_repo
                branch            = "master"
                oauth_token_id    = local.vcs_oath_token_id
                working_directory = "terraform/workspaceB"
            
              }
          aws_account_id     = "672768401590 "
          include_environments    = false                        
          aws_credentials     = {
                                      
                                             
                                            access_key_id     = local.aws_credentials_dev.access_key_id
                                            secret_access_key = local.aws_credentials_dev.secret_access_key                                                                   
          }  
          create_infra_workspaces        =  false                                 
          
          admin_team_ids                = [tfe_team.nrg_terraform_teams["ccoe-admins"].id, tfe_team.nrg_terraform_teams["softserve-writers"].id]
          plan_team_ids                 = [tfe_team.nrg_terraform_teams["ccoe-engineer"].id]
          
    }

nrg-terraform-workflow-test = {
          workspace_name          = "nrg-terraform-workflow-test",
          terraform_version       = "1.5.2",
          terraform_tags       = ["ou:dev"]
          source_control = {
                repo              = local.terraform_core_repo
                branch            = "master"
                oauth_token_id    = local.vcs_oath_token_id
                working_directory = "terraform/workspaceA"
            
              }
          aws_account_id     = "672768401590 "
          include_environments    = false                        
          aws_credentials     = {
                                      
                                             
                                            access_key_id     = local.aws_credentials_dev.access_key_id
                                            secret_access_key = local.aws_credentials_dev.secret_access_key                                                                   
          }  
          create_infra_workspaces        =  false                                 
          
          admin_team_ids                = [tfe_team.nrg_terraform_teams["ccoe-admins"].id, tfe_team.nrg_terraform_teams["softserve-writers"].id]
          plan_team_ids                 = [tfe_team.nrg_terraform_teams["ccoe-engineer"].id]
          
    }
    #################Creating application team workspaces nrg-east-accounts
     nrg_east_mynrgapp = {
          workspace_name          = "nrg-east-mynrgapp",
          terraform_version       = "1.5.2",
          terraform_tags       = ["ou:digital"]
          source_control = {
                repo              = local.terraform_repo
                branch            = "master"
                oauth_token_id    = local.vcs_oath_token_id
                working_directory = "nrg-aws-automation/terraform"
                infra_working_directory = "nrg-aws-automation/terraform/infrastructure"
              }
          aws_account_id_list     = {dev="993641892324", stage="995485478168", prelive="093917372856", prod="329470834093", sandbox=""} 
          environments            = {dev = true, stage = true, prelive = true, prod = true, sandbox = false}
                                    
          aws_credential_list     =  {
                                     dev = {
                                            access_key_id     = local.aws_credentials_dev.access_key_id
                                            secret_access_key = local.aws_credentials_dev.secret_access_key                                    
                                      }
                                      stage = {
                                            access_key_id     = local.aws_credentials_stage.access_key_id
                                            secret_access_key = local.aws_credentials_stage.secret_access_key                                      
                                      }
                                      prelive = {
                                            access_key_id     = local.aws_credentials_prelive.access_key_id
                                            secret_access_key = local.aws_credentials_prelive.secret_access_key                                      
                                      }
                                      prod = {
                                            access_key_id     = local.aws_credentials_prod.access_key_id
                                            secret_access_key = local.aws_credentials_prod.secret_access_key                                      
                                      }
                                      
                                      sandbox = {
                                            access_key_id     = "sandbox_access_key"
                                            secret_access_key = "sandbox_secret_key"                                    
                                      }                                 
          }
          create_infra_workspaces  =       false
          
          admin_team_ids           = [tfe_team.nrg_terraform_teams["digital-writers"].id]
          plan_team_ids            = [tfe_team.nrg_terraform_teams["ccoe-engineer"].id]
          read_team_ids            = [tfe_team.nrg_terraform_teams["digital-readers"].id]
    }


    ################# Creating infrastructure workspaces for nrg-east-env accounts
         nrg_east_infrastructure = {
          workspace_name          = "infrastructure-nrg-east",
          terraform_version       = "1.5.2",
          terraform_tags       = ["ou:digital"]
          source_control = {
                repo              = local.terraform_repo
                branch            = "master"
                oauth_token_id    = local.vcs_oath_token_id
                working_directory = "nrg-aws-automation/terraform"
                infra_working_directory = "nrg-aws-automation/terraform/infrastructure"
              }
          aws_account_id_list     = {dev="993641892324", stage="995485478168", prelive="093917372856", prod="329470834093", sandbox=""} 
          environments            = {dev = true, stage = false, prelive = false, prod = false, sandbox = false}
                                    
          aws_credential_list     =  {
                                     dev = {
                                            access_key_id     = local.aws_credentials_dev.access_key_id
                                            secret_access_key = local.aws_credentials_dev.secret_access_key                                    
                                      }
                                      stage = {
                                            access_key_id     = local.aws_credentials_stage.access_key_id
                                            secret_access_key = local.aws_credentials_stage.secret_access_key                                      
                                      }
                                      prelive = {
                                            access_key_id     = local.aws_credentials_prelive.access_key_id
                                            secret_access_key = local.aws_credentials_prelive.secret_access_key                                      
                                      }
                                      prod = {
                                            access_key_id     = local.aws_credentials_prod.access_key_id
                                            secret_access_key = local.aws_credentials_prod.secret_access_key                                      
                                      }
                                      
                                      sandbox = {
                                            access_key_id     = "sandbox_access_key"
                                            secret_access_key = "sandbox_secret_key"                                    
                                      }                                  
          }
          create_infra_workspaces  =       false
          
          
          plan_team_ids      = [tfe_team.nrg_terraform_teams["ccoe-engineer"].id]
          admin_team_ids     = [tfe_team.nrg_terraform_teams["ccoe-admins"].id, tfe_team.nrg_terraform_teams["cloudops-admins"].id]
          read_team_ids      = [tfe_team.nrg_terraform_teams["digital-readers"].id, tfe_team.nrg_terraform_teams["digital-writers"].id]
          terraform_infrastructure_tags = ["ou:digital"]
    }

    infrastructure-nrg-east-stage = {
          workspace_name          = "infrastructure-nrg-east-stage",
          terraform_version       = "1.5.2",
          terraform_tags       = ["ou:digital", "env-stage"]
          source_control = {
                repo              = local.terraform_repo
                branch            = "master"
                oauth_token_id    = local.vcs_oath_token_id
                working_directory = "nrg-aws-automation/terraform/infrastructure/nrg-east-stage"
                
            
              }
          aws_account_id     = "995485478168"
          include_environments    = false  
          create_infra_workspaces = false                      
          aws_credentials     = {
                                      
                                            access_key_id     = local.aws_credentials_stage.access_key_id
                                            secret_access_key = local.aws_credentials_stage.secret_access_key                                    
          }  
          
          plan_team_ids      = [tfe_team.nrg_terraform_teams["ccoe-engineer"].id]
          admin_team_ids     = [tfe_team.nrg_terraform_teams["ccoe-admins"].id, tfe_team.nrg_terraform_teams["cloudops-admins"].id]
          read_team_ids      = [tfe_team.nrg_terraform_teams["digital-readers"].id, tfe_team.nrg_terraform_teams["digital-writers"].id]
          terraform_infrastructure_tags = ["ou:digital"]
}

infrastructure-nrg-east-prelive = {
          workspace_name          = "infrastructure-nrg-east-prelive",
          terraform_version       = "1.5.2",
          terraform_tags       = ["ou:digital", "env-prelive"]
          source_control = {
                repo              = local.terraform_repo
                branch            = "master"
                oauth_token_id    = local.vcs_oath_token_id
                working_directory = "nrg-aws-automation/terraform/infrastructure/nrg-east-prelive"
                
            
              }
          aws_account_id     = "093917372856"
          include_environments    = false  
          create_infra_workspaces = false                      
          aws_credentials     = {
                                      
                                            access_key_id     = local.aws_credentials_prelive.access_key_id
                                            secret_access_key = local.aws_credentials_prelive.secret_access_key                                    
          }  
          
          plan_team_ids      = [tfe_team.nrg_terraform_teams["ccoe-engineer"].id]
          admin_team_ids     = [tfe_team.nrg_terraform_teams["ccoe-admins"].id, tfe_team.nrg_terraform_teams["cloudops-admins"].id]
          read_team_ids      = [tfe_team.nrg_terraform_teams["digital-readers"].id, tfe_team.nrg_terraform_teams["digital-writers"].id]
          terraform_infrastructure_tags = ["ou:digital"]
}

infrastructure-nrg-east-prod = {
          workspace_name          = "infrastructure-nrg-east-prod",
          terraform_version       = "1.5.2",
          terraform_tags       = ["ou:digital", "env-prod"]
          source_control = {
                repo              = local.terraform_repo
                branch            = "master"
                oauth_token_id    = local.vcs_oath_token_id
                working_directory = "nrg-aws-automation/terraform/infrastructure/nrg-east-prod"
                
            
              }
          aws_account_id     = "329470834093"
          include_environments    = false  
          create_infra_workspaces = false                      
          aws_credentials     = {
                                      
                                            access_key_id     = local.aws_credentials_prod.access_key_id
                                            secret_access_key = local.aws_credentials_prod.secret_access_key                                    
          }  
          
          plan_team_ids      = [tfe_team.nrg_terraform_teams["ccoe-engineer"].id]
          admin_team_ids     = [tfe_team.nrg_terraform_teams["ccoe-admins"].id, tfe_team.nrg_terraform_teams["cloudops-admins"].id]
          read_team_ids      = [tfe_team.nrg_terraform_teams["digital-readers"].id, tfe_team.nrg_terraform_teams["digital-writers"].id]
          terraform_infrastructure_tags = ["ou:digital"]
}






    ################# Creating infrastructure workspaces  account assinments
         account-assignments = {
          workspace_name          = "account-assignments",
          terraform_version       = "1.5.2",
          terraform_tags       = ["ou:digital"]
          source_control = {
                repo              = local.terraform_repo
                branch            = "master"
                oauth_token_id    = local.vcs_oath_token_id
                working_directory = "nrg-aws-automation/terraform"
                infra_working_directory = "nrg-aws-automation/terraform/account_assignment"
              }
          aws_account_id_list     = {dev="", stage="", prelive="", prod="064447660393",sandbox=""}
          environments            = {dev = false, stage = false, prelive = false, prod = true, sandbox = false}
                                    
          aws_credential_list     =  {
                                      dev = {
                                            access_key_id     = "sandbox_access_key"
                                            secret_access_key = "sandbox_secret_key"                                   
                                      }
                                      stage = {
                                            access_key_id     = "sandbox_access_key"
                                            secret_access_key = "sandbox_secret_key"                                     
                                      }
                                      prelive = {
                                            access_key_id     = "sandbox_access_key"
                                            secret_access_key = "sandbox_secret_key"                                  
                                      }
                                      prod = {
                                            access_key_id     = local.aws_credentials.access_key_id
                                            secret_access_key = local.aws_credentials.secret_access_key                                   
                                      }
                                      sandbox = {
                                            access_key_id     = "sandbox_access_key"
                                            secret_access_key = "sandbox_secret_key"                                    
                                      }                                
          }
          create_infra_workspaces  =       false
          
          
          plan_team_ids            = [tfe_team.nrg_terraform_teams["ccoe-engineer"].id]
          terraform_infrastructure_tags = ["ou:digital"]
    }

    #################Creating  workspaces for golden image project
     nrg_golden_images = {
          workspace_name          = "nrg-golden-images",
          terraform_version       = "1.5.2",
          terraform_tags       = ["ou:core"]
          source_control = {
                repo              = local.softserve_golden_image
                branch            = "master"
                oauth_token_id    = local.vcs_oath_token_id
                working_directory = ""
                
              }
          aws_account_id_list     = {dev="683617076577", stage="", prelive="", prod="093085101558", sandbox=""} 
          environments            = {dev = true, stage = false, prelive = false, prod = true, sandbox = false}
                                    
          aws_credential_list     =  {
                                     dev = {
                                            access_key_id     = local.aws_credentials_dev.access_key_id
                                            secret_access_key = local.aws_credentials_dev.secret_access_key                                    
                                      }
                                      stage = {
                                            access_key_id     = local.aws_credentials_stage.access_key_id
                                            secret_access_key = local.aws_credentials_stage.secret_access_key                                      
                                      }
                                      prelive = {
                                            access_key_id     = local.aws_credentials_prelive.access_key_id
                                            secret_access_key = local.aws_credentials_prelive.secret_access_key                                      
                                      }
                                      prod = {
                                            access_key_id     = local.aws_credentials_prod.access_key_id
                                            secret_access_key = local.aws_credentials_prod.secret_access_key                                      
                                      }
                                      
                                      sandbox = {
                                            access_key_id     = "sandbox_access_key"
                                            secret_access_key = "sandbox_secret_key"                                    
                                      }                                  
          }
          create_infra_workspaces  =       false
          
          admin_team_ids           = [tfe_team.nrg_terraform_teams["softserve-writers"].id]
          plan_team_ids            = [tfe_team.nrg_terraform_teams["ccoe-engineer"].id]
          read_team_ids            = [tfe_team.nrg_terraform_teams["digital-readers"].id]
    }
    #################Creating  workspaces for cross account roles
     nrg-crossaccount-roles = {
          workspace_name          = "nrg-crossaccount-roles",
          terraform_version       = "1.5.2",
          terraform_tags       = ["ou:core"]
          source_control = {
                repo              = local.terraform_repo
                branch            = "master"
                oauth_token_id    = local.vcs_oath_token_id
                working_directory = "nrg-aws-automation/terraform"
                #infra_working_directory = "nrg-aws-automation/terraform/infrastructure"
              }
          aws_account_id_list     = {dev="554569679915", stage="554569679915", prelive="554569679915", prod="554569679915", sandbox=""} 
          environments            = {dev = true, stage = true, prelive = true, prod = true, sandbox = false}
                                    
          aws_credential_list     =  {
                                     dev = {
                                            access_key_id     = local.aws_credentials_dev.access_key_id
                                            secret_access_key = local.aws_credentials_dev.secret_access_key                                    
                                      }
                                      stage = {
                                            access_key_id     = local.aws_credentials_stage.access_key_id
                                            secret_access_key = local.aws_credentials_stage.secret_access_key                                      
                                      }
                                      prelive = {
                                            access_key_id     = local.aws_credentials_prelive.access_key_id
                                            secret_access_key = local.aws_credentials_prelive.secret_access_key                                      
                                      }
                                      prod = {
                                            access_key_id     = local.aws_credentials_prod.access_key_id
                                            secret_access_key = local.aws_credentials_prod.secret_access_key                                      
                                      }
                                      
                                      sandbox = {
                                            access_key_id     = "sandbox_access_key"
                                            secret_access_key = "sandbox_secret_key"                                    
                                      }                                  
          }
          create_infra_workspaces  =       false
          
          admin_team_ids           = [tfe_team.nrg_terraform_teams["ccoe-admins"].id]
          plan_team_ids            = [tfe_team.nrg_terraform_teams["ccoe-engineer"].id]
    }

########################Creating application workspaces for nrg-aem- sandbox 
    nrg_aem_sb = {
          workspace_name          = "nrg-aem-sb",
          terraform_version       = "1.5.2",
          terraform_tags       = ["ou:digital", "env-stage"]
          source_control = {
                repo              = local.terraform_repo
                branch            = "master"
                oauth_token_id    = local.vcs_oath_token_id
                working_directory = "nrg-aws-automation/terraform/nrg-aem/sandbox"
                
            
              }
          aws_account_id     = "584304440172"
          include_environments    = false  
          create_infra_workspaces = false                      
          aws_credentials     = {
                                      
                                            access_key_id     = local.aws_credentials.access_key_id
                                            secret_access_key = local.aws_credentials.secret_access_key                                    
          }  
          
          plan_team_ids      = [tfe_team.nrg_terraform_teams["ccoe-engineer"].id]
          admin_team_ids     = [tfe_team.nrg_terraform_teams["ccoe-admins"].id, tfe_team.nrg_terraform_teams["digital-writers"].id]
          read_team_ids      = [tfe_team.nrg_terraform_teams["digital-readers"].id]
          terraform_infrastructure_tags = ["ou:digital"]
}
 

    nrg_mb_aem_sb = {
          workspace_name          = "nrg-mb-aem-sb",
          terraform_version       = "1.5.2",
          terraform_tags       = ["ou:digital", "env-stage"]
          source_control = {
                repo              = local.terraform_repo
                branch            = "master"
                oauth_token_id    = local.vcs_oath_token_id
                working_directory = "nrg-aws-automation/terraform/nrg-mb-aem/sandbox"
                
            
              }
          aws_account_id     = "584304440172"
          include_environments    = false  
          create_infra_workspaces = false                      
          aws_credentials     = {
                                      
                                            access_key_id     = local.aws_credentials.access_key_id
                                            secret_access_key = local.aws_credentials.secret_access_key                                    
          }  
          
          plan_team_ids      = [tfe_team.nrg_terraform_teams["ccoe-engineer"].id]
          admin_team_ids     = [tfe_team.nrg_terraform_teams["ccoe-admins"].id, tfe_team.nrg_terraform_teams["digital-writers"].id]
          read_team_ids      = [tfe_team.nrg_terraform_teams["digital-readers"].id]
          terraform_infrastructure_tags = ["ou:digital"]
}


    
 }

 
}

