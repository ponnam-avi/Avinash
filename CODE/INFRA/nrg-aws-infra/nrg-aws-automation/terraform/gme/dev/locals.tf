locals {
  aws_account_id = {
    gme = "265357431303"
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
  account     = "gme_dev"
  environment = "dev"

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

  api_gw_domain_name = toset(["${local.brand}-oe-public-api", "${local.brand}-oam-public-api", "${local.brand}-account-public-api","${local.brand}-oe-ga-public-api"])

  shop_site_domain_name = "shop.${local.zone_prefix}.${local.root_domain}"
  signup_site_domain_name = "signup.${local.zone_prefix}.${local.root_domain}"
  signup_east_site_domain_name = "signup-east.${local.zone_prefix}.${local.root_domain}"
  oam_site_domain_name = "oam.${local.zone_prefix}.${local.root_domain}"
  account_site_domain_name = "account.${local.zone_prefix}.${local.root_domain}"
  signup_ga_site_domain_name = "signup-ga.${local.zone_prefix}.${local.root_domain}"

  s3_gme_shop_ops_config_folder    = "gme/dev/shop"
  s3_gme_signup_ops_config_folder = "gme/dev/signup"
  s3_gme_oam_ops_config_folder = "gme/dev/oam"
  s3_gme_signup_east_ops_config_folder = "gme/dev/signup-east"
  s3_gme_account_ops_config_folder = "gme/dev/account"
  s3_gme_signup_ga_ops_config_folder = "gme/dev/signup-ga"

  sam_bucket_folder_paths = toset(["oe/","oam-tx/","account/","oe-ga"])

  # Used in Cross-Account-Role module
  policy_type = "Service"

}