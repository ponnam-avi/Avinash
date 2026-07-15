####################
# Create static assets S3 bucket for OAM portals
####################
resource "aws_s3_bucket" "nrg_nrgp_oam_dev_static_assets_bucket" {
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

resource "aws_s3_bucket_acl" "nrg_nrgp_oam_dev_static_assets_bucket" {
  bucket = aws_s3_bucket.nrg_nrgp_oam_dev_static_assets_bucket.bucket
  acl    = "private"
}

resource "aws_s3_bucket_policy" "nrg_nrgp_oam_dev_static_assets_bucket_policy" {
  bucket = aws_s3_bucket.nrg_nrgp_oam_dev_static_assets_bucket.id
  policy = data.aws_iam_policy_document.nrg_nrgp_oam_dev_static_assets_bucket_policy_document.json
}

data "aws_iam_policy_document" "nrg_nrgp_oam_dev_static_assets_bucket_policy_document" {
  statement {
    sid       = "NRGPOAMDevBucketPolicy"
    actions   = concat(local.s3_read_object_actions, local.s3_write_object_actions)
    effect    = "Allow"
    resources = ["${aws_s3_bucket.nrg_nrgp_oam_dev_static_assets_bucket.arn}/*"]

    principals {
      type        = "*"
      identifiers = ["*"]
    }

    condition {
      test     = "StringEquals"
      variable = "aws:sourceVpce"
      values   = ["${data.terraform_remote_state.nrgp_hpwl_dev.outputs.vpc_endpoint_s3}"]
    }
  }

  statement {
    sid       = "CloudFrontAccessGet"
    actions   = ["s3:GetObject"]
    effect    = "Allow"
    resources = ["${aws_s3_bucket.nrg_nrgp_oam_dev_static_assets_bucket.arn}/*"]

    principals {
      type        = "AWS"
      identifiers = flatten([
        for name, value in local.frontend_instances: module.nrg_nrgp_oam_dev_cloudfront[name].cloudfront_origin_access_identity_iam_arns
      ])
    }
  }

  statement {
    sid       = "CloudFrontAccessList"
    actions   = ["s3:ListBucket"]
    effect    = "Allow"
    resources = [aws_s3_bucket.nrg_nrgp_oam_dev_static_assets_bucket.arn]

    principals {
      type        = "AWS"
      identifiers = flatten([
        for name, value in local.frontend_instances: module.nrg_nrgp_oam_dev_cloudfront[name].cloudfront_origin_access_identity_iam_arns
      ])
    }
  }
}

####################
# Mail inbox S3 bucket for @hptest.nrgenergy.com emails
####################
resource "aws_s3_bucket" "nrg_nrgp_oam_dev_mail_inbox_bucket" {
  bucket_prefix = "${local.common_name_prefix}-mail-inbox"
  force_destroy = true

  tags = merge(
    local.common_tags,
    {
      Name           = "${local.common_name_prefix}-mail-inbox"
      OWResourceName = "${local.resource_name_prefix}-s3-mail-inbox"
    }
  )
}

resource "aws_s3_bucket_ownership_controls" "nrg_nrgp_oam_dev_mail_inbox_bucket" {
  bucket = aws_s3_bucket.nrg_nrgp_oam_dev_mail_inbox_bucket.id

  rule {
    object_ownership = "BucketOwnerPreferred"
  }
}

resource "aws_s3_bucket_acl" "nrg_nrgp_oam_dev_mail_inbox_bucket" {
  depends_on = [aws_s3_bucket_ownership_controls.nrg_nrgp_oam_dev_mail_inbox_bucket]

  bucket = aws_s3_bucket.nrg_nrgp_oam_dev_mail_inbox_bucket.bucket
  acl    = "private"
}

resource "aws_s3_bucket_policy" "nrg_nrgp_oam_dev_mail_inbox_bucket_policy" {
  bucket = aws_s3_bucket.nrg_nrgp_oam_dev_mail_inbox_bucket.id
  policy = data.aws_iam_policy_document.nrg_nrgp_oam_dev_mail_inbox_bucket_policy_document.json
}

data "aws_iam_policy_document" "nrg_nrgp_oam_dev_mail_inbox_bucket_policy_document" {
  statement {
    sid       = "VPCEAccess"
    actions   = concat(local.s3_read_object_actions, local.s3_write_object_actions)
    effect    = "Allow"
    resources = ["${aws_s3_bucket.nrg_nrgp_oam_dev_mail_inbox_bucket.arn}/*"]

    principals {
      type        = "*"
      identifiers = ["*"]
    }

    condition {
      test     = "StringEquals"
      variable = "aws:sourceVpce"
      values   = ["${data.terraform_remote_state.nrgp_hpwl_dev.outputs.vpc_endpoint_s3}"]
    }
  }

  statement {
    sid       = "IncomingEmail"
    actions   = ["s3:PutObject"]
    effect    = "Allow"
    resources = ["${aws_s3_bucket.nrg_nrgp_oam_dev_mail_inbox_bucket.arn}/*"]

    principals {
      type        = "Service"
      identifiers = ["ses.amazonaws.com"]
    }

    condition {
      test     = "StringEquals"
      variable = "aws:SourceAccount"
      values   = [local.aws_account_id.homeprotection_dev]
    }

    # condition {
    #   test     = "StringEquals"
    #   variable = "aws:SourceArn"
    #   values   = [aws_ses_receipt_rule.nrg_nrgp_oam_dev_test_users_rule.arn]
    # }
  }
}
