####################
# Get Terraform State from  infrastructure-nrg-datalake-sandbox Workspace
####################
data "terraform_remote_state" "nrg_datalake_sandbox_infrastructure_workspace" {
  backend = "remote"
  config = {
    organization = "nrg-digital"
    workspaces = {
      name = "infrastructure-nrg-datalake-sandbox"
    }
  }
}

####################
# Get Terraform State from nrg-datalake-sandbox
####################
data "terraform_remote_state" "nrg_datalake_sandbox" {
  backend = "remote"
  config = {
    organization = "nrg-digital"
    workspaces = {
      name = "nrg-datalake-sandbox"
    }
  }
}

####################
# Initialize variables from Databricks provider
####################

####################
# Retrieve Databricks IAM assume role policy
####################
data "databricks_aws_assume_role_policy" "provided_assume_role_policy" {
  external_id = local.databricks_credentials.account_id
}

####################
# Retrieve Databricks S3 bucket policy
####################
data "databricks_aws_bucket_policy" "provided_bucket_policy" {
  bucket = module.databricks_poc_root_s3_bucket.s3_bucket_id
}

# Create AWS resources needed for Databricks workspace

####################
# Create root bucket for DBFS workspace storage
####################
module "databricks_poc_root_s3_bucket" {
  source        = "terraform-aws-modules/s3-bucket/aws"
  bucket_prefix = "${local.s3_bucket_prefix}-${local.project}-${local.environment}-ws-"
  acl           = "private"
  force_destroy = true

  server_side_encryption_configuration = {
    rule = {
      apply_server_side_encryption_by_default = {
        sse_algorithm = "AES256"
      }
    }
  }

  # S3 bucket-level Public Access Block configuration
  block_public_acls       = true
  block_public_policy     = true
  ignore_public_acls      = true
  restrict_public_buckets = true

  tags = merge(local.common_tags, {
    Name = "${local.common_name_prefix}-s3-workspace-root"
  })
}

####################
# Assign Databricks bucket policy to root bucket
####################
resource "aws_s3_bucket_policy" "root_bucket_policy" {
  bucket = module.databricks_poc_root_s3_bucket.s3_bucket_id
  policy = data.databricks_aws_bucket_policy.provided_bucket_policy.json
}

data "databricks_aws_crossaccount_policy" "provided_crossaccount_policy" {
}

####################
# Create cross-account IAM Role for Databricks to assume into
####################
resource "aws_iam_role" "cross_account_role" {
  name               = "${local.company}-${local.brand}-${local.project}-mws-crossaccount-role-${local.environment}"
  assume_role_policy = data.databricks_aws_assume_role_policy.provided_assume_role_policy.json

  tags = merge(local.common_tags, {
    Name = "${local.common_name_prefix}-cross-account-role"
  })

}

####################
# Create and assign Databricks provided cross-account policy to cross-account role
####################
resource "aws_iam_role_policy" "databricks_cross_account_policy" {
  name   = "${local.company}-${local.brand}-${local.project}-mws-crossaccount-policy-${local.environment}"
  role   = aws_iam_role.cross_account_role.id
  policy = data.aws_iam_policy_document.combined.json
}

/* These configurations are in Public Preview for PrivateLink access

####################
# Create and associate S3 VPC Endpoint
####################
resource "aws_vpc_endpoint" "s3" {
  vpc_id          = data.terraform_remote_state.nrg_datalake_sandbox_infrastructure_workspace.outputs.vpc_id
  route_table_ids = module.vpc.private_route_table_ids
  service_name    = "com.amazonaws.${var.region}.s3"
  vpc_endpoint_type = "Gateway"
}

####################
# Create and associate STS VPC Endpoint
####################
resource "aws_vpc_endpoint" "sts" {
  vpc_id              = data.terraform_remote_state.nrg_datalake_sandbox_infrastructure_workspace.outputs.vpc_id
  service_name        = "com.amazonaws.${var.region}.sts"
  vpc_endpoint_type   = "Interface"
  subnet_ids          = data.terraform_remote_state.nrg_datalake_sandbox_infrastructure_workspace.private_subnets.app_subnets
  security_group_ids  = [data.terraform_remote_state.nrg_datalake_sandbox_infrastructure_workspace.outputs]
  private_dns_enabled = true
}

####################
# Create and associate Kinesis VPC Endpoint
####################
resource "aws_vpc_endpoint" "kinesis-streams" {
  vpc_id             = data.terraform_remote_state.nrg_datalake_sandbox_infrastructure_workspace.outputs.vpc_id
  service_name       = "com.amazonaws.${var.region}.kinesis-streams"
  vpc_endpoint_type  = "Interface"
  subnet_ids         = data.terraform_remote_state.nrg_datalake_sandbox_infrastructure_workspace.private_subnets.app_subnets
  security_group_ids = [data.terraform_remote_state.nrg_datalake_sandbox_infrastructure_workspace.outputs]
  private_dns_enabled = true
}
*/

# Configure Databricks workspace with AWS resources

####################
# Configure workspace to use the customer managed VPC
####################
resource "databricks_mws_networks" "configuration" {
  provider           = databricks.mws
  account_id         = local.databricks_credentials.account_id
  network_name       = "${local.common_name_prefix}-network"
  security_group_ids = [aws_security_group.databricks_app_sg.id]
  subnet_ids         = values(data.terraform_remote_state.nrg_datalake_sandbox_infrastructure_workspace.outputs.app_subnets)
  vpc_id             = data.terraform_remote_state.nrg_datalake_sandbox_infrastructure_workspace.outputs.vpc_id
}

####################
# Configure workspace DBFS storage with root bucket
####################
resource "databricks_mws_storage_configurations" "configuration" {
  provider                   = databricks.mws
  account_id                 = local.databricks_credentials.account_id
  bucket_name                = module.databricks_poc_root_s3_bucket.s3_bucket_id
  storage_configuration_name = "${local.common_name_prefix}-storage"
}

####################
# Configure workspace access to AWS account with the cross-account IAM role
####################
resource "databricks_mws_credentials" "configuration" {
  provider         = databricks.mws
  account_id       = local.databricks_credentials.account_id
  role_arn         = aws_iam_role.cross_account_role.arn
  credentials_name = "${local.common_name_prefix}-credentials"
  depends_on       = [aws_iam_role_policy.databricks_cross_account_policy]
}


####################
# Configure workspace to keep traffic private to customer managed VPC
# Feature is in Private Preview
####################
/*
resource "databricks_mws_private_access_settings" "configuration" {
  account_id                   = var.databricks_account_id
  private_access_settings_name = "Private Access Settings for ${data.terraform_remote_state.nrg_datalake_sandbox_infrastructure_workspace.outputs.vpc_id}"
  public_access_enabled        = false
  region                       = local.aws_region
}
*/

####################
# Provision Databricks workspace with configurations
####################
resource "databricks_mws_workspaces" "configuration" {
  provider                 = databricks.mws
  account_id               = local.databricks_credentials.account_id
  aws_region               = local.aws_region
  workspace_name           = "${local.common_name_prefix}-workspace"
  deployment_name          = local.project
  credentials_id           = databricks_mws_credentials.configuration.credentials_id
  storage_configuration_id = databricks_mws_storage_configurations.configuration.storage_configuration_id
  network_id               = databricks_mws_networks.configuration.network_id
  # private_access_settings_id = databricks_mws_private_access_settings.configuration.private_access_settings_id
}
