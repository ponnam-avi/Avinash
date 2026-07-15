####################
# Create s3 folder for SAM artifacts
####################
resource "aws_s3_object" "oe_api_sam_artifacts_folder" {
  bucket       = data.terraform_remote_state.nrg_infrastructure_workspace.outputs.s3_sam_bucket_id
  acl          = "private"
  key          = "${local.sam_bucket_oe_folder_path}"
  content_type = "application/x-directory"
}

resource "aws_s3_object" "alt_sales_api_sam_artifacts_folder" {
  bucket       = data.terraform_remote_state.nrg_infrastructure_workspace.outputs.s3_sam_bucket_id
  acl          = "private"
  key          = "${local.sam_bucket_alt_sales_folder_path}"
  content_type = "application/x-directory"
}

resource "aws_s3_object" "oam_sam_artifacts_folder" {
  bucket       = data.terraform_remote_state.nrg_infrastructure_workspace.outputs.s3_sam_bucket_id
  acl          = "private"
  key          = "${local.sam_bucket_oam_folder_path}"
  content_type = "application/x-directory"
}

resource "aws_s3_object" "vpp_sam_artifacts_folder" {
  bucket       = data.terraform_remote_state.nrg_infrastructure_workspace.outputs.s3_sam_bucket_id
  acl          = "private"
  key          = "${local.sam_bucket_vpp_folder_path}"
  content_type = "application/x-directory"
}

resource "aws_s3_object" "paybank_sam_artifacts_folder" {
  bucket       = data.terraform_remote_state.nrg_infrastructure_workspace.outputs.s3_sam_bucket_id
  acl          = "private"
  key          = "${local.sam_bucket_paybank_folder_path}"
  content_type = "application/x-directory"
}

resource "aws_s3_object" "mobile_sam_artifacts_folder" {
  bucket       = data.terraform_remote_state.nrg_infrastructure_workspace.outputs.s3_sam_bucket_id
  acl          = "private"
  key          = "${local.sam_bucket_mobile_api_folder_path}"
  content_type = "application/x-directory"
}

resource "aws_s3_object" "sms_sam_artifacts_folder" {
  bucket       = data.terraform_remote_state.nrg_infrastructure_workspace.outputs.s3_sam_bucket_id
  acl          = "private"
  key          = "${local.sam_bucket_sms_api_folder_path}"
  content_type = "application/x-directory"
}

resource "aws_s3_object" "cybersource_sam_artifacts_folder" {
  bucket       = data.terraform_remote_state.nrg_infrastructure_workspace.outputs.s3_sam_bucket_id
  acl          = "private"
  key          = "${local.sam_bucket_cybersource_folder_path}"
  content_type = "application/x-directory"
}

resource "aws_s3_object" "pay_cc_sam_artifacts_folder" {
  bucket       = data.terraform_remote_state.nrg_infrastructure_workspace.outputs.s3_sam_bucket_id
  acl          = "private"
  key          = "${local.sam_bucket_pay_cc_folder_path}"
  content_type = "application/x-directory"
}

resource "aws_s3_object" "paybank_services_sam_artifacts_folder" {
  bucket       = data.terraform_remote_state.nrg_infrastructure_workspace.outputs.s3_sam_bucket_id
  acl          = "private"
  key          = "${local.sam_bucket_paybank_services_folder_path}"
  content_type = "application/x-directory"
}

####################
# Create s3 Bucket for digital api auth captures
####################
module "digital_api_auth_captures_s3" {
  source = "app.terraform.io/nrg-digital/digital-create-private-bucket/aws"
  
  bucket_id = "${local.ccoe_naming_standards.site}-s3-${local.environment}-${local.brand}-digital-api-auth-captures"
  versioning_configuration_status = "Suspended"
  tags =  merge(
    local.common_tags,
    {
    Name           = "${local.common_name_prefix}-s3-digital-api-auth-captures"
    OWResourceName = "${local.ccoe_naming_standards.cloud_provider}-${local.common_name_prefix}-s3-digital-api-auth-captures"
  })
}

####################
# Create s3 Bucket Policy
####################
resource "aws_s3_bucket_policy" "s3_digital_api_auth_captures" {
  bucket = module.digital_api_auth_captures_s3.bucket_id
  policy = data.aws_iam_policy_document.nrg_digital_api_auth_captures_bucket_policy_doc.json
}

resource "aws_s3_object" "digital_api_auth_capture_folders" {
  for_each     = local.auth_capture_bucket_folder_paths
  bucket       = module.digital_api_auth_captures_s3.bucket_id
  acl          = "private"
  key          = "${each.value}/"
  content_type = "application/x-directory"
}

