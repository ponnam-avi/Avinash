locals {
  aws_account_id = {
    nrg_pci_prod = "523045131764"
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

  root_domain     = "nrgdigitalawscloud.com"
  root_nrg_domain = "nrg.com"

  zone_prefix     = replace(local.account, "_", "-")
  zone_nrg_prefix = "businessdigital"

  environment = "prod"

  company = "nrg"
  brand   = "corp"
  project = "genesys-purecloud"
  account = "nrg_pci_prod"

  nrg_network_cidr = "10.0.0.0/8"

  # Genesys PureClou s3 File Transfer Integration
  # This is set on the s3 bucket polcy of the Genesys PureCloud IAM Role s3 bucket used for file transfer
  genesys_purecloud_aws_org_id     = "e91d100d-2841-45eb-b35b-0e4f2be9bd2f"
  genesys_purecloud_aws_account_id = "765628985471"

  # CloudWatch Log Group Configurations
  log_group = {
    default_retention = 14
  }

  # Settings used to define custom IAM policies for application specific service accounts

  # Used in Cross-Account-Role module
  policy_type = "Service"

  s3_list_bucket = [
    "s3:ListBucket"
  ]

  s3_read_object_actions = [
    "s3:GetObject",
    "s3:GetObjectAcl",
    "s3:GetObjectLegalHold",
    "s3:GetObjectRetention",
    "s3:GetObjectTagging",
    "s3:GetObjectTorrent",
    "s3:GetObjectVersion",
    "s3:GetObjectVersionAcl",
    "s3:GetObjectVersionForReplication",
    "s3:GetObjectVersionTagging",
    "s3:GetObjectVersionTorrent",
    "s3:ListMultipartUploadParts"
  ]

  s3_write_object_actions = [
    "s3:AbortMultipartUpload",
    "s3:DeleteObject",
    "s3:DeleteObjectVersion",
    "s3:PutObject",
    "s3:PutObjectLegalHold",
    "s3:PutObjectRetention",
    "s3:ReplicateDelete",
    "s3:ReplicateObject",
    "s3:RestoreObject"
  ]

}
