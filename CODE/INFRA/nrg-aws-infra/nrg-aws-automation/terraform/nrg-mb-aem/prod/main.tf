####################
# Get handle do account canonical user id
####################
data "aws_canonical_user_id" "current" {}

####################
# Get Terraform State from infrastructure-nrg-prod Workspace
####################
data "terraform_remote_state" "nrg_prod_infrastructure_workspace" {
  backend = "remote"
  config = {
    organization = "nrg-digital"
    workspaces = {
      name = "infrastructure-nrg-prod"
    }
  }
}


#####################
# Get Terraform State from infrastructure-nrg-shared-network Workspace
#####################
data "terraform_remote_state" "nrg_shared_network_infrastructure_workspace" {
  backend = "remote"
  config = {
    organization = "nrg-digital"
    workspaces = {
      name = "infrastructure-nrg-shared-network-prod"
    }
  }
}

#####################
# Get Terraform State from infrastructure-nrg-shared-network Workspace
#####################
data "terraform_remote_state" "nrg_shared_network_infrastructure_core_workspace" {
  backend = "remote"
  config = {
    organization = "nrg-digital"
    workspaces = {
      name = "infrastructure-nrg-shared-network-core"
    }
  }
}


####################
# Get Terraform State from nrg-shared-ssl-certs Workspace
####################
data "terraform_remote_state" "nrg_shared_ssl_certs_workspace" {
  backend = "remote"
  config = {
    organization = "nrg-digital"
    workspaces = {
      name = "nrg-shared-ssl-certs"
    }
  }
}

####################
# Get Terraform State from nrg-shared-wintel Workspace
####################
data "terraform_remote_state" "nrg_shared_wintel_workspace" {
  backend = "remote"
  config = {
    organization = "nrg-digital"
    workspaces = {
      name = "nrg-shared-wintel"
    }
  }
}

###################
# Get Terraform State from nrg-aem-dev Workspace
####################
data "terraform_remote_state" "nrg_aem_dev_workspace" {
  backend = "remote"
  config = {
    organization = "nrg-digital"
    workspaces = {
      name = "nrg-aem-dev"
    }
  }
}

####################
# Get Terraform State from terraform-cloud-user Workspace
####################
data "terraform_remote_state" "terraform_cloud_user_workspace" {
  backend = "remote"
  config = {
    organization = "nrg-digital"
    workspaces = {
      name = "terraform-cloud-user"
    }
  }
}

####################
# Get Terraform State from terraform-cloud-user Workspace
####################
data "terraform_remote_state" "nrg_shared_tooling_digital_home_prod_image_builder_workspace" {
  backend = "remote"
  config = {
    organization = "nrg-digital"
    workspaces = {
      name = "nrg-shared-tooling-digital-home-prod-image-builder"
    }
  }
}

###################
# Get Terraform State from nrg-digital-apis-prelive Workspace
####################
data "terraform_remote_state" "nrg_digital_apis_prelive_workspace" {
  backend = "remote"
  config = {
    organization = "nrg-digital"
    workspaces = {
      name = "nrg-digital-apis-prelive"
    }
  }
}

###################
# Get Terraform State from nrg-digital-apis-prelive and PROD Workspace
####################
data "terraform_remote_state" "nrg_digital_apis_prod_workspace" {
  backend = "remote"
  config = {
    organization = "nrg-digital"
    workspaces = {
      name = "nrg-digital-apis-prod"
    }
  }
}

####################
# Get reference to VPC from Terraform Cloud state
#
# Note: vpc_id is used throughout project
####################
data "aws_vpc" "nrg_prod_vpc" {
  id = data.terraform_remote_state.nrg_prod_infrastructure_workspace.outputs.vpc_id
}

####################
# Create s3 Bucket Policy
####################
resource "aws_s3_bucket_policy" "s3_static_asset_policy" {
  bucket = aws_s3_bucket.nrg_prod_static_assets.id
  policy = data.aws_iam_policy_document.s3_static_assets_policy_doc.json
}

####################
# Create s3 Bucket for site static assets
####################
resource "aws_s3_bucket" "nrg_prod_static_assets" {
  bucket        = "${local.ccoe_naming_standards.site}-s3-${local.environment}-${local.brand}-${local.project}-static-assets"
  force_destroy = true

  tags = merge(
    local.common_tags,
    {
      Name           = "${local.common_name_prefix}-s3-www"
      OWResourceName = "${local.ccoe_naming_standards.cloud_provider}-${local.common_name_prefix}-s3-www"
    }
  )
}

####################
# Set s3 Bucket ACL for site static assets
####################
resource "aws_s3_bucket_acl" "nrg_prod_static_assets" {
  bucket = aws_s3_bucket.nrg_prod_static_assets.id
  acl    = "private"
}

####################
# Set s3 Bucket Versioning for site static assets
####################
resource "aws_s3_bucket_versioning" "nrg_prod_static_assets" {
  bucket = aws_s3_bucket.nrg_prod_static_assets.id
  versioning_configuration {
    status = "Enabled"
  }
}

####################
# Set s3 Lifecycle Policy for site static assets
####################
resource "aws_s3_bucket_lifecycle_configuration" "nrg_prod_static_assets" {
  bucket = aws_s3_bucket.nrg_prod_static_assets.id
  transition_default_minimum_object_size = "varies_by_storage_class"

  rule {
    id     = "static-assets"
    status = "Enabled"
    filter{}

    noncurrent_version_expiration {
      noncurrent_days = 21
    }
  }
}

####################
# Set s3 Server Side Encryption for site static assets
####################
resource "aws_s3_bucket_server_side_encryption_configuration" "nrg_prod_static_assets" {
  bucket = aws_s3_bucket.nrg_prod_static_assets.id

  rule {
    apply_server_side_encryption_by_default {
      sse_algorithm = "AES256"
    }
  }
}

####################
# Create s3 Bucket Policy
####################
resource "aws_s3_bucket_policy" "nrg_prod_aem_backups" {
  bucket = aws_s3_bucket.nrg_prod_aem_backups.id
  policy = data.aws_iam_policy_document.s3_aem_backups_policy_doc.json
}

