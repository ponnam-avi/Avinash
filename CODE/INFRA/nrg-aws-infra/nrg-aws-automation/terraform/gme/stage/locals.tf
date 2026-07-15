locals {
  aws_account_id = {
    gme = "520547606145"
  }

  aws_region = "us-east-1"

  # CCoE Naming Standards
  ccoe_naming_standards = {
    site           = "awu1"
    cloud_provider = "aw"
  }

  # CCoE Mandatory Tags
  ccoe_mandatory_tags = {
    OWBusinessApplication = "Web-AWS-GME"
    OWCostCenter          = "177501"
    OWCompanyCode         = "7006"
    OWRegion              = local.aws_region
    OWEnvironment         = local.environment
  }

  # Insert Terraform metadata tags to better track resources managed by Terraform.
  terraform_tags = {
    TerraformWorkspace = terraform.workspace
  }

  company     = "nrg"
  brand       = "gme"
  account     = "gme_stage"
  environment = "stage"

  project_tags = {
    Application = "${local.brand}"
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
  common_name_prefix = "${local.company}-${local.brand}-${local.environment}"

  root_domain = "nrgdigitalawscloud.com"
  zone_prefix = replace(local.account, "_", "-")

  oe_api_gw_domain_name = "${local.brand}-oe-public-api"
  oam_api_gw_domain_name = "${local.brand}-oam-public-api"
  account_api_gw_domain_name = "${local.brand}-account-public-api"
  oe_ga_api_gw_domain_name = "${local.brand}-oe-ga-public-api"
  shop_site_domain_name = "shop.${local.zone_prefix}.${local.root_domain}"
  signup_site_domain_name = "signup.${local.zone_prefix}.${local.root_domain}"
  signup_east_site_domain_name = "signup-east.${local.zone_prefix}.${local.root_domain}"
  oam_site_domain_name = "oam.${local.zone_prefix}.${local.root_domain}"
  account_site_domain_name = "account.${local.zone_prefix}.${local.root_domain}"
  signup_ga_site_domain_name = "signup-ga.${local.zone_prefix}.${local.root_domain}"

  s3_gme_shop_ops_config_folder    = "gme/stage/shop"
  s3_gme_signup_ops_config_folder = "gme/stage/signup"
  s3_gme_signup_east_ops_config_folder = "gme/stage/signup-east"
  s3_gme_oam_ops_config_folder = "gme/stage/oam"
  s3_gme_account_ops_config_folder = "gme/stage/account"
  s3_gme_signup_ga_ops_config_folder = "gme/stage/signup-ga"

  sam_bucket_folder_paths = toset(["oe/","oam-tx/","account/"])

  # Used in Cross-Account-Role module
  policy_type = "Service"

additional_waf_nrg_ip_list = [
  // Below are Imperva IPs
  "199.83.128.0/21",
  "198.143.32.0/19",
  "149.126.72.0/21",
  "103.28.248.0/22",
  "45.64.64.0/22",
  "185.11.124.0/22",
  "192.230.64.0/18",
  "107.154.0.0/16",
  "45.60.0.0/16",
  "45.223.0.0/16",
  "131.125.128.0/17",

  // Below are Fastly IPs
  "23.235.32.0/20",
  "43.249.72.0/22",
  "103.244.50.0/24",
  "103.245.222.0/23",
  "103.245.224.0/24",
  "104.156.80.0/20",
  "140.248.64.0/18",
  "140.248.128.0/17",
  "146.75.0.0/17",
  "151.101.0.0/16", 
  "157.52.64.0/18",
  "167.82.0.0/17",
  "167.82.128.0/20",
  "167.82.160.0/20",
  "167.82.224.0/20",
  "172.111.64.0/18",
  "185.31.16.0/22",
  "199.27.72.0/21",
  "199.232.0.0/16"
  ]

}