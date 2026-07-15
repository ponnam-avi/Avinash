####################
# Get handle do account canonical user id
####################
data "aws_canonical_user_id" "current" {}

####################
# Get Terraform State from infrastructure-nrg-dev Workspace
####################
data "terraform_remote_state" "nrg_dev_infrastructure_workspace" {
  backend = "remote"
  config = {
    organization = "nrg-digital"
    workspaces = {
      name = "infrastructure-nrg-dev"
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
      name = "infrastructure-nrg-shared-network-dev"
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
# Get Terraform State from terraform-cloud-user Workspace
####################
data "terraform_remote_state" "terraform_cloud_user_workspace" {
  backend = "remote"
  config = {
    organization = "nrg-digital"
    workspaces = {
      name = "terraform-cloud-user"
    }
  }
}

####################
# Get reference to VPC from Terraform Cloud state
#
# Note: vpc_id is used throughout project
####################
data "aws_vpc" "nrg_dev_vpc" {
  id = data.terraform_remote_state.nrg_dev_infrastructure_workspace.outputs.vpc_id
}

####################
# Create s3 Bucket folder for project related artifacts from SAM (e.g. Lambda's and CloudFormation Templates)
# This s3 Bucket is created in the nrg-dev project
####################
resource "aws_s3_object" "project_folder" {
  bucket       = data.terraform_remote_state.nrg_dev_infrastructure_workspace.outputs.s3_sam_bucket_id
  acl          = "private"
  key          = "${local.project}/"
  content_type = "application/x-directory"
}

####################
# Create s3 Bucket Policy
####################
resource "aws_s3_bucket_policy" "s3_logs_policy" {
  bucket = aws_s3_bucket.nrg_dev_sitecore_logs.id
  policy = data.aws_iam_policy_document.s3_logs_policy_doc.json
}

####################
# Create s3 Bucket for Logging
####################
resource "aws_s3_bucket" "nrg_dev_sitecore_logs" {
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
# Set s3 Bucket Ownership Controls for Logging
####################
resource "aws_s3_bucket_ownership_controls" "nrg_dev_sitecore_logs" {
  bucket = aws_s3_bucket.nrg_dev_sitecore_logs.id
  rule {
    object_ownership = "ObjectWriter"
  }
}

####################
# Set s3 Bucket ACL for Logging
####################
resource "aws_s3_bucket_acl" "nrg_dev_sitecore_logs" {
  bucket = aws_s3_bucket.nrg_dev_sitecore_logs.id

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
  depends_on = [aws_s3_bucket_ownership_controls.nrg_dev_sitecore_logs]
}

####################
# Set s3 Bucket Versioning for Logging
####################
resource "aws_s3_bucket_versioning" "nrg_dev_sitecore_logs" {
  bucket = aws_s3_bucket.nrg_dev_sitecore_logs.id
  versioning_configuration {
    status = "Disabled"
  }
}

####################
# Set s3 Lifecycle Policy for Logging
####################
resource "aws_s3_bucket_lifecycle_configuration" "nrg_dev_sitecore_logs" {
  bucket = aws_s3_bucket.nrg_dev_sitecore_logs.id

  rule {
    id     = "logs"
    status = "Enabled"

    noncurrent_version_expiration {
      noncurrent_days = 21
    }
  }
}

####################
# Set s3 Server Side Encryption for Logging
####################
resource "aws_s3_bucket_server_side_encryption_configuration" "nrg_dev_sitecore_logs" {
  bucket = aws_s3_bucket.nrg_dev_sitecore_logs.id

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
  ip_addresses       = data.terraform_remote_state.nrg_shared_network_infrastructure_core_workspace.outputs.waf_nrg_ip_list
}

####################
# Invoke Module to create NRG Sitecore ec2 IAM Role
####################
module "sitecore_ec2_iam_role_dev" {
  source = "./modules/cross-account-role"
  providers = {
    aws = aws
  }

  role_name        = "svc-nrg-nrg-sitecore-ec2-iam-role-dev"
  role_description = "NRG Sitecore ec2 IAM Role"

  trusted_arns = [
    "ec2.amazonaws.com"
  ]
  policy_type          = local.policy_type
  managed_policy_names = []
  inline_policies = {
    NRG_NRG_Sitecore_Dev_ec2_Cloudwatch_Access = data.aws_iam_policy_document.nrg_dev_ec2_cloudwatch_access.json
    NRG_NRG_Sitecore_Dev_ec2_Access            = data.aws_iam_policy_document.nrg_dev_ec2_access.json
    NRG_NRG_Sitecore_Dev_KMS_Access            = data.aws_iam_policy_document.nrg_sitecore_kms_access.json
    NRG_NRG_Sitecore_Dev_SecretsManager_access = data.aws_iam_policy_document.nrg_sitecore_secrets_manager_access.json
  }
}

####################
# Invoke Module to create Enhanced Monitoring Role for RDS
####################
module "nrg_rds_enhanced_monitoring_role_dev" {
  source = "./modules/cross-account-role"
  providers = {
    aws = aws
  }

  role_name        = "${local.company}-${local.brand}-${local.project}-rds-enhanced-monitoring-role-${local.environment}"
  role_description = "NRG Sitecore Dev Account RDS Enhanced Monitoring Role"

  trusted_arns = [
    "monitoring.rds.amazonaws.com"
  ]
  policy_type          = local.policy_type
  managed_policy_names = ["service-role/AmazonRDSEnhancedMonitoringRole"]
  inline_policies      = {}
}