####################
# Create s3 Bucket for digital api plan documents
####################
module "digital_api_plan_documents_s3" {
  source = "app.terraform.io/nrg-digital/digital-create-private-bucket/aws"
  
  bucket_id = "${local.ccoe_naming_standards.site}-s3-${local.environment}-${local.brand}-digital-api-plan-documents"
  versioning_configuration_status = "Suspended"
  tags =  merge(
    local.common_tags,
    {
    Name           = "${local.common_name_prefix}-s3-digital-api-plan-documents"
    OWResourceName = "${local.ccoe_naming_standards.cloud_provider}-${local.common_name_prefix}-s3-digital-api-plan-documents"
  })
}

####################
# Create s3 Bucket Policy
####################
resource "aws_s3_bucket_policy" "s3_digital_api_plan_documents" {
  bucket = module.digital_api_plan_documents_s3.bucket_id
  policy = data.aws_iam_policy_document.nrg_digital_api_plan_documents_bucket_policy_doc.json
}

resource "aws_s3_object" "digital_api_plan_document_folders" {
  for_each     = local.plan_documents_bucket_folder_paths
  bucket       = module.digital_api_plan_documents_s3.bucket_id
  acl          = "private"
  key          = "${each.value}/"
  content_type = "application/x-directory"
}

####################
# Create s3 Bucket for vivint vpp
####################
module "digital_api_vivint_vpp_s3" {
  source = "app.terraform.io/nrg-digital/digital-create-private-bucket/aws"
  
  bucket_id = "${local.ccoe_naming_standards.site}-s3-${local.environment}-${local.brand}-vivint-vpp"
  versioning_configuration_status = "Enabled"
  tags =  merge(
    local.common_tags,
    {
    Name           = "${local.common_name_prefix}-s3-vivint-vpp"
    OWResourceName = "${local.ccoe_naming_standards.cloud_provider}-${local.common_name_prefix}-s3-vivint-vpp"
  })
}

####################
# Create s3 Bucket Policy for vivint vpp bucket
####################
resource "aws_s3_bucket_policy" "s3_digital_api_vivint_vpp" {
  bucket = module.digital_api_vivint_vpp_s3.bucket_id
  policy = data.aws_iam_policy_document.nrg_digital_api_vivint_vpp_bucket_policy_doc.json
}

resource "aws_s3_object" "vivint_vpp_bucket_folders" {
  for_each     = local.vivint_vpp_bucket_folder_paths
  bucket       = module.digital_api_vivint_vpp_s3.bucket_id
  acl          = "private"
  key          = "${each.value}/"
  content_type = "application/x-directory"
}


####################
# Create s3 Bucket for Paybank
####################
module "digital_ops_assets_s3" {
  source                                            = "app.terraform.io/nrg-digital/digital-create-private-bucket/aws"
  bucket_id                                         = "${local.ccoe_naming_standards.site}-s3-${local.environment}-${local.brand}-digital-ops-assets"
  versioning_configuration_status                   = "Enabled"
  tags = merge(local.common_tags, {
    Name           = "${local.common_name_prefix}-ops-assets"
    OWResourceName = "${local.ccoe_naming_standards.cloud_provider}-${local.common_name_prefix}-ops-assets"
  })
}