####################
# Create s3 Bucket for AEM Backups
####################
resource "aws_s3_bucket" "nrg_prod_aem_backups" {
  bucket        = "${local.ccoe_naming_standards.site}-s3-${local.environment}-${local.brand}-${local.project}-aem-backups"
  force_destroy = true

  tags = merge(
    local.common_tags,
    {
      Name           = "${local.common_name_prefix}-s3-aem-backups"
      OWResourceName = "${local.ccoe_naming_standards.cloud_provider}-${local.common_name_prefix}-s3-aem-backups"
    }
  )
}

####################
# Set s3 Bucket ACL for AEM Backups
####################
resource "aws_s3_bucket_acl" "nrg_prod_aem_backups" {
  bucket = aws_s3_bucket.nrg_prod_aem_backups.id
  acl    = "private"
}

####################
# Set s3 Bucket Versioning for AEM Backups
####################
resource "aws_s3_bucket_versioning" "nrg_prod_aem_backups" {
  bucket = aws_s3_bucket.nrg_prod_aem_backups.id
  versioning_configuration {
    status = "Enabled"
  }
}

####################
# Set s3 Lifecycle Policy for AEM Backups
####################
resource "aws_s3_bucket_lifecycle_configuration" "nrg_prod_aem_backups" {
  bucket = aws_s3_bucket.nrg_prod_aem_backups.id
  transition_default_minimum_object_size = "varies_by_storage_class"

  rule {
    id     = "aem-backups"
    status = "Enabled"
    filter{}

    noncurrent_version_expiration {
      noncurrent_days = 21
    }
  }
}

####################
# Set s3 Server Side Encryption for AEM Backups
####################
resource "aws_s3_bucket_server_side_encryption_configuration" "nrg_prod_aem_backups" {
  bucket = aws_s3_bucket.nrg_prod_aem_backups.id

  rule {
    apply_server_side_encryption_by_default {
      sse_algorithm = "AES256"
    }
  }
}

####################
# Create s3 Bucket Policy
####################
resource "aws_s3_bucket_policy" "s3_logs_policy" {
  bucket = aws_s3_bucket.nrg_prod_aem_logs.id
  policy = data.aws_iam_policy_document.s3_logs_policy_doc.json
}

####################
# Create s3 Bucket for logs
####################
resource "aws_s3_bucket" "nrg_prod_aem_logs" {
  bucket        = "${local.ccoe_naming_standards.site}-s3-${local.environment}-${local.brand}-${local.project}-logs"
  force_destroy = true

  tags = merge(
    local.common_tags,
    {
      Name           = "${local.common_name_prefix}-s3-logs"
      OWResourceName = "${local.ccoe_naming_standards.cloud_provider}-${local.common_name_prefix}-s3-logs"
    }
  )
}

####################
# Set s3 Bucket ACL for Logging
####################
resource "aws_s3_bucket_acl" "nrg_prod_aem_logs" {
  bucket = aws_s3_bucket.nrg_prod_aem_logs.id

  access_control_policy {
    grant {
      grantee {
        type = "CanonicalUser"
        id   = data.aws_canonical_user_id.current.id
      }
      permission = "FULL_CONTROL"
    }

    grant {
      grantee {
        type = "Group"
        uri  = local.log_delivery_group
      }
      permission = "WRITE"
    }

    owner {
      id = data.aws_canonical_user_id.current.id
    }
  }
}

####################
# Set s3 Bucket Versioning for Logging
####################
resource "aws_s3_bucket_versioning" "nrg_prod_aem_logs" {
  bucket = aws_s3_bucket.nrg_prod_aem_logs.id
  versioning_configuration {
    status = "Disabled"
  }
}

####################
# Set s3 Lifecycle Policy for Logging
####################
resource "aws_s3_bucket_lifecycle_configuration" "nrg_prod_aem_logs" {
  bucket = aws_s3_bucket.nrg_prod_aem_logs.id
  transition_default_minimum_object_size = "varies_by_storage_class"

  rule {
    id     = "logs"
    status = "Enabled"
    filter{}

    noncurrent_version_expiration {
      noncurrent_days = 21
    }
  }
}

####################
# Set s3 Server Side Encryption for Logging
####################
resource "aws_s3_bucket_server_side_encryption_configuration" "nrg_prod_aem_logs" {
  bucket = aws_s3_bucket.nrg_prod_aem_logs.id

  rule {
    apply_server_side_encryption_by_default {
      sse_algorithm = "AES256"
    }
  }
}

####################
# Create s3 Bucket Policy
####################
resource "aws_s3_bucket_policy" "s3_digital_ops_assets_policy" {
  bucket = aws_s3_bucket.nrg_prod_digital_ops_assets.id
  policy = data.aws_iam_policy_document.s3_ops_assets_policy_doc.json
}

####################
# Create s3 Bucket for site operations assets
####################
resource "aws_s3_bucket" "nrg_prod_digital_ops_assets" {
  bucket        = "${local.ccoe_naming_standards.site}-s3-${local.environment}-${local.brand}-${local.project}-digital-ops-assets"
  force_destroy = true

  tags = merge(
    local.common_tags,
    {
      Name           = "${local.common_name_prefix}-s3-ops-assets"
      OWResourceName = "${local.ccoe_naming_standards.cloud_provider}-${local.common_name_prefix}-s3-ops-assets"
    }
  )
}

####################
# Set s3 Bucket ACL for site operations assets
####################
resource "aws_s3_bucket_acl" "nrg_prod_digital_ops_assets" {
  bucket = aws_s3_bucket.nrg_prod_digital_ops_assets.id
  acl    = "private"
}

####################
# Set s3 Bucket Versioning for site operations assets
####################
resource "aws_s3_bucket_versioning" "nrg_prod_digital_ops_assets" {
  bucket = aws_s3_bucket.nrg_prod_digital_ops_assets.id
  versioning_configuration {
    status = "Enabled"
  }
}

####################
# Set s3 Lifecycle Policy for site operations assets
####################
resource "aws_s3_bucket_lifecycle_configuration" "nrg_prod_digital_ops_assets" {
  bucket = aws_s3_bucket.nrg_prod_digital_ops_assets.id
  transition_default_minimum_object_size = "varies_by_storage_class"

  rule {
    id     = "ops-assets"
    status = "Enabled"
    filter{}

    noncurrent_version_expiration {
      noncurrent_days = 21
    }
  }
}

