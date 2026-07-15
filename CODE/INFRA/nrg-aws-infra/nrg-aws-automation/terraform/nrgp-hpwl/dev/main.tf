provider "aws" {
  region              = local.aws_region
  allowed_account_ids = [local.aws_account_id.homeprotection_dev]
  assume_role {
    role_arn     = "arn:aws:iam::${local.aws_account_id.homeprotection_dev}:role/TFC-Dev"
    session_name = "svc-terraform-cloud"
  }
}

####################
# Get Terraform state from infrastructure-homeprotection-dev workspace
####################
data "terraform_remote_state" "infrastructure_homeprotection_dev" {
  backend = "remote"
  config = {
    organization = "nrg-digital"
    workspaces = {
      name = "infrastructure-homeprotection-dev"
    }
  }
}

####################
# Get Terraform State from infrastructure-nrg-shared-network-core Workspace
####################
data "terraform_remote_state" "nrg_shared_network_infrastructure_workspace_core" {
  backend = "remote"
  config = {
    organization = "nrg-digital"
    workspaces = {
      name = "infrastructure-nrg-shared-network-core"
    }
  }
}

####################
# Get Terraform State from infrastructure-nrg-shared-network-dev Workspace
####################
data "terraform_remote_state" "nrg_shared_network_infrastructure_workspace_dev" {
  backend = "remote"
  config = {
    organization = "nrg-digital"
    workspaces = {
      name = "infrastructure-nrg-shared-network-dev"
    }
  }
}

####################
# Create s3 Bucket folder for project related artifacts from SAM (e.g. Lambda's and CloudFormation Templates)
# This s3 Bucket is created in the infrastructure-homeprotection-dev project
####################
resource "aws_s3_object" "homeprotection_dev_nrgp_hpwl_project_folder" {
  bucket       = data.terraform_remote_state.infrastructure_homeprotection_dev.outputs.s3_sam_bucket_id
  acl          = "private"
  key          = "${local.project}/"
  content_type = "application/x-directory"
}

####################
# Create SES sender email identity
####################
resource "aws_ses_email_identity" "customer_care" {
  email = local.customer_care_email
}

####################
# Create CloudWatch log group for payment consent records
####################
resource "aws_cloudwatch_log_group" "nrgp_hpwl_payment_consent_log_group" {
  name              = "${local.brand}-${local.project}-${local.environment}-payment-consent-log-group"
  retention_in_days = 0

  tags = merge(local.common_tags, {
    Name = "${local.common_name_prefix}-payment-consent-log-group"
  })
}