resource "aws_s3_object" "paybank_ops_config_folder" {
  bucket       = module.digital_ops_assets_s3.bucket_id
  acl          = "private"
  key          = "${local.s3_paybank_ops_config_folder_dev}/"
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

module "paybank_static_assets_s3" {
  source                                            = "app.terraform.io/nrg-digital/digital-create-private-bucket/aws"
  bucket_id                                         = "${local.ccoe_naming_standards.site}-s3-${local.environment}-${local.brand}-paybank-static-assets"
  versioning_configuration_status                   = "Enabled"
  tags = merge(local.common_tags, {
    Name           = "${local.common_name_prefix}-static-assets"
    OWResourceName = "${local.ccoe_naming_standards.cloud_provider}-${local.common_name_prefix}-static-assets"
  })
}
####################
# Create s3 Bucket Policy for paybank bucket
####################
resource "aws_s3_bucket_policy" "s3_ops_assets_policy" {
  bucket = module.digital_ops_assets_s3.bucket_id
  policy = data.aws_iam_policy_document.s3_ops_assets_policy_doc.json
}

resource "aws_s3_bucket_policy" "s3_logs_policy" {
  bucket = module.digital_logs_s3.bucket_id
  policy = data.aws_iam_policy_document.s3_logs_policy_doc.json
}


resource "aws_s3_bucket_policy" "s3_paybank_static_assets_policy" {
  bucket = module.paybank_static_assets_s3.bucket_id
  policy = data.aws_iam_policy_document.s3_paybank_static_assets_policy_docs.json
                                      
}

####################
# Create s3 Bucket for mobile api
####################
module "mobile_api_s3" {
  source = "app.terraform.io/nrg-digital/digital-create-private-bucket/aws"
  
  bucket_id = "${local.ccoe_naming_standards.site}-s3-${local.environment}-${local.brand}-common-mobile-api"
  versioning_configuration_status = "Enabled"
  tags =  merge(
    local.common_tags,
    {
    Name           = "${local.common_name_prefix}-s3-digital-api-auth-captures"
    OWResourceName = "${local.ccoe_naming_standards.cloud_provider}-${local.common_name_prefix}-s3-common-mobile-api"
  })
}

####################
# Create s3 Bucket Policy for mobile api bucket
####################
resource "aws_s3_bucket_policy" "s3_common_mobile_api" {
  bucket = module.mobile_api_s3.bucket_id
  policy = data.aws_iam_policy_document.nrg_digital_api_mobile_api_bucket_policy_doc.json
}


####################
# Create s3 Bucket for sms api
####################
module "sms_api_s3" {
  source = "app.terraform.io/nrg-digital/digital-create-private-bucket/aws"
  
  bucket_id                                         = "${local.ccoe_naming_standards.site}-s3-${local.environment}-${local.brand}-sms-api"
  versioning_configuration_status                   = "Disabled"
  tags =  merge(
    local.common_tags,
    {
    Name           = "${local.common_name_prefix}-s3-sms-api"
    OWResourceName = "${local.ccoe_naming_standards.cloud_provider}-${local.common_name_prefix}-s3-sms-api"
  })
}


####################
# Create s3 Bucket Lifecycle Configuration for sms api bucket
####################
resource "aws_s3_bucket_lifecycle_configuration" "sms_api_lifecycle" {
  bucket = module.sms_api_s3.bucket_id

  rule {
    id     = "sms-api-retention"
    status = "Enabled"

    expiration {
      days = 7
    }
  }
}

####################
# Create s3 Bucket Policy for sms api bucket
####################
resource "aws_s3_bucket_policy" "s3_sms_api" {
  bucket = module.sms_api_s3.bucket_id
  policy = data.aws_iam_policy_document.nrg_sms_api_bucket_policy_doc.json
}

resource "aws_s3_object" "sms_api_bucket_folders" {
  for_each     = local.sms_api_bucket_folder_paths
  bucket       = module.sms_api_s3.bucket_id
  acl          = "private"
  key          = "${each.value}/"
  content_type = "application/x-directory"
}

####################
# Create s3 Bucket for gcp lambda function packages
####################
module "gcp_lambda_function_packages_s3" {
  source = "app.terraform.io/nrg-digital/digital-create-private-bucket/aws"
  
  bucket_id = "${local.ccoe_naming_standards.site}-s3-${local.environment}-${local.brand}-s3-gcp-lambda-function-packages"
  versioning_configuration_status = "Suspended"
  tags =  merge(
    local.common_tags,
    {
    Name           = "${local.common_name_prefix}-s3-gcp-lambda-function-packages"
    OWResourceName = "${local.ccoe_naming_standards.cloud_provider}-${local.common_name_prefix}-s3-gcp-lambda-function-packages"
  })
}

####################
# Create s3 Bucket Policy
####################
resource "aws_s3_bucket_policy" "gcp_lambda_function_packages_s3" {
  bucket = module.gcp_lambda_function_packages_s3.bucket_id
  policy = data.aws_iam_policy_document.nrg_digital_api_gcp_lambda_function_packages_bucket_policy_doc.json
}

####################
# Create s3 folders for PCI Bank, PCI Card, PCI Payment ops config
####################

resource "aws_s3_object" "pci_ops_config_folder" {
  bucket       = module.digital_ops_assets_s3.bucket_id
  acl          = "private"
  key          = "${local.s3_bank_ops_config_folder_dev}/"
  content_type = "application/x-directory"
}

resource "aws_s3_object" "pci_ops_config_folder_card" {
  bucket       = module.digital_ops_assets_s3.bucket_id
  acl          = "private"
  key          = "${local.s3_pci_card_ops_config_folder_dev}/"
  content_type = "application/x-directory"
}

resource "aws_s3_object" "pci_ops_config_folder_payment" {
  bucket       = module.digital_ops_assets_s3.bucket_id
  acl          = "private"
  key          = "${local.s3_pci_payment_ops_config_folder_dev}/"
  content_type = "application/x-directory"
}