####################
# Create s3 Bucket for Hawkeye DEV (Function is to store Hawkeye statements)
# This s3 bucket is for Hawkeye application to store broker and commission statements
####################

resource "aws_s3_bucket" "hawkeye_devbucket" {
  bucket = "${local.ccoe_naming_standards.site}-s3-nrg-${local.environment}-${local.project}-hawkeye-statements"

  tags = merge(
    local.common_tags,
    {
      Name           = "${local.company}-${local.brand}-${local.project}-${local.environment}-s3"
      OWResourceName = "${local.company}-${local.brand}-${local.project}-${local.environment}-s3"
    }
  )
}

##########################################
# Set s3 Bucket ACL for site static assets
##########################################
resource "aws_s3_bucket_acl" "hawkeye_devbucket_acl" {
  depends_on = [aws_s3_bucket_ownership_controls.hawkeye_devbucket_ownership_controls]
  bucket = aws_s3_bucket.hawkeye_devbucket.id
  acl    = "private"
}

resource "aws_s3_bucket_ownership_controls" "hawkeye_devbucket_ownership_controls" {
  bucket = aws_s3_bucket.hawkeye_devbucket.id
  rule {
    object_ownership = "BucketOwnerEnforced"
  }
}

####################
# Set s3 Bucket Versioning for site static assets
####################
resource "aws_s3_bucket_versioning" "hawkeye_devbucket_versioning" {
  bucket = aws_s3_bucket.hawkeye_devbucket.id
  versioning_configuration {
    status = "Enabled"
  }
}
