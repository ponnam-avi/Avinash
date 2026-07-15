resource "aws_s3_object" "pci_payapps_sam_artifacts_folder" {
  bucket       = data.terraform_remote_state.pci_call_archival_dev_workspace.outputs.s3_sam_artifacts_id
  acl          = "private"
  key          = local.sam_bucket_pci_payapps_folder_path
  content_type = "application/x-directory"
}

module "paycc_internal_static_assets_s3" {
  source                          = "app.terraform.io/nrg-digital/digital-create-private-bucket/aws"
  bucket_id                       = "${local.ccoe_naming_standards.site}-s3-${local.environment}-${local.brand}-paycc-internal-static-assets"
  versioning_configuration_status = "Enabled"
  tags = merge(local.common_tags, {
    Name           = "${local.common_name_prefix}-paycc-internal-static-assets"
    OWResourceName = "${local.ccoe_naming_standards.cloud_provider}-${local.common_name_prefix}-paycc-internal-static-assets"
  })
}

module "paycc_external_static_assets_s3" {
  source                          = "app.terraform.io/nrg-digital/digital-create-private-bucket/aws"
  bucket_id                       = "${local.ccoe_naming_standards.site}-s3-${local.environment}-${local.brand}-paycc-external-static-assets"
  versioning_configuration_status = "Enabled"
  tags = merge(local.common_tags, {
    Name           = "${local.common_name_prefix}-paycc-external-static-assets"
    OWResourceName = "${local.ccoe_naming_standards.cloud_provider}-${local.common_name_prefix}-paycc-external-static-assets"
  })
}

####################
# Create s3 Bucket for paycc
####################
module "digital_ops_assets_s3" {
  source                          = "app.terraform.io/nrg-digital/digital-create-private-bucket/aws"
  bucket_id                       = "${local.ops_bucket_name}"
  versioning_configuration_status = "Enabled"
  tags = merge(local.common_tags, {
    Name           = "${local.common_name_prefix}-paycc-ops-assets"
    OWResourceName = "${local.ccoe_naming_standards.cloud_provider}-${local.common_name_prefix}-paycc-ops-assets"
  })
}

resource "aws_s3_object" "paycc_ops_config_folder" {
  bucket       = module.digital_ops_assets_s3.bucket_id
  acl          = "private"
  key          = "${local.s3_paycc_ops_config_folder_dev}/"
  content_type = "application/x-directory"
}

resource "aws_s3_object" "pay_ccr_ops_config_folder" {
  bucket       = module.digital_ops_assets_s3.bucket_id
  acl          = "private"
  key          = "${local.s3_pay_ccr_ops_config_folder_dev}/"
  content_type = "application/x-directory"
}

resource "aws_s3_object" "pci_call_archival_ops_config_folder" {
  bucket       = module.digital_ops_assets_s3.bucket_id
  acl          = "private"
  key          = "${local.s3_call_archival_ops_config_folder_dev}/"
  content_type = "application/x-directory"
}

module "digital_logs_s3" {
  source                                            = "app.terraform.io/nrg-digital/digital-create-private-bucket/aws"
  bucket_id                                         = "${local.ccoe_naming_standards.site}-s3-${local.environment}-${local.brand}-digital-logs"
  versioning_configuration_status                   = "Suspended"
  lifecycle_rule_id                                 = "${local.company}-${local.brand}-logs"
  lifecycle_rule_status                             = "Enabled"
  lifecycle_rule_noncurrent_version_expiration_days = 21
  tags = merge(local.common_tags, {
    Name           = "${local.common_name_prefix}-logs"
    OWResourceName = "${local.ccoe_naming_standards.cloud_provider}-${local.common_name_prefix}-logs"
  })
}

####################
# Create s3 Bucket Policy for paycc bucket
####################
resource "aws_s3_bucket_policy" "s3_ops_assets_policy" {
  bucket = module.digital_ops_assets_s3.bucket_id
  policy = data.aws_iam_policy_document.s3_ops_assets_policy_doc.json
  depends_on = [ module.digital_ops_assets_s3 ]
}

resource "aws_s3_bucket_policy" "s3_logs_policy" {
  bucket = module.digital_logs_s3.bucket_id
  policy = data.aws_iam_policy_document.s3_logs_policy_doc.json
}


resource "aws_s3_bucket_policy" "s3_external_static_assets_policy_docs" {
  bucket = module.paycc_external_static_assets_s3.bucket_id
  policy = data.aws_iam_policy_document.s3_external_static_assets_policy_docs.json
                                      
}

resource "aws_s3_bucket_policy" "s3_internal_static_assets_policy_docs" {
  bucket = module.paycc_internal_static_assets_s3.bucket_id
  policy = data.aws_iam_policy_document.s3_internal_static_assets_policy_docs.json
                                      
}