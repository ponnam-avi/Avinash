####################
# Create IAM user for GoalZero product assets bucket
####################
resource "aws_iam_user" "nrg_nrgp_gz_prod_product_assets_user" {
  name = "${local.common_name_prefix}-product-assets"

  tags = merge(
    local.common_tags,
    {
      Name           = "${local.common_name_prefix}-product-assets"
      OWResourceName = "${local.resource_name_prefix}-user-product-assets"
    }
  )
}

####################
# Create access key for GoalZero product assets bucket IAM user
####################
resource "aws_iam_access_key" "nrg_nrgp_gz_prod_product_assets_user_key" {
  user = aws_iam_user.nrg_nrgp_gz_prod_product_assets_user.name
}

resource "aws_iam_user_policy" "nrg_nrgp_gz_prod_product_assets_user_policy" {
  name   = "${local.company}-${local.brand}-${local.project}-product-assets-${local.environment}"
  user   = aws_iam_user.nrg_nrgp_gz_prod_product_assets_user.name
  policy = jsonencode({
    Version   = "2012-10-17"
    Statement = [
      {
        Sid       = "ManipulateObjects"
        Action    = [
          "s3:GetObject",
          "s3:PutObject",
          "s3:DeleteObject",
        ]
        Effect    = "Allow"
        Resource  = "${aws_s3_bucket.nrg_nrgp_gz_prod_product_assets_bucket.arn}/*"
        Condition = {
          IpAddress = {
            "aws:SourceIp" = local.product_assets_indexer_ips
          }
        }
      },
      {
        Sid       = "ListObjects"
        Action    = ["s3:ListBucket"]
        Effect    = "Allow"
        Resource  = aws_s3_bucket.nrg_nrgp_gz_prod_product_assets_bucket.arn
        Condition = {
          IpAddress = {
            "aws:SourceIp" = local.product_assets_indexer_ips
          }
        }
      }
    ]
  })
}