####################
# Set s3 Server Side Encryption for site operations assets
####################
resource "aws_s3_bucket_server_side_encryption_configuration" "nrg_prod_digital_ops_assets" {
  bucket = aws_s3_bucket.nrg_prod_digital_ops_assets.id

  rule {
    apply_server_side_encryption_by_default {
      sse_algorithm = "AES256"
    }
  }
}

resource "aws_s3_object" "nrgprotects_ops_config_folder_prelive" {
  bucket       = aws_s3_bucket.nrg_prod_digital_ops_assets.id
  acl          = "private"
  key          = "${local.s3_nrgprotects_ops_config_folder_prelive}/"
  content_type = "application/x-directory"
}

resource "aws_s3_object" "nrgprotects_ops_config_folder_prod" {
  bucket       = aws_s3_bucket.nrg_prod_digital_ops_assets.id
  acl          = "private"
  key          = "${local.s3_nrgprotects_ops_config_folder_prod}/"
  content_type = "application/x-directory"
}

resource "aws_s3_object" "gme_ops_config_folder_prelive" {
  bucket       = aws_s3_bucket.nrg_prod_digital_ops_assets.id
  acl          = "private"
  key          = "${local.s3_gme_ops_config_folder_prelive}/"
  content_type = "application/x-directory"
}

resource "aws_s3_object" "gme_ops_config_folder_prod" {
  bucket       = aws_s3_bucket.nrg_prod_digital_ops_assets.id
  acl          = "private"
  key          = "${local.s3_gme_ops_config_folder_prod}/"
  content_type = "application/x-directory"
}

###################
# S3 ops bucket for CSI MB AEM
###################
resource "aws_s3_object" "csi_ops_config_folder" {
  bucket       = aws_s3_bucket.nrg_prod_digital_ops_assets.id
  acl          = "private"
  key          = "${local.s3_csi_ops_config_folder_prod}/"
  content_type = "application/x-directory"
}

resource "aws_s3_object" "nrgstormcenter_ops_config_folder_prelive" {
  bucket       = aws_s3_bucket.nrg_prod_digital_ops_assets.id
  acl          = "private"
  key          = "${local.s3_nrgstormcenter_ops_config_folder_prelive}/"
  content_type = "application/x-directory"
}

resource "aws_s3_object" "nrgstormcenter_ops_config_folder_prod" {
  bucket       = aws_s3_bucket.nrg_prod_digital_ops_assets.id
  acl          = "private"
  key          = "${local.s3_nrgstormcenter_ops_config_folder_prod}/"
  content_type = "application/x-directory"
}

resource "aws_s3_object" "microsites_ops_config_folder_prelive" {
  bucket       = aws_s3_bucket.nrg_prod_digital_ops_assets.id
  acl          = "private"
  key          = "${local.s3_microsites_ops_config_folder_prelive}/"
  content_type = "application/x-directory"
}

resource "aws_s3_object" "microsites_ops_config_folder_prod" {
  bucket       = aws_s3_bucket.nrg_prod_digital_ops_assets.id
  acl          = "private"
  key          = "${local.s3_microsites_ops_config_folder_prod}/"
  content_type = "application/x-directory"
}

###################
# S3 ops bucket for Prelive DPTX MB AEM
###################
resource "aws_s3_object" "dptx_ops_config_folder_prelive" {
  bucket       = aws_s3_bucket.nrg_prod_digital_ops_assets.id
  acl          = "private"
  key          = "${local.s3_dptx_ops_config_folder_prelive}/"
  content_type = "application/x-directory"
}

###################
# S3 ops bucket for Prelive NRG Assets MB AEM
###################
resource "aws_s3_object" "nrgassets_ops_config_folder_prelive" {
  bucket       = aws_s3_bucket.nrg_prod_digital_ops_assets.id
  acl          = "private"
  key          = "${local.s3_nrgassets_ops_config_folder_prelive}/"
  content_type = "application/x-directory"
}

###################
# S3 ops bucket for Prod NRG Assets MB AEM
###################
resource "aws_s3_object" "nrgassets_ops_config_folder_prod" {
  bucket       = aws_s3_bucket.nrg_prod_digital_ops_assets.id
  acl          = "private"
  key          = "${local.s3_nrgassets_ops_config_folder_prod}/"
  content_type = "application/x-directory"
}

###################
# S3 ops bucket for Prelive CIRRO MB AEM
###################
resource "aws_s3_object" "cirro_ops_config_folder_prelive" {
  bucket       = aws_s3_bucket.nrg_prod_digital_ops_assets.id
  acl          = "private"
  key          = "${local.s3_cirro_ops_config_folder_prelive}/"
  content_type = "application/x-directory"
}

###################
# S3 ops bucket for Prelive XOOM MB AEM
###################
resource "aws_s3_object" "xoom_ops_config_folder_prelive" {
  bucket       = aws_s3_bucket.nrg_prod_digital_ops_assets.id
  acl          = "private"
  key          = "${local.s3_xoom_ops_config_folder_prelive}/"
  content_type = "application/x-directory"
}

###################
# S3 ops bucket for Prod CIRRO MB AEM
###################
resource "aws_s3_object" "cirro_ops_config_folder_prod" {
  bucket       = aws_s3_bucket.nrg_prod_digital_ops_assets.id
  acl          = "private"
  key          = "${local.s3_cirro_ops_config_folder_prod}/"
  content_type = "application/x-directory"
}
###################
# S3 ops bucket for Prod XOOM MB AEM
###################
resource "aws_s3_object" "xoom_ops_config_folder_prod" {
  bucket       = aws_s3_bucket.nrg_prod_digital_ops_assets.id
  acl          = "private"
  key          = "${local.s3_xoom_ops_config_folder_prod}/"
  content_type = "application/x-directory"
}

###################
# S3 ops bucket for Prod DPTX MB AEM
###################
resource "aws_s3_object" "dptx_ops_config_folder_prod" {
  bucket       = aws_s3_bucket.nrg_prod_digital_ops_assets.id
  acl          = "private"
  key          = "${local.s3_dptx_ops_config_folder_prod}/"
  content_type = "application/x-directory"
}

