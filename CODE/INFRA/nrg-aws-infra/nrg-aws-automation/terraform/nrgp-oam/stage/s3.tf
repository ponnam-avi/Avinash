####################
# Create static assets S3 bucket for OAM portals
####################
resource "aws_s3_bucket" "nrg_nrgp_oam_stage_static_assets_bucket" {
  bucket_prefix = "${local.common_name_prefix}-static-assets"
  force_destroy = true

  tags = merge(
    local.common_tags,
    {
      Name           = "${local.common_name_prefix}-static-assets"
      OWResourceName = "${local.resource_name_prefix}-s3-static-assets"
    }
  )
}

resource "aws_s3_bucket_acl" "nrg_nrgp_oam_stage_static_assets_bucket" {
  bucket = aws_s3_bucket.nrg_nrgp_oam_stage_static_assets_bucket.bucket
  acl    = "private"
}

resource "aws_s3_bucket_policy" "nrg_nrgp_oam_stage_static_assets_bucket_policy" {
  bucket = aws_s3_bucket.nrg_nrgp_oam_stage_static_assets_bucket.id
  policy = data.aws_iam_policy_document.nrg_nrgp_oam_stage_static_assets_bucket_policy_document.json
}

data "aws_iam_policy_document" "nrg_nrgp_oam_stage_static_assets_bucket_policy_document" {
  statement {
    sid       = "NRGPOAMStageBucketPolicy"
    actions   = concat(local.s3_read_object_actions, local.s3_write_object_actions)
    effect    = "Allow"
    resources = ["${aws_s3_bucket.nrg_nrgp_oam_stage_static_assets_bucket.arn}/*"]

    principals {
      type        = "*"
      identifiers = ["*"]
    }

    condition {
      test     = "StringEquals"
      variable = "aws:sourceVpce"
      values   = ["${data.terraform_remote_state.nrgp_hpwl_stage.outputs.vpc_endpoint_s3}"]
    }
  }

  statement {
    sid       = "CloudFrontAccessGet"
    actions   = ["s3:GetObject"]
    effect    = "Allow"
    resources = ["${aws_s3_bucket.nrg_nrgp_oam_stage_static_assets_bucket.arn}/*"]

    principals {
      type        = "AWS"
      identifiers = flatten([
        for name in local.frontend_names: module.nrg_nrgp_oam_stage_cloudfront[name].cloudfront_origin_access_identity_iam_arns
      ])
    }
  }

  statement {
    sid       = "CloudFrontAccessList"
    actions   = ["s3:ListBucket"]
    effect    = "Allow"
    resources = [aws_s3_bucket.nrg_nrgp_oam_stage_static_assets_bucket.arn]

    principals {
      type        = "AWS"
      identifiers = flatten([
        for name in local.frontend_names: module.nrg_nrgp_oam_stage_cloudfront[name].cloudfront_origin_access_identity_iam_arns
      ])
    }
  }
}
