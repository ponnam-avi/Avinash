####################
# Create s3 Bucket for SAM (Lambda's and CloudFormation Templates)
# This s3 bucket is for the entire brand to store cloud resources for Serverless development
####################
resource "aws_s3_bucket" "nrg_sam_artifacts" {
  bucket        = "${local.ccoe_naming_standards.site}-s3-${local.environment}-${local.brand}-sam-artifacts"
  force_destroy = false

  tags = merge(
    local.common_tags,
    {
      Name           = "${local.common_name_prefix}-s3-sam-artifacts"
      OWResourceName = "${local.common_name_prefix}-s3-sam-artifacts"
    }
  )
}

####################
# Set s3 Bucket ACL for SAM Artifacts
####################
resource "aws_s3_bucket_acl" "nrg_sam_artifacts" {
  bucket = aws_s3_bucket.nrg_sam_artifacts.id
  acl    = "private"
}

####################
# Set s3 Bucket Versioning for SAM Artifacts
####################
resource "aws_s3_bucket_versioning" "nrg_sam_artifacts" {
  bucket = aws_s3_bucket.nrg_sam_artifacts.id
  versioning_configuration {
    status = "Disabled"
  }
}

####################
# Set s3 Lifecycle Policy for SAM Artifacts
####################
resource "aws_s3_bucket_lifecycle_configuration" "nrg_sam_artifacts" {
  bucket = aws_s3_bucket.nrg_sam_artifacts.id

  rule {
    id     = "sam-artifacts"
    status = "Enabled"

    noncurrent_version_expiration {
      noncurrent_days = 30
    }
  }

  rule {
    id     = "incomplete-multipart-uploads"
    status = "Enabled"
    filter {
      prefix = ""
    }
    abort_incomplete_multipart_upload {
      days_after_initiation = 7
    }
  }
}

####################
# Set s3 Server Side Encryption for SAM Artifacts
####################
resource "aws_s3_bucket_server_side_encryption_configuration" "nrg_sam_artifacts" {
  bucket = aws_s3_bucket.nrg_sam_artifacts.id

  rule {
    apply_server_side_encryption_by_default {
      sse_algorithm = "AES256"
    }
  }
}

####################
# Create s3 public access block
####################
resource "aws_s3_bucket_public_access_block" "nrg_sam_public_block" {
  bucket = aws_s3_bucket.nrg_sam_artifacts.id

  block_public_acls       = true
  block_public_policy     = true
  ignore_public_acls      = true
  restrict_public_buckets = true
}

####################
# AEM Project (Adobe Experience Manager)
# Create new s3 Bucket folder for AEM software packages used during initial environment provisioning in nrg-aem/prod project. 
####################
resource "aws_s3_bucket_object" "aem_premium_brand_project_folder" {
  bucket       = aws_s3_bucket.nrg_sam_artifacts.id
  acl          = "private"
  key          = "${local.aem_premium_brand_software_folder}/"
  content_type = "application/x-directory"
}

####################
# AEM Project (Adobe Experience Manager)
# Create new s3 Bucket folder for AEM software packages used during initial environment provisioning in nrg-mb-aem/prod project. 
####################
resource "aws_s3_bucket_object" "aem_multi_brand_project_folder" {
  bucket       = aws_s3_bucket.nrg_sam_artifacts.id
  acl          = "private"
  key          = "${local.aem_multi_brand_software_folder}/"
  content_type = "application/x-directory"
}

####################
# Invoke Module to create CloudWatch log role for VPC flow logs
####################
module "nrg_cloudwatch_role_prod" {
  source = "../../modules/cross-account-role"

  role_name        = "${local.company}-${local.brand}-cloudwatch-log-role-${local.environment}"
  role_description = "NRG Prod Account CloudWatch Log Role"

  trusted_arns = [
    "vpc-flow-logs.amazonaws.com"
  ]
  policy_type          = local.policy_type
  managed_policy_names = []
  inline_policies = {
    NRG_GMD_Dev_CloudWatch_Log_Access = data.aws_iam_policy_document.nrg_cloudwatch_log_access.json
  }
}

####################
# Enable VPC Flow Logs
####################
resource "aws_flow_log" "nrg_prod" {
  iam_role_arn    = module.nrg_cloudwatch_role_prod.role_arn
  log_destination = aws_cloudwatch_log_group.nrg_prod.arn
  traffic_type    = "ALL"
  vpc_id          = aws_vpc.nrg_prod_vpc.id

  tags = merge(
    local.common_tags,
    {
      Name           = "${local.common_name_prefix}-flow-logs"
      OWResourceName = "${local.common_name_prefix}-flow-logs"
    }
  )
}

####################
# Create CloudWatch Log Group
####################
resource "aws_cloudwatch_log_group" "nrg_prod" {
  name              = "${local.brand}-${local.environment}-vpc-log-group"
  retention_in_days = local.log_group.default_retention
}