####################
# Create s3 Bucket object to upload AEM WWW Dispatcher configuration files.
###################
resource "aws_s3_object" "upload_aem_prelive_dispatcher_config_files" {
  for_each = fileset("${path.module}/configs/apache/prelive/www-dispatcher", "**")
  bucket   = local.aem_software_s3_bucket
  key      = "aem/multi-brand/prelive/www-dispatcher/${each.value}"
  source   = "${path.module}/configs/apache/prelive/www-dispatcher/${each.value}"
  etag     = filemd5("${path.module}/configs/apache/prelive/www-dispatcher/${each.value}")
}

 resource "aws_s3_object" "upload_aem_prod_dispatcher_config_files" {
  for_each = fileset("${path.module}/configs/apache/prod/www-dispatcher", "**")
  bucket   = local.aem_software_s3_bucket
  key      = "aem/multi-brand/prod/www-dispatcher/${each.value}"
  source   = "${path.module}/configs/apache/prod/www-dispatcher/${each.value}"
  etag     = filemd5("${path.module}/configs/apache/prod/www-dispatcher/${each.value}")
}

####################
# Create s3 Bucket object to upload AEM WWW Dispatcher module file.
###################
resource "aws_s3_object" "upload_aem_prelive_dispatcher_module_files" {
  for_each = fileset("${path.module}/configs/aem/dispatcher-module", "**")
  bucket   = local.aem_software_s3_bucket
  key      = "${local.s3_aem_prelive_dispatcher_module_path}/${each.value}"
  source   = "${path.module}/configs/aem/dispatcher-module/${each.value}"
  etag     = filemd5("${path.module}/configs/aem/dispatcher-module/${each.value}")
}

 resource "aws_s3_object" "upload_aem_prod_dispatcher_module_files" {
  for_each = fileset("${path.module}/configs/aem/dispatcher-module", "**")
  bucket   = local.aem_software_s3_bucket
  key      = "${local.s3_aem_prod_dispatcher_module_path}/${each.value}"
  source   = "${path.module}/configs/aem/dispatcher-module/${each.value}"
  etag     = filemd5("${path.module}/configs/aem/dispatcher-module/${each.value}")
}

####################
# Invoke Module to create WAF for CloudFront Distribution
####################
module "nrg_aem_www_sites_cloudfront" {
  source = "../../modules/waf"

  common_name_prefix = "${local.common_name_prefix}-cloudfront"
  common_tags        = local.common_tags
  description        = "AEM Cloudfront WAF ACL"
  scope              = "CLOUDFRONT"
  ip_address_version = "IPV4"
  ip_addresses       = data.terraform_remote_state.nrg_shared_network_infrastructure_core_workspace.outputs.waf_nrg_ip_list
}

####################
# Create Instance Profile
####################
resource "aws_iam_instance_profile" "aem_app" {
  name = "${local.common_name_prefix}-instance-profile"
  role = module.aem_ec2_iam_role_prod.role_name
}

####################
# Invoke Module to create NRG AEM ec2 IAM Role
####################
module "aem_ec2_iam_role_prod" {
  source = "./modules/cross-account-role"
  providers = {
    aws = aws
  }

  role_name        = "svc-nrg-nrg-aem-mb-ec2-iam-role-${local.environment}"
  role_description = "NRG AEM ec2 IAM Role"

  trusted_arns = [
    "ec2.amazonaws.com",
    "backup.amazonaws.com",
    "lambda.amazonaws.com"
  ]

  policy_type          = local.policy_type
  managed_policy_names = [local.aws_s3_backup_policy_name, "service-role/${local.aws_backup_policy_name}", local.aws_s3_backup_restore_policy_name, local.aws_backup_restore_policy_name]

  inline_policies = {
    NRG_NRG_AEM_MB_Prod_ASG_Access            = data.aws_iam_policy_document.nrg_aem_mb_autoscalegroup_manage_access.json
    NRG_NRG_AEM_MB_Prod_ec2_Cloudwatch_Access = data.aws_iam_policy_document.nrg_aem_ec2_cloudwatch_access.json
    NRG_NRG_AEM_MB_Prod_ec2_Route53_Access    = data.aws_iam_policy_document.nrg_aem_ec2_route53_access.json
    NRG_NRG_AEM_MB_Prod_ec2_Access            = data.aws_iam_policy_document.nrg_aem_ec2_manage_tags_access.json
    NRG_NRG_AEM_MB_Prod_s3_Access             = data.aws_iam_policy_document.nrg_aem_prod_s3_bucket_policy.json
    NRG_NRG_AEM_MB_Prod_Backup_Access         = data.aws_iam_policy_document.nrg_aem_backup_read_access.json
    NRG_NRG_AEM_MB_Prod_IAM_Passrole_Access   = data.aws_iam_policy_document.nrg_mb_aem_iam_passrole_access.json
    NRG_NRG_AEM_MB_Prod_IAM_Backup_Passrole_Access   = data.aws_iam_policy_document.nrg_mb_aem_iam_passrole_backup_access_doc.json
    NRG_NRG_AEM_MB_Prod_SNS_Access                    = data.aws_iam_policy_document.nrg_mb_aem_ec2_role_sns_access.json
  }
}

####################
# Invoke Module to create NRG AEM Lambda Runtime Role used to register EC2 instances in DNS that are part of ASG
####################
module "aem_lambda_execution_role_prod" {
  source = "./modules/cross-account-role"

  role_name        = "svc-${local.company}-${local.brand}-${local.project}-lambda-execution-role-${local.environment}"
  role_description = "NRG AEM Lambda Execution Role"

  trusted_arns = [
    "lambda.amazonaws.com"
  ]

  policy_type          = local.policy_type
  managed_policy_names = local.environment_account_managed_policies
  inline_policies = {
    NRG_NRG_AEM_MB_Prod_ASG_Access         = data.aws_iam_policy_document.nrg_aem_autoscalegroup_lifecycle_access.json
    NRG_NRG_AEM_MB_Prod_ec2_Route53_Access = data.aws_iam_policy_document.nrg_aem_ec2_route53_access.json
    NRG_NRG_AEM_MB_Prod_ec2_Access         = data.aws_iam_policy_document.nrg_aem_ec2_manage_tags_access.json
  }
}

####################
# Invoke Module to create NRG AEM Lambda@Edge Execution Role used to execute lambda functions at Edge locations 
####################
module "aem_lambda_at_edge_execution_role_prod" {
  source = "./modules/cross-account-role"

