####################
# Create IAM Policy Document for s3 Bucket
####################
data "aws_iam_policy_document" "s3_policy_doc" {
  statement {
    actions   = ["s3:GetObject"]
    resources = ["${aws_s3_bucket.bucket.arn}/*"]

    principals {
      type        = "AWS"
      identifiers = [aws_cloudfront_origin_access_identity.cloudfront_identity.iam_arn]
    }
  }
}

####################
# Create s3 Bucket Policy
####################
resource "aws_s3_bucket_policy" "s3_policy" {
  bucket = aws_s3_bucket.bucket.id
  policy = data.aws_iam_policy_document.s3_policy_doc.json
}

####################
# Create s3 Bucket for site
####################
resource "aws_s3_bucket" "bucket" {
  bucket_prefix = var.s3_bucket_prefix
  acl           = "private"
  force_destroy = true

  versioning {
    enabled = true
  }

  server_side_encryption_configuration {
    rule {
      apply_server_side_encryption_by_default {
        sse_algorithm = "AES256"
      }
    }
  }

  tags = {
    Name        = "s3-${var.site}-${var.environment}"
    Environment = title(var.environment)
    Application = var.site
    Account     = var.aws_account
  }
}

####################
# Create CloudFront Origin Access Identity for use with S3
####################
resource "aws_cloudfront_origin_access_identity" "cloudfront_identity" {
  comment = "cloudfront-${var.site}-${var.environment}"
}

####################
# Create CloudFront Distribution
####################
resource "aws_cloudfront_distribution" "s3_distribution" {
  price_class = "PriceClass_100" # North America and Europe only

  origin {
    domain_name = aws_s3_bucket.bucket.bucket_regional_domain_name
    origin_id   = aws_s3_bucket.bucket.bucket_regional_domain_name

    s3_origin_config {
      origin_access_identity = aws_cloudfront_origin_access_identity.cloudfront_identity.cloudfront_access_identity_path
    }
  }

  enabled             = true
  aliases             = var.site_domain_names
  default_root_object = "index.html"
  web_acl_id          = var.waf_acl_id

  viewer_certificate {
    acm_certificate_arn = var.certificate_arn
    ssl_support_method  = "sni-only"
  }

  default_cache_behavior {
    allowed_methods  = ["GET", "HEAD", "OPTIONS"]
    cached_methods   = ["GET", "HEAD"]
    target_origin_id = aws_s3_bucket.bucket.bucket_domain_name

    forwarded_values {
      query_string = false

      cookies {
        forward = "none"
      }
    }

    viewer_protocol_policy = "redirect-to-https"
    compress               = true
    min_ttl                = 0
    default_ttl            = 3600
    max_ttl                = 86400
  }

  restrictions {
    geo_restriction {
      restriction_type = "none"
    }
  }

  custom_error_response {
    error_code            = 403
    response_code         = 404
    response_page_path    = "/404/index.html"
    error_caching_min_ttl = 300
  }

  tags = {
    Name        = "cloudfront-${var.site}-${var.environment}"
    Environment = title(var.environment)
    Application = var.site
    Account     = var.aws_account
  }

  lifecycle {
    ignore_changes = [
      default_cache_behavior[0].lambda_function_association
    ]
  }
}
