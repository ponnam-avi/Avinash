module "sam-artifacts-s3" {
  source                                            = "app.terraform.io/nrg-digital/digital-create-private-bucket/aws"
  bucket_id                                         = "${local.ccoe_naming_standards.site}-s3-${local.environment}-${local.brand}-sam-artifacts"
  lifecycle_rule_id                                 = "${local.brand}-sam-artifacts"
  lifecycle_rule_status                             = "Enabled"
  lifecycle_rule_noncurrent_version_expiration_days = 30
  tags = merge(local.common_tags, {
    Name           = "${local.common_name_prefix}-s3-sam-artifacts"
    OWResourceName = "${local.ccoe_naming_standards.cloud_provider}-${local.common_name_prefix}-s3-sam-artifacts"
  })
}