  role_name        = "svc-${local.company}-${local.brand}-${local.project}-lambda-at-edge-execution-role-${local.environment}"
  role_description = "NRG AEM Lambda@Edge Execution Role"

  trusted_arns = [
    "lambda.amazonaws.com",
    "edgelambda.amazonaws.com"
  ]

  policy_type = local.policy_type
}

####################
# Origin Access Control to be used at CloudFront to serve the static files from S3 bucket. 
####################
resource "aws_cloudfront_origin_access_control" "mb_www_cf_oac" {
  name                              = "${aws_s3_bucket.nrg_prod_digital_ops_assets.id}-s3-${local.aws_region}-aws"
  description                       = "OAC for Digital OPs bucket to be used at NRG MB AEM WWW Cloud Front"
  origin_access_control_origin_type = "s3"
  signing_behavior                  = "always"
  signing_protocol                  = "sigv4"
}

####################
# Origin Access Control to be used at CloudFront to serve the static files from S3 bucket. 
####################
resource "aws_cloudfront_origin_access_control" "nrgprotects_www_cf_oac" {
  name                              = "${aws_s3_bucket.nrg_prod_digital_ops_assets.id}-s3-${local.aws_region}-amznws"
  description                       = "OAC for Digital OPs bucket to be used at NRG Protects WWW Cloud Front"
  origin_access_control_origin_type = "s3"
  signing_behavior                  = "always"
  signing_protocol                  = "sigv4"
}

####################
# Cache policy to be used at the Prelive NRG Protects WWW Cloud Front for AEM ALB Origin
####################
resource "aws_cloudfront_cache_policy" "nrgprotects-cf-aem-alb-origin-cache-policy-prelive" {
  name        = "${local.common_name_prefix}-nrgprotects-cf-aem-alb-origin-cache-policy-prelive"
  comment     = "Prelive NRG Protects Cloud Front cache policy for AEM ALB Custom Origin"
  default_ttl = 60
  max_ttl     = 60
  min_ttl     = 60
  parameters_in_cache_key_and_forwarded_to_origin {
    enable_accept_encoding_brotli = true
    enable_accept_encoding_gzip	= true
    cookies_config {
      cookie_behavior = "none"
    }
    headers_config {
      header_behavior = "whitelist"
      headers {
        items = ["Host"]
      }
    }
    query_strings_config {
      query_string_behavior = "whitelist"
      query_strings {
        items = ["filter","p", "emailId"]
      }
    }
  }
}

####################
# Cache policy to be used at the NRG Protects WWW Cloud Front for AEM ALB Origin
####################
resource "aws_cloudfront_cache_policy" "nrgprotects-cf-aem-alb-origin-cache-policy-prod" {
  name        = "${local.common_name_prefix}-nrgprotects-cf-aem-alb-origin-cache-policy-prod"
  comment     = "Prod NRG Protects Cloud Front cache policy for AEM ALB Custom Origin"
  default_ttl = 1800
  max_ttl     = 1800
  min_ttl     = 1800
  parameters_in_cache_key_and_forwarded_to_origin {
    enable_accept_encoding_brotli = true
    enable_accept_encoding_gzip	= true
    cookies_config {
      cookie_behavior = "none"
    }
    headers_config {
      header_behavior = "whitelist"
      headers {
        items = ["Host"]
      }
    }
    query_strings_config {
      query_string_behavior = "whitelist"
      query_strings {
        items = ["filter","p", "emailId"]
      }
    }
  }
}

####################
# Cache policy to be used at the NRG Protects WWW Cloud Front for S3 Origin
####################
resource "aws_cloudfront_cache_policy" "nrgprotects-cf-s3-origin-cache-policy" {
  name        = "${local.common_name_prefix}-nrgprotects-cf-s3-origin-cache-policy"
  comment     = "NRG Protects Cloud front cache policy for S3 Ops Assets origin"
  default_ttl = 60
  max_ttl     = 60
  min_ttl     = 60
  parameters_in_cache_key_and_forwarded_to_origin {
    enable_accept_encoding_brotli = true
    enable_accept_encoding_gzip	= true
    cookies_config {
      cookie_behavior = "none"
    }
    headers_config {
      header_behavior = "none"
    }
    query_strings_config {
      query_string_behavior = "none"
    }
  }
}

####################
# Cache policy to be used at the GME Prelive WWW Cloud Front ALB Origin
####################
resource "aws_cloudfront_cache_policy" "gme-cf-aem-alb-origin-cache-policy-prelive" {
  name        = "${local.common_name_prefix}-gme-cf-alb-origin-cache-policy-prelive"
  comment     = "Prelive GME Cloud front cache policy for GME ALB Custom Origin"
  default_ttl = 60
  max_ttl     = 60
  min_ttl     = 60
  parameters_in_cache_key_and_forwarded_to_origin {
    enable_accept_encoding_brotli = true
    enable_accept_encoding_gzip	= true
    cookies_config {
      cookie_behavior = "whitelist"
      
      cookies {
        items = ["analyticsLastLoginState", "language"]
      }
    }
    headers_config {
      header_behavior = "whitelist"
      headers {
        items = ["Host"]
      }
    }
    query_strings_config {
      query_string_behavior = "whitelist"
      query_strings {
        items = ["filter","p", "emailId", "sid"]
      }
    }
  }
}


####################
# Cache policy to be used at the GME Prelive WWW Cloud Front for S3 Origin
####################
resource "aws_cloudfront_cache_policy" "gme-cf-s3-origin-cache-policy" {
  name        = "${local.common_name_prefix}-gme-cf-s3-origin-cache-policy"
  comment     = "GME Cloud front cache policy for S3 Ops Assets origin"
  default_ttl = 60
  max_ttl     = 60
  min_ttl     = 60
  parameters_in_cache_key_and_forwarded_to_origin {
    enable_accept_encoding_brotli = true
    enable_accept_encoding_gzip	= true
    cookies_config {
      cookie_behavior = "none"
    }
    headers_config {
      header_behavior = "none"
    }
    query_strings_config {
      query_string_behavior = "none"
    }
  }
}

