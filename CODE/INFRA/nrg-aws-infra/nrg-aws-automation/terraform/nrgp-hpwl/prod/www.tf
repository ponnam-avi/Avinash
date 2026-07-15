####################
# Assign s3 Bucket Policy for www static assets bucket
####################
resource "aws_s3_bucket_policy" "homeprotection_prod_nrgp_hwpl_s3_static_assets_bucket_policy" {
  bucket = aws_s3_bucket.homeprotection_prod_nrgp_hwpl_s3_static_assets.id
  policy = data.aws_iam_policy_document.nrgp_hpwl_s3_www_policy_doc.json
}

####################
# Create s3 Bucket for www site Static Assets
####################
resource "aws_s3_bucket" "homeprotection_prod_nrgp_hwpl_s3_static_assets" {
  bucket_prefix = "${local.s3_bucket_prefix}-${local.project}-${local.environment}-static-assets"
  force_destroy = true

  tags = merge(local.common_tags, {
    Name           = "${local.common_name_prefix}-s3-static-assets"
    OWResourceName = "${local.ccoe_naming_standards.cloud_provider}-${local.common_name_prefix}-s3-static-assets"
  })
}

resource "aws_s3_bucket_acl" "homeprotection_prod_nrgp_hwpl_s3_static_assets" {
  bucket = aws_s3_bucket.homeprotection_prod_nrgp_hwpl_s3_static_assets.bucket
  acl    = "private"
}

resource "aws_s3_bucket_server_side_encryption_configuration" "homeprotection_prod_nrgp_hwpl_s3_static_assets" {
  bucket = aws_s3_bucket.homeprotection_prod_nrgp_hwpl_s3_static_assets.bucket

  rule {
    apply_server_side_encryption_by_default {
      sse_algorithm = "AES256"
    }
  }
}

resource "aws_s3_bucket_lifecycle_configuration" "homeprotection_prod_nrgp_hwpl_s3_static_assets" {
  bucket = aws_s3_bucket.homeprotection_prod_nrgp_hwpl_s3_static_assets.bucket

  rule {
    id     = "static-assets"
    status = "Enabled"

    noncurrent_version_expiration {
      noncurrent_days = 21
    }
  }
}

resource "aws_s3_bucket_website_configuration" "homeprotection_prod_nrgp_hwpl_s3_static_assets" {
  bucket = aws_s3_bucket.homeprotection_prod_nrgp_hwpl_s3_static_assets.bucket

  index_document {
    suffix = "index.html"
  }
}

resource "aws_s3_bucket_versioning" "homeprotection_prod_nrgp_hwpl_s3_static_assets" {
  bucket = aws_s3_bucket.homeprotection_prod_nrgp_hwpl_s3_static_assets.bucket

  versioning_configuration {
    status = "Enabled"
  }
}
