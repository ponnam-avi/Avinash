locals {
  aws_account_id = {
    homeprotection_prod = "484809419074"
  }

  aws_region = "us-east-1"

  company     = "nrg"
  brand       = "nrgp"
  project     = "gz"
  environment = "prod"
  account     = "homeprotection_prod"

  # CCoE Naming Standards
  ccoe_naming_standards = {
    site           = "awu1"
    cloud_provider = "aw"
  }

  # CCoE Mandatory Tags
  ccoe_mandatory_tags = {
    OWBusinessApplication = "Home-Protection-Digital-Tools"
    OWCostCenter          = "275540"
    OWCompanyCode         = "1315"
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
  common_name_prefix   = "${local.company}-${local.brand}-${local.project}-${local.environment}"
  resource_name_prefix = "${local.ccoe_naming_standards.cloud_provider}-${local.common_name_prefix}"
  parameter_prefix     = "${local.company}-${local.brand}-${local.environment}"

  nrg_network_cidr   = "10.0.0.0/8"
  root_domain        = "nrgdigitalawscloud.com"
  zone_prefix        = replace(local.account, "_", "-")

  product_assets_domain_name = "goalzero-products"
  product_assets_indexer_ips  = [
    "54.85.116.181/32",
    "3.94.47.232/32",
    "3.211.5.88/32",
  ]
}