####################
# Cache policy to be used at the GME PROD WWW Cloud Front ALB Origin
####################
resource "aws_cloudfront_cache_policy" "gme-cf-aem-alb-origin-cache-policy-prod" {
  name        = "${local.common_name_prefix}-gme-cf-alb-origin-cache-policy-prod"
  comment     = "GME Prod Cloud front cache policy for GME ALB Custom Origin"
  default_ttl = 1800
  max_ttl     = 1800
  min_ttl     = 1800
  parameters_in_cache_key_and_forwarded_to_origin {
    enable_accept_encoding_brotli = true
    enable_accept_encoding_gzip	= true
    cookies_config {
      cookie_behavior = "whitelist"
      
      cookies {
        items = ["analyticsLastLoginState", "language"]
      }
    }
    headers_config {
      header_behavior = "whitelist"
      headers {
        items = ["Host"]
      }
    }
    query_strings_config {
      query_string_behavior = "whitelist"
      query_strings {
        items = ["filter","p", "emailId", "sid"]
      }
    }
  }
}

####################
# Cache policy to be used at the Prelive nrgstormcenter WWW Cloud Front for AEM ALB Origin
####################
resource "aws_cloudfront_cache_policy" "nrgstormcenter-cf-aem-alb-origin-cache-policy-prelive" {
  name        = "${local.common_name_prefix}-nrgstormcenter-cf-aem-alb-origin-cache-policy-prelive"
  comment     = "Prelive nrgstormcenter Cloud Front cache policy for AEM ALB Custom Origin"
  default_ttl = 60
  max_ttl     = 60
  min_ttl     = 60
  parameters_in_cache_key_and_forwarded_to_origin {
    enable_accept_encoding_brotli = true
    enable_accept_encoding_gzip	= true
    cookies_config {
      cookie_behavior = "none"
    }
    headers_config {
      header_behavior = "whitelist"
      headers {
        items = ["Host"]
      }
    }
    query_strings_config {
      query_string_behavior = "whitelist"
      query_strings {
        items = ["filter","p", "emailId"]
      }
    }
  }
}

####################
# Cache policy to be used at the nrgstormcenter Prelive WWW Cloud Front for S3 Origin
####################
resource "aws_cloudfront_cache_policy" "nrgstormcenter-cf-s3-origin-cache-policy-prelive" {
  name        = "${local.common_name_prefix}-nrgstormcenter-cf-s3-origin-cache-policy-prelive"
  comment     = "nrgstormcenter Cloud front cache policy for S3 Ops Assets origin"
  default_ttl = 60
  max_ttl     = 60
  min_ttl     = 60
  parameters_in_cache_key_and_forwarded_to_origin {
    enable_accept_encoding_brotli = true
    enable_accept_encoding_gzip	= true
    cookies_config {
      cookie_behavior = "none"
    }
    headers_config {
      header_behavior = "none"
    }
    query_strings_config {
      query_string_behavior = "none"
    }
  }
}

####################
# Cache policy to be used at the nrgstormcenter WWW Cloud Front for AEM ALB Origin
####################
resource "aws_cloudfront_cache_policy" "nrgstormcenter-cf-aem-alb-origin-cache-policy-prod" {
  name        = "${local.common_name_prefix}-nrgstormcenter-cf-aem-alb-origin-cache-policy-prod"
  comment     = "Prod nrgstormcenter Cloud Front cache policy for AEM ALB Custom Origin"
  default_ttl = 1800
  max_ttl     = 1800
  min_ttl     = 1800
  parameters_in_cache_key_and_forwarded_to_origin {
    enable_accept_encoding_brotli = true
    enable_accept_encoding_gzip	= true
    cookies_config {
      cookie_behavior = "none"
    }
    headers_config {
      header_behavior = "whitelist"
      headers {
        items = ["Host"]
      }
    }
    query_strings_config {
      query_string_behavior = "whitelist"
      query_strings {
        items = ["filter","p", "emailId"]
      }
    }
  }
}

####################
# Cache policy to be used at the nrgstormcenter Prod WWW Cloud Front for S3 Origin
####################
resource "aws_cloudfront_cache_policy" "nrgstormcenter-cf-s3-origin-cache-policy-prod" {
  name        = "${local.common_name_prefix}-nrgstormcenter-cf-s3-origin-cache-policy-prod"
  comment     = "nrgstormcenter Cloud front cache policy for S3 Ops Assets origin"
  default_ttl = 60
  max_ttl     = 60
  min_ttl     = 60
  parameters_in_cache_key_and_forwarded_to_origin {
    enable_accept_encoding_brotli = true
    enable_accept_encoding_gzip	= true
    cookies_config {
      cookie_behavior = "none"
    }
    headers_config {
      header_behavior = "none"
    }
    query_strings_config {
      query_string_behavior = "none"
    }
  }
}

####################
# Cache policy to be used at the Prelive NRG Microsites WWW Cloud Front for AEM ALB Origin
####################
resource "aws_cloudfront_cache_policy" "microsites-cf-aem-alb-origin-cache-policy-prelive" {
  name        = "${local.common_name_prefix}-microsites-cf-aem-alb-origin-cache-policy-prelive"
  comment     = "Prelive NRG Microsites Cloud Front cache policy for AEM ALB Custom Origin"
  default_ttl = 60
  max_ttl     = 60
  min_ttl     = 60
  parameters_in_cache_key_and_forwarded_to_origin {
    enable_accept_encoding_brotli = true
    enable_accept_encoding_gzip	= true
    cookies_config {
      cookie_behavior = "none"
    }
    headers_config {
      header_behavior = "whitelist"
      headers {
        items = ["Host"]
      }
    }
    query_strings_config {
      query_string_behavior = "whitelist"
      query_strings {
        items = ["filter","p", "emailId"]
      }
    }
  }
}

####################
# Cache policy to be used at the NRG Microsites WWW Cloud Front for AEM ALB Origin
####################
resource "aws_cloudfront_cache_policy" "microsites-cf-aem-alb-origin-cache-policy-prod" {
  name        = "${local.common_name_prefix}-microsites-cf-aem-alb-origin-cache-policy-prod"
  comment     = "Prod NRG Microsites Cloud Front cache policy for AEM ALB Custom Origin"
  default_ttl = 1800
  max_ttl     = 1800
  min_ttl     = 1800
  parameters_in_cache_key_and_forwarded_to_origin {
    enable_accept_encoding_brotli = true
    enable_accept_encoding_gzip	= true
    cookies_config {
      cookie_behavior = "none"
    }
    headers_config {
      header_behavior = "whitelist"
      headers {
        items = ["Host"]
      }
    }
    query_strings_config {
      query_string_behavior = "whitelist"
      query_strings {
        items = ["filter","p", "emailId"]
      }
    }
  }
}

