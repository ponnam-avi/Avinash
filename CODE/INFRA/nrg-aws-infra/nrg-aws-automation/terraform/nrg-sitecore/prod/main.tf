provider "aws" {
  region              = local.aws_region
  allowed_account_ids = [local.aws_account_id.nrg_prod]
  assume_role {
    role_arn     = "arn:aws:iam::${local.aws_account_id.nrg_prod}:role/TerraformCloudExecutionRole"
    session_name = "svc-terraform-cloud"
  }
}

####################
# Get handle do account canonical user id
####################
data "aws_canonical_user_id" "current" {}

####################
# Get Terraform State from infrastructure-nrg-prod Workspace
####################
data "terraform_remote_state" "nrg_prod_infrastructure_workspace" {
  backend = "remote"
  config = {
    organization = "nrg-digital"
    workspaces = {
      name = "infrastructure-nrg-prod"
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
      name = "infrastructure-nrg-shared-network"
    }
  }
}

####################
# Get Terraform State from nrg-shared-wintel Workspace to reference Active Directory settings
####################
data "terraform_remote_state" "nrg_shared_wintel_workspace" {
  backend = "remote"
  config = {
    organization = "nrg-digital"
    workspaces = {
      name = "nrg-shared-wintel"
    }
  }
}

####################
# Get Terraform State from nrg-shared-ssl-certs Workspace
####################
data "terraform_remote_state" "nrg_shared_ssl_certs_workspace" {
  backend = "remote"
  config = {
    organization = "nrg-digital"
    workspaces = {
      name = "nrg-shared-ssl-certs"
    }
  }
}

####################
# Get reference to VPC from Terraform Cloud state
#
# Note: vpc_id is used throughout project
####################
data "aws_vpc" "nrg_prod_vpc" {
  id = data.terraform_remote_state.nrg_prod_infrastructure_workspace.outputs.vpc_id
}

####################
# Create s3 Bucket folder for project related artifacts from SAM (e.g. Lambda's and CloudFormation Templates)
# This s3 Bucket is created in the nrg-prod project
####################
resource "aws_s3_bucket_object" "project_folder" {
  bucket       = data.terraform_remote_state.nrg_prod_infrastructure_workspace.outputs.s3_sam_bucket_id
  acl          = "private"
  key          = "${local.project}/"
  content_type = "application/x-directory"
}

####################
# Create s3 Bucket Policy
####################
resource "aws_s3_bucket_policy" "s3_logs_policy" {
  bucket = aws_s3_bucket.nrg_prod_sitecore_logs.id
  policy = data.aws_iam_policy_document.s3_logs_policy_doc.json
}

####################
# Create s3 Bucket for logs
####################
resource "aws_s3_bucket" "nrg_prod_sitecore_logs" {
  bucket        = "${local.ccoe_naming_standards.site}-s3-${local.environment}-${local.brand}-${local.project}-logs"
  force_destroy = true

  tags = merge(
    local.common_tags,
    {
      Name           = "${local.common_name_prefix}-s3-logs"
      OWResourceName = "${local.ccoe_naming_standards.cloud_provider}-${local.common_name_prefix}-s3-logs"
    }
  )
}

####################
# Set s3 Bucket ACL for Logs
####################
resource "aws_s3_bucket_acl" "nrg_prod_sitecore_logs" {
  bucket = aws_s3_bucket.nrg_prod_sitecore_logs.id
  # acl    = "private"
  access_control_policy {
    grant {
      grantee {
        id   = data.aws_canonical_user_id.current.id
        type = "CanonicalUser"
      }
      permission = "FULL_CONTROL"
    }

    # Grant AWS awslogsdelivery service rights to write cloudfront logs to s3 bucket
    # Ref. https://docs.aws.amazon.com/AmazonCloudFront/latest/DeveloperGuide/AccessLogs.html
    grant {
      grantee {
        id   = "c4c1ede66af53448b93c283ce9448c4ba468c9432aa01d700d3878632f77d2d0"
        type = "CanonicalUser"
      }
      permission = "FULL_CONTROL"
    }

    owner {
      id = data.aws_canonical_user_id.current.id
    }
  }

}

####################
# Set s3 Bucket Versioning for Logs
####################
resource "aws_s3_bucket_versioning" "nrg_prod_sitecore_logs" {
  bucket = aws_s3_bucket.nrg_prod_sitecore_logs.id
  versioning_configuration {
    status = "Disabled"
  }
}

####################
# Set s3 Lifecycle Policy for Logs
####################
resource "aws_s3_bucket_lifecycle_configuration" "nrg_prod_sitecore_logs" {
  bucket = aws_s3_bucket.nrg_prod_sitecore_logs.id

  rule {
    id     = "logs"
    status = "Enabled"

    noncurrent_version_expiration {
      noncurrent_days = 21
    }
  }
}

####################
# Set s3 Server Side Encryption for Logs
####################
resource "aws_s3_bucket_server_side_encryption_configuration" "nrg_prod_sitecore_logs" {
  bucket = aws_s3_bucket.nrg_prod_sitecore_logs.id

  rule {
    apply_server_side_encryption_by_default {
      sse_algorithm = "AES256"
    }
  }
}

####################
# Invoke Module to create WAF for CloudFront Distribution
####################
module "nrg_sitecore_www_sites_cloudfront" {
  source = "../../modules/waf"

  common_name_prefix = "${local.common_name_prefix}-cloudfront"
  common_tags        = local.common_tags
  description        = "Sitecore Cloudfront WAF ACL"
  scope              = "CLOUDFRONT"
  ip_address_version = "IPV4"
  ip_addresses       = data.terraform_remote_state.nrg_shared_network_infrastructure_workspace.outputs.waf_nrg_ip_list
}

####################
# Invoke Module to create NRG Sitecore ec2 IAM Role
####################
module "sitecore_ec2_iam_role_prod" {
  source = "../../modules/cross-account-role"
  providers = {
    aws = aws
  }

  role_name        = "svc-nrg-nrg-sitecore-ec2-iam-role-${local.environment}"
  role_description = "NRG Sitecore ec2 IAM Role"

  trusted_arns = [
    "ec2.amazonaws.com"
  ]
  policy_type          = local.policy_type
  managed_policy_names = []
  inline_policies = {
    NRG_NRG_Sitecore_Prod_ec2_Cloudwatch_Access = data.aws_iam_policy_document.nrg_sitecore_ec2_cloudwatch_access.json
    NRG_NRG_Sitecore_Prod_ec2_Access            = data.aws_iam_policy_document.nrg_sitecore_ec2_access.json
    NRG_NRG_Sitecore_Prod_KMS_Access            = data.aws_iam_policy_document.nrg_sitecore_kms_access.json
    NRG_NRG_Sitecore_Prod_SecretsManager_access = data.aws_iam_policy_document.nrg_sitecore_secrets_manager_access.json
  }
}

####################
# Invoke Module to create Enhanced Monitoring Role for RDS
####################
module "nrg_rds_enhanced_monitoring_role_prod" {
  source = "../../modules/cross-account-role"
  providers = {
    aws = aws
  }

  role_name        = "${local.company}-${local.brand}-${local.project}-rds-enhanced-monitoring-role-${local.environment}"
  role_description = "NRG Sitecore Prod Account RDS Enhanced Monitoring Role"

  trusted_arns = [
    "monitoring.rds.amazonaws.com"
  ]
  policy_type          = local.policy_type
  managed_policy_names = ["service-role/AmazonRDSEnhancedMonitoringRole"]
  inline_policies      = {}
}
