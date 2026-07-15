provider "aws" {
  region              = local.aws_region
  allowed_account_ids = [local.aws_account_id.nrg_pci_prod]
  assume_role {
    role_arn     = "arn:aws:iam::${local.aws_account_id.nrg_pci_prod}:role/TFC"
    session_name = "svc-terraform-cloud"
  }
}

####################
# Get Terraform State from infrastructure-nrg-pci-prod Workspace
####################
data "terraform_remote_state" "nrg_pci_prod_infrastructure_workspace" {
  backend = "remote"
  config = {
    organization = "nrg-digital"
    workspaces = {
      name = "infrastructure-nrg-pci-prod"
    }
  }
}

####################
# Get Terraform State from infrastructure-nrg-shared-network Workspace
####################
data "terraform_remote_state" "nrg_shared_network_infrastructure_workspace" {
  backend = "remote"
  config = {
    organization = "nrg-digital"
    workspaces = {
      name = "infrastructure-nrg-shared-network-prod"
    }
  }
}

#####################
# Get Terraform State from infrastructure-nrg-shared-network Workspace
#####################
data "terraform_remote_state" "nrg_shared_network_infrastructure_core_workspace" {
  backend = "remote"
  config = {
    organization = "nrg-digital"
    workspaces = {
      name = "infrastructure-nrg-shared-network-core"
    }
  }
}

####################
# Get Terraform State from aws-service-acccount Workspace
####################
data "terraform_remote_state" "aws_service_account_workspace" {
  backend = "remote"
  config = {
    organization = "nrg-digital"
    workspaces = {
      name = "aws-service-account"
    }
  }
}

####################
# Assign s3 Bucket Policy for Genesys Purecloud bucket
####################
resource "aws_s3_bucket_policy" "s3_genesys_purecloud_policy" {
  bucket = aws_s3_bucket.nrg_pci_prod_genesys_purecloud.id
  policy = data.aws_iam_policy_document.nrg_pci_prod_s3_genesys_purecloud_policy_doc.json
}

####################
# Create s3 Bucket for Genesys Purecloud integration
####################
resource "aws_s3_bucket" "nrg_pci_prod_genesys_purecloud" {
  bucket        = "${local.ccoe_naming_standards.site}-s3-${local.environment}-${local.brand}-${local.project}-call-logs"
  force_destroy = true

  tags = merge(
    local.common_tags,
    {
      Name = "${local.common_name_prefix}-s3-call-logs"
    },
    {
      OWResourceName = "${local.ccoe_naming_standards.cloud_provider}-${local.common_name_prefix}-s3-call-logs"
    }
  )
}

####################
# Set s3 Bucket to Private ACL
####################
resource "aws_s3_bucket_acl" "nrg_pci_prod_genesys_purecloud" {
  bucket = aws_s3_bucket.nrg_pci_prod_genesys_purecloud.id
  acl    = "private"
}

####################
# Enable s3 versioning
####################
resource "aws_s3_bucket_versioning" "nrg_pci_prod_genesys_purecloud" {
  bucket = aws_s3_bucket.nrg_pci_prod_genesys_purecloud.id
  versioning_configuration {
    status = "Enabled"
  }
}

####################
# Set s3 server side encryption
####################
resource "aws_s3_bucket_server_side_encryption_configuration" "nrg_pci_prod_genesys_purecloud" {
  bucket = aws_s3_bucket.nrg_pci_prod_genesys_purecloud.id

  rule {
    apply_server_side_encryption_by_default {
      sse_algorithm = "AES256"
    }
  }
}

####################
# Create s3 public access block
####################
resource "aws_s3_bucket_public_access_block" "genesys_purecloud_public_block" {
  bucket = aws_s3_bucket.nrg_pci_prod_genesys_purecloud.id

  block_public_acls       = true
  block_public_policy     = true
  ignore_public_acls      = true
  restrict_public_buckets = false
}

####################
# Create Genesys PureCloud Role
####################
resource "aws_iam_role" "genesys_purecloud_role" {
  name               = "svc-nrg-pci-genesys-purecloud-integration-role-prod"
  description        = "NRG PCI Genesys PureCloud Integration Role"
  path               = "/"
  assume_role_policy = data.aws_iam_policy_document.genesys_purecloud_assume_role_policy.json

  tags = merge(local.common_tags, {
    Name = "${local.common_name_prefix}-s3-genesys-purecloud"
  })
}

resource "aws_iam_role_policy" "genesys_inline_policy" {
  name   = "NRG_PCI_GenesysPureCloud_Prod_S3_Access"
  policy = data.aws_iam_policy_document.nrg_pci_prod_genesys_purecloud_access.json
  role   = aws_iam_role.genesys_purecloud_role.id
}
