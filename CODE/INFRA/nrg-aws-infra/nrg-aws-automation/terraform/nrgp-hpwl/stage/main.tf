provider "aws" {
  region              = local.aws_region
  allowed_account_ids = [local.aws_account_id.homeprotection_stage]
  assume_role {
    role_arn     = "arn:aws:iam::${local.aws_account_id.homeprotection_stage}:role/TFC-Stage"
    session_name = "svc-terraform-cloud"
  }
}

####################
# Get Terraform state from infrastructure-homeprotection-stage workspace
####################
data "terraform_remote_state" "infrastructure_homeprotection_stage" {
  backend = "remote"
  config = {
    organization = "nrg-digital"
    workspaces = {
      name = "infrastructure-homeprotection-stage"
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
# Get Terraform State from infrastructure-nrg-shared-network-stage Workspace
####################
data "terraform_remote_state" "nrg_shared_network_infrastructure_workspace_stage" {
  backend = "remote"
  config = {
    organization = "nrg-digital"
    workspaces = {
      name = "infrastructure-nrg-shared-network-stage"
    }
  }
}

####################
# Create s3 Bucket folder for project related artifacts from SAM (e.g. Lambda's and CloudFormation Templates)
# This s3 Bucket is created in the infrastructure-homeprotection-stage project
####################
resource "aws_s3_object" "homeprotection_stage_nrgp_hpwl_project_folder" {
  bucket       = data.terraform_remote_state.infrastructure_homeprotection_stage.outputs.s3_sam_bucket_id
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
