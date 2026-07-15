####################
# Create s3 Bucket for SAM (Lambda's and CloudFormation Templates)
# This s3 bucket is for the entire brand to store cloud resources for Serverless development
####################
resource "aws_s3_bucket" "nrg_sam_artifacts" {
  bucket        = "${local.ccoe_naming_standards.site}-s3-${local.environment}-${local.brand}-sam-artifacts"
  acl           = "private"
  force_destroy = false

  server_side_encryption_configuration {
    rule {
      apply_server_side_encryption_by_default {
        sse_algorithm = "AES256"
      }
    }
  }

  lifecycle_rule {
    id      = "sam-artifacts"
    enabled = true

    noncurrent_version_expiration {
      days = 30
    }
  }

  lifecycle_rule {
    id      = "incomplete-multipart-uploads"
    enabled = true

    prefix                                 = ""
    abort_incomplete_multipart_upload_days = 7

  }

  tags = merge(local.common_tags, {
    Name = "${local.common_name_prefix}-s3-sam-artifacts"
  })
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
# Create s3 Bucket folder for AEM software packages used during initial environment provisioning in nrg-aem/stage project.
####################
resource "aws_s3_bucket_object" "aem_premium_brand_project_folder" {
  bucket       = aws_s3_bucket.nrg_sam_artifacts.id
  acl          = "private"
  key          = "${local.aem_premium_brand_software_folder}/"
  content_type = "application/x-directory"
}

####################
# AEM Project (Adobe Experience Manager)
# Create s3 Bucket folder for AEM software packages used during initial environment provisioning in nrg-mb-aem/stage project.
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
module "nrg_cloudwatch_role_dev" {
  source = "../../modules/cross-account-role"

  role_name        = "${local.company}-${local.brand}-cloudwatch-log-role-${local.environment}"
  role_description = "NRG Dev Account CloudWatch Log Role"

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
resource "aws_flow_log" "nrg_stage" {
  iam_role_arn    = module.nrg_cloudwatch_role_dev.role_arn
  log_destination = aws_cloudwatch_log_group.nrg_stage.arn
  traffic_type    = "ALL"
  vpc_id          = aws_vpc.nrg_stage_vpc.id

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
resource "aws_cloudwatch_log_group" "nrg_stage" {
  name              = "${local.brand}-${local.environment}-vpc-log-group"
  retention_in_days = local.log_group.default_retention
}
