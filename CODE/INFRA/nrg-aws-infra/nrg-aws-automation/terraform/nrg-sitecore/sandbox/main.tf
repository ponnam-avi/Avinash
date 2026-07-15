provider "aws" {
  region              = local.aws_region
  allowed_account_ids = [local.aws_account_id.nrg_sandbox]
  assume_role {
    role_arn     = "arn:aws:iam::${local.aws_account_id.nrg_sandbox}:role/TerraformCloudExecutionRole"
    session_name = "svc-terraform-cloud"
  }
}

####################
# Get Terraform State from infrastructure-nrg-sandbox Workspace
####################
data "terraform_remote_state" "nrg_sandbox_infrastructure_workspace" {
  backend = "remote"
  config = {
    organization = "nrg-digital"
    workspaces = {
      name = "infrastructure-nrg-sandbox"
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
      name = "infrastructure-nrg-shared-network-sandbox"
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
# Get reference to VPC from Terraform Cloud state
#
# Note: vpc_id is used throughout project
####################
data "aws_vpc" "nrg_sandbox_vpc" {
  id = data.terraform_remote_state.nrg_sandbox_infrastructure_workspace.outputs.vpc_id
}

####################
# Create s3 Bucket folder for project related artifacts from SAM (e.g. Lambda's and CloudFormation Templates)
# This s3 Bucket is created in the nrg-sandbox project
####################
resource "aws_s3_bucket_object" "project_folder" {
  bucket       = data.terraform_remote_state.nrg_sandbox_infrastructure_workspace.outputs.s3_sam_bucket_id
  acl          = "private"
  key          = "${local.project}/"
  content_type = "application/x-directory"
}

####################
# Create s3 Bucket Policy
####################
resource "aws_s3_bucket_policy" "s3_logs_policy" {
  bucket = aws_s3_bucket.nrg_sitecore_logs.id
  policy = data.aws_iam_policy_document.s3_logs_policy_doc.json
}

####################
# Create s3 Bucket for logs
####################
resource "aws_s3_bucket" "nrg_sitecore_logs" {
  bucket        = "${local.ccoe_naming_standards.site}-s3-${local.environment}-${local.brand}-${local.project}-logs"
  acl           = "private"
  force_destroy = true

  lifecycle_rule {
    id      = "static-assets"
    enabled = true

    noncurrent_version_expiration {
      days = 21
    }
  }

  server_side_encryption_configuration {
    rule {
      apply_server_side_encryption_by_default {
        sse_algorithm = "AES256"
      }
    }
  }

  tags = merge(
    local.common_tags,
    {
      Name           = "${local.common_name_prefix}-s3-logs"
      OWResourceName = "${local.ccoe_naming_standards.cloud_provider}-${local.common_name_prefix}-s3-logs"
    }
  )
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
module "sitecore_ec2_iam_role_sandbox" {
  source = "../../modules/cross-account-role"
  providers = {
    aws = aws
  }

  role_name        = "svc-nrg-nrg-sitecore-ec2-iam-role-sandbox"
  role_description = "NRG Sitecore ec2 IAM Role"

  trusted_arns = [
    "ec2.amazonaws.com"
  ]
  policy_type          = local.policy_type
  managed_policy_names = []
  inline_policies = {
    NRG_NRG_Sitecore_Sandbox_ec2_Cloudwatch_Access = data.aws_iam_policy_document.nrg_sandbox_ec2_cloudwatch_access.json
    NRG_NRG_Sitecore_Sandbox_ec2_Access            = data.aws_iam_policy_document.nrg_sandbox_ec2_access.json
    NRG_NRG_Sitecore_Sandbox_KMS_Access            = data.aws_iam_policy_document.nrg_sitecore_kms_access.json
    NRG_NRG_Sitecore_Sandbox_SecretsManager_access = data.aws_iam_policy_document.nrg_sitecore_secrets_manager_access.json
  }
}

####################
# Invoke Module to create Enhanced Monitoring Role for RDS
####################
module "nrg_rds_enhanced_monitoring_role_sandbox" {
  source = "../../modules/cross-account-role"
  providers = {
    aws = aws
  }

  role_name        = "${local.company}-${local.brand}-${local.project}-rds-enhanced-monitoring-role-${local.environment}"
  role_description = "NRG Sitecore Sandbox Account RDS Enhanced Monitoring Role"

  trusted_arns = [
    "monitoring.rds.amazonaws.com"
  ]
  policy_type          = local.policy_type
  managed_policy_names = ["service-role/AmazonRDSEnhancedMonitoringRole"]
  inline_policies      = {}
}