####################
# Cache policy to be used at the NRG Microsites WWW Cloud Front for S3 Origin
####################
resource "aws_cloudfront_cache_policy" "microsites-cf-s3-origin-cache-policy" {
  name        = "${local.common_name_prefix}-microsites-cf-s3-origin-cache-policy"
  comment     = "Microsites Cloud front cache policy for S3 Ops Assets origin"
  default_ttl = 60
  max_ttl     = 60
  min_ttl     = 60
  parameters_in_cache_key_and_forwarded_to_origin {
    enable_accept_encoding_brotli = true
    enable_accept_encoding_gzip	= true
    cookies_config {
      cookie_behavior = "none"
    }
    headers_config {
      header_behavior = "none"
    }
    query_strings_config {
      query_string_behavior = "none"
    }
  }
}
####################
# Cache policy to be used at the CSI WWW Cloud Front for S3 Origin
####################
resource "aws_cloudfront_cache_policy" "csi-cf-s3-origin-cache-policy" {
  name        = "${local.common_name_prefix}-csi-cf-s3-origin-cache-policy"
  comment     = "CSI Cloud front cache policy for S3 Ops Assets origin"
  default_ttl = 60
  max_ttl     = 60
  min_ttl     = 60
  parameters_in_cache_key_and_forwarded_to_origin {
    enable_accept_encoding_brotli = true
    enable_accept_encoding_gzip	= true
    cookies_config {
      cookie_behavior = "none"
    }
    headers_config {
      header_behavior = "none"
    }
    query_strings_config {
      query_string_behavior = "none"
    }
  }
}

####################
# Cache policy to be used at the NRG Protects CSI Cloud Front for ALB Origin
####################
resource "aws_cloudfront_cache_policy" "csi-cf-aem-alb-origin-cache-policy" {
  name        = "${local.common_name_prefix}-csi-cf-alb-origin-cache-policy"
  comment     = "CSI Prod Cloud front cache policy for CSI ALB Custom Origin"
  default_ttl = 60
  max_ttl     = 60
  min_ttl     = 60
  parameters_in_cache_key_and_forwarded_to_origin {
    enable_accept_encoding_brotli = true
    enable_accept_encoding_gzip	= true
    cookies_config {
      cookie_behavior = "none"
    }
    headers_config {
      header_behavior = "none"
    }
    query_strings_config {
      query_string_behavior = "none"
    }
  }
}

####################
# Cache policy to be used at the DPTX WWW Cloud Front for Prelive S3 Origin
####################
resource "aws_cloudfront_cache_policy" "dptx-cf-s3-origin-cache-policy" {
  name        = "${local.common_name_prefix}-dptx-cf-s3-origin-cache-policy"
  comment     = "DPTX Cloud front cache policy for S3 Ops Assets origin"
  default_ttl = 60
  max_ttl     = 60
  min_ttl     = 60
  parameters_in_cache_key_and_forwarded_to_origin {
    enable_accept_encoding_brotli = true
    enable_accept_encoding_gzip	= true
    cookies_config {
      cookie_behavior = "none"
    }
    headers_config {
      header_behavior = "none"
    }
    query_strings_config {
      query_string_behavior = "none"
    }
  }
}

####################
# Cache policy to be used at the DPTX WWW Cloud Front for Prelive AEM ALB Origin
####################
resource "aws_cloudfront_cache_policy" "dptx-cf-aem-alb-origin-cache-policy-prelive" {
  name        = "${local.common_name_prefix}-dptx-cf-aem-alb-origin-cache-policy-prelive"
  comment     = "DPTX Prelive Cloud front cache policy for AEM ALB Custom Origin"
  default_ttl = 60
  max_ttl     = 60
  min_ttl     = 60
  parameters_in_cache_key_and_forwarded_to_origin {
    enable_accept_encoding_brotli = true
    enable_accept_encoding_gzip	= true
    cookies_config {
      cookie_behavior = "whitelist"
      cookies {
        items = ["language"]
      }
    }
    headers_config {
      header_behavior = "whitelist"
      headers {
        items = ["Host"]
      }
    }
    query_strings_config {
      query_string_behavior = "whitelist"
      query_strings {
        items = ["filter","p", "emailId"]
      }
    }
  }
}


####################
# Cache policy to be used at the DPTX WWW Cloud Front for Prod AEM ALB Origin
####################
resource "aws_cloudfront_cache_policy" "dptx-cf-aem-alb-origin-cache-policy" {
  name        = "${local.common_name_prefix}-dptx-cf-aem-alb-origin-cache-policy"
  comment     = "DPTX Cloud front cache policy for AEM ALB Custom Origin"
  default_ttl = 1800
  max_ttl     = 1800
  min_ttl     = 1800
  parameters_in_cache_key_and_forwarded_to_origin {
    enable_accept_encoding_brotli = true
    enable_accept_encoding_gzip	= true
    cookies_config {
      cookie_behavior = "whitelist"
      cookies {
        items = ["language"]
      }
    }
    headers_config {
      header_behavior = "whitelist"
      headers {
        items = ["Host"]
      }
    }
    query_strings_config {
      query_string_behavior = "whitelist"
      query_strings {
        items = ["filter","p", "emailId"]
      }
    }
  }
}


####################
# Cache policy to be used at the NRG Assets Cloud Front for Prelive S3 Origin
####################
resource "aws_cloudfront_cache_policy" "nrgassets-cf-s3-origin-cache-policy-prelive" {
  name        = "${local.common_name_prefix}-nrgassets-cf-s3-origin-cache-policy"
  comment     = "NRG Assets Cloud front cache policy for S3 Ops Assets origin"
  default_ttl = 3600
  max_ttl     = 3600
  min_ttl     = 3600
  parameters_in_cache_key_and_forwarded_to_origin {
    enable_accept_encoding_brotli = true
    enable_accept_encoding_gzip	= true
    cookies_config {
      cookie_behavior = "none"
    }
    headers_config {
      header_behavior = "none"
    }
    query_strings_config {
      query_string_behavior = "none"
    }
  }
}

