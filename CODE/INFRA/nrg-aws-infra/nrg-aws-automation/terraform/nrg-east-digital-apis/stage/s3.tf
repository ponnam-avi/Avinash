####################
# Create s3 folder for SAM artifacts
####################
resource "aws_s3_object" "oe_api_sam_artifacts_folder" {
  bucket       = data.terraform_remote_state.nrg_east_mynrgapp_workspace.outputs.s3_sam_artifacts_id
  acl          = "private"
  key          = "${local.sam_bucket_oe_folder_path}"
  content_type = "application/x-directory"
}

resource "aws_s3_object" "oam_sam_artifacts_folde" {
  bucket       = data.terraform_remote_state.nrg_east_mynrgapp_workspace.outputs.s3_sam_artifacts_id
  acl          = "private"
  key          = "${local.sam_bucket_oam_folder_path}"
  content_type = "application/x-directory"
}

resource "aws_s3_object" "sam_digital_apis_artifacts_folder" {
  bucket       = data.terraform_remote_state.nrg_east_mynrgapp_workspace.outputs.s3_sam_artifacts_id
  acl          = "private"
  key          = "${local.sam_bucket_digital_api_folder_path}"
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