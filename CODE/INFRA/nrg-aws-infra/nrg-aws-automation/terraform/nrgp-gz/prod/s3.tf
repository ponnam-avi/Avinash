####################
# Create product assets S3 bucket for Goal Zero
####################
resource "aws_s3_bucket" "nrg_nrgp_gz_prod_product_assets_bucket" {
  bucket_prefix = "${local.common_name_prefix}-product-assets"
  force_destroy = true

  tags = merge(
    local.common_tags,
    {
      Name           = "${local.common_name_prefix}-product-assets"
      OWResourceName = "${local.resource_name_prefix}-s3-product-assets"
    }
  )
}

resource "aws_s3_bucket_ownership_controls" "nrg_nrgp_gz_prod_product_assets_bucket_ownership" {
  bucket = aws_s3_bucket.nrg_nrgp_gz_prod_product_assets_bucket.bucket

  rule {
    object_ownership = "ObjectWriter"
  }
}

resource "aws_s3_bucket_acl" "nrg_nrgp_gz_prod_product_assets_bucket" {
  bucket     = aws_s3_bucket.nrg_nrgp_gz_prod_product_assets_bucket.bucket
  acl        = "private"
  depends_on = [aws_s3_bucket_ownership_controls.nrg_nrgp_gz_prod_product_assets_bucket_ownership]
}

resource "aws_s3_bucket_policy" "nrg_nrgp_gz_prod_product_assets_bucket_policy" {
  bucket = aws_s3_bucket.nrg_nrgp_gz_prod_product_assets_bucket.id
  policy = data.aws_iam_policy_document.nrg_nrgp_gz_prod_product_assets_bucket_policy_document.json
}

data "aws_iam_policy_document" "nrg_nrgp_gz_prod_product_assets_bucket_policy_document" {
  statement {
    sid       = "CloudFrontAccessGet"
    actions   = ["s3:GetObject"]
    effect    = "Allow"
    resources = ["${aws_s3_bucket.nrg_nrgp_gz_prod_product_assets_bucket.arn}/*"]

    principals {
      type        = "AWS"
      identifiers = flatten(
        module.nrg_nrgp_gz_prod_product_assets_cloudfront.cloudfront_origin_access_identity_iam_arns
      )
    }
  }

  statement {
    sid       = "CloudFrontAccessList"
    actions   = ["s3:ListBucket"]
    effect    = "Allow"
    resources = [aws_s3_bucket.nrg_nrgp_gz_prod_product_assets_bucket.arn]

    principals {
      type        = "AWS"
      identifiers = flatten(
        module.nrg_nrgp_gz_prod_product_assets_cloudfront.cloudfront_origin_access_identity_iam_arns
      )
    }
  }
}