####################
# Cache policy to be used at the NRG Assets Cloud Front for Prod S3 Origin
####################
resource "aws_cloudfront_cache_policy" "nrgassets-cf-s3-origin-cache-policy-prod" {
  name        = "${local.common_name_prefix}-nrgassets-cf-s3-origin-cache-policy-prod"
  comment     = "NRG Assets Cloud front cache policy for S3 Ops Assets origin"
  default_ttl = 3600
  max_ttl     = 3600
  min_ttl     = 3600
  parameters_in_cache_key_and_forwarded_to_origin {
    enable_accept_encoding_brotli = true
    enable_accept_encoding_gzip	= true
    cookies_config {
      cookie_behavior = "none"
    }
    headers_config {
      header_behavior = "none"
    }
    query_strings_config {
      query_string_behavior = "none"
    }
  }
}



####################
# Cache policy to be used at the NRG Assets Cloud Front for Prelive AEM ALB Origin
####################
resource "aws_cloudfront_cache_policy" "nrgassets-cf-aem-alb-origin-cache-policy-prelive" {
  name        = "${local.common_name_prefix}-nrgassets-cf-aem-alb-origin-cache-policy-prelive"
  comment     = "NRG Assets Prelive Cloud front cache policy for AEM ALB Custom Origin"
  default_ttl = 3600
  max_ttl     = 3600
  min_ttl     = 3600
  parameters_in_cache_key_and_forwarded_to_origin {
    enable_accept_encoding_brotli = true
    enable_accept_encoding_gzip	= true
    cookies_config {
      cookie_behavior = "none"
    }
    headers_config {
      header_behavior = "none"
    }
    query_strings_config {
      query_string_behavior = "none"
    }
  }
}


####################
# Cache policy to be used at the CIRRO WWW Cloud Front for Prelive S3 Origin
####################
resource "aws_cloudfront_cache_policy" "cirro-cf-s3-origin-cache-policy" {
  name        = "${local.common_name_prefix}-cirro-cf-s3-origin-cache-policy"
  comment     = "CIRRO Cloud front cache policy for S3 Ops Assets origin"
  default_ttl = 60
  max_ttl     = 60
  min_ttl     = 60
  parameters_in_cache_key_and_forwarded_to_origin {
    cookies_config {
      cookie_behavior = "none"
    }
    headers_config {
      header_behavior = "none"
    }
    query_strings_config {
      query_string_behavior = "none"
    }
    enable_accept_encoding_brotli = "true"
  }
}

####################
# Cache policy to be used at the CIRRO WWW Cloud Front for Prelive AEM ALB Origin
####################
resource "aws_cloudfront_cache_policy" "cirro-cf-aem-alb-origin-cache-policy-prelive" {
  name        = "${local.common_name_prefix}-cirro-cf-aem-alb-origin-cache-policy-prelive"
  comment     = "CIRRO Prelive Cloud front cache policy for AEM ALB Custom Origin"
  default_ttl = 60
  max_ttl     = 60
  min_ttl     = 60
  parameters_in_cache_key_and_forwarded_to_origin {
    cookies_config {
      cookie_behavior = "none"
    }
    headers_config {
      header_behavior = "whitelist"
      headers {
        items = ["Host"]
      }
    }
    query_strings_config {
      query_string_behavior = "none"
    }
    enable_accept_encoding_gzip = "true"
    enable_accept_encoding_brotli = "true"
  }
}

####################
# Cache policy to be used at the CIRRO WWW Cloud Front for Prod AEM ALB Origin
####################
resource "aws_cloudfront_cache_policy" "cirro-cf-aem-alb-origin-cache-policy-prod" {
  name        = "${local.common_name_prefix}-cirro-cf-aem-alb-origin-cache-policy-prod"
  comment     = "CIRRO Prod Cloud front cache policy for AEM ALB Custom Origin"
  default_ttl = 60
  max_ttl     = 60
  min_ttl     = 60
  parameters_in_cache_key_and_forwarded_to_origin {
    cookies_config {
      cookie_behavior = "none"
    }
     headers_config {
      header_behavior = "whitelist"
      headers {
        items = ["Host"]
      }
    }
    query_strings_config {
      query_string_behavior = "none"
    }
    enable_accept_encoding_gzip = "true"
    enable_accept_encoding_brotli = "true"
  }
}

####################
# Cache policy to be used at the XOOM WWW Cloud Front for Prod AEM ALB Origin
####################
resource "aws_cloudfront_cache_policy" "xoom-cf-aem-alb-origin-cache-policy-prod" {
  name        = "${local.common_name_prefix}-xoom-cf-aem-alb-origin-cache-policy-prod"
  comment     = "XOOM Prod Cloud front cache policy for AEM ALB Custom Origin"
  default_ttl = 60
  max_ttl     = 60
  min_ttl     = 60
  parameters_in_cache_key_and_forwarded_to_origin {
    cookies_config {
      cookie_behavior = "none"
    }
     headers_config {
      header_behavior = "whitelist"
      headers {
        items = ["Host"]
      }
    }
    query_strings_config {
      query_string_behavior = "none"
    }
    enable_accept_encoding_gzip = "true"
    enable_accept_encoding_brotli = "true"
  }
}

####################
# Cache policy to be used at the XOOM WWW Cloud Front for Prelive AEM ALB Origin
####################
resource "aws_cloudfront_cache_policy" "xoom-cf-aem-alb-origin-cache-policy-prelive" {
  name        = "${local.common_name_prefix}-xoom-cf-aem-alb-origin-cache-policy-prelive"
  comment     = "XOOM Prelive Cloud front cache policy for AEM ALB Custom Origin"
  default_ttl = 60
  max_ttl     = 60
  min_ttl     = 60
  parameters_in_cache_key_and_forwarded_to_origin {
    cookies_config {
      cookie_behavior = "none"
    }
    headers_config {
      header_behavior = "whitelist"
      headers {
        items = ["Host"]
      }
    }
    query_strings_config {
      query_string_behavior = "none"
    }
    enable_accept_encoding_gzip = "true"
    enable_accept_encoding_brotli = "true"
  }
}