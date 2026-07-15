####################
# Get handle do account canonical user id
####################
data "aws_canonical_user_id" "current" {}

####################
# Get Terraform State from infrastructure-nrg-sandbox Workspace
####################
data "terraform_remote_state" "nrg_sandbox_infrastructure_workspace" {
  backend = "remote"
  config = {
    organization = "nrg-digital"
    workspaces = {
      name = "infrastructure-nrg-sandbox"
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
      name = "infrastructure-nrg-shared-network-sandbox"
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
data "terraform_remote_state" "nrg_shared_tooling_digital_home_dev_image_builder_workspace" {
  backend = "remote"
  config = {
    organization = "nrg-digital"
    workspaces = {
      name = "nrg-shared-tooling-digital-home-dev-image-builder"
    }
  }
}

####################
# Get reference to VPC from Terraform Cloud state
#
# Note: vpc_id is used throughout project
####################
data "aws_vpc" "nrg_sandbox_vpc" {
  id = data.terraform_remote_state.nrg_sandbox_infrastructure_workspace.outputs.vpc_id
}


####################
# AEM Project (Adobe Experience Manager)
# Create s3 Bucket folder for AEM software packages used during initial environment provisioning in nrg-aem/sandbox project.
####################
resource "aws_s3_object" "aem_premium_brand_project_folder" {
  bucket       = data.terraform_remote_state.nrg_sandbox_infrastructure_workspace.outputs.s3_sam_bucket_id
  acl          = "private"
  key          = "${local.s3_aem_software_path}/"
  content_type = "application/x-directory"
}

####################
# AEM Project (Adobe Experience Manager)
# Create s3 Bucket folder for WWW Dispatcher used during initial environment provisioning in nrg-aem/sandbox project.
####################
resource "aws_s3_object" "aem_premium_brand_www_dispatcher_folder" {
  bucket       = data.terraform_remote_state.nrg_sandbox_infrastructure_workspace.outputs.s3_sam_bucket_id
  acl          = "private"
  key          = "${local.s3_aem_sandbox_www_dispatcher_config_path}/"
  content_type = "application/x-directory"
}

####################
# Create s3 Bucket Policy
####################
resource "aws_s3_bucket_policy" "s3_static_asset_policy" {
  bucket = aws_s3_bucket.nrg_sandbox_static_assets.id
  policy = data.aws_iam_policy_document.s3_static_assets_policy_doc.json
}

####################
# Create s3 Bucket for site static assets
####################
resource "aws_s3_bucket" "nrg_sandbox_static_assets" {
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
resource "aws_s3_bucket_ownership_controls" "nrg_sandbox_static_assets" {
  bucket = aws_s3_bucket.nrg_sandbox_static_assets.id
  rule {
    object_ownership = "${local.bucket_object_ownership}"
  }
}
resource "aws_s3_bucket_acl" "nrg_sandbox_static_assets" {
  bucket = aws_s3_bucket.nrg_sandbox_static_assets.id
  acl = "private"
  depends_on = [aws_s3_bucket_ownership_controls.nrg_sandbox_static_assets]
}

####################
# Set s3 Bucket Versioning for site static assets
####################
resource "aws_s3_bucket_versioning" "nrg_sandbox_static_assets" {
  bucket = aws_s3_bucket.nrg_sandbox_static_assets.id
  versioning_configuration {
    status = "Enabled"
  }
}

####################
# Set s3 Lifecycle Policy for site static assets
####################
resource "aws_s3_bucket_lifecycle_configuration" "nrg_sandbox_static_assets" {
  bucket = aws_s3_bucket.nrg_sandbox_static_assets.id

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
resource "aws_s3_bucket_server_side_encryption_configuration" "nrg_sandbox_static_assets" {
  bucket = aws_s3_bucket.nrg_sandbox_static_assets.id

  rule {
    apply_server_side_encryption_by_default {
      sse_algorithm = "AES256"
    }
  }
}

####################
# Create s3 Bucket Policy
####################
resource "aws_s3_bucket_policy" "nrg_sandbox_aem_backups" {
  bucket = aws_s3_bucket.nrg_sandbox_aem_backups.id
  policy = data.aws_iam_policy_document.s3_aem_backups_policy_doc.json
}

####################
# Create s3 Bucket for AEM Backups
####################
resource "aws_s3_bucket" "nrg_sandbox_aem_backups" {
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
resource "aws_s3_bucket_ownership_controls" "nrg_sandbox_aem_backups" {
  bucket = aws_s3_bucket.nrg_sandbox_aem_backups.id
  rule {
    object_ownership = "${local.bucket_object_ownership}"
  }
}
resource "aws_s3_bucket_acl" "nrg_sandbox_aem_backups" {
  bucket = aws_s3_bucket.nrg_sandbox_aem_backups.id
  acl = "private"
  depends_on = [aws_s3_bucket_ownership_controls.nrg_sandbox_aem_backups]
}

####################
# Set s3 Bucket Versioning for AEM Backups
####################
resource "aws_s3_bucket_versioning" "nrg_sandbox_aem_backups" {
  bucket = aws_s3_bucket.nrg_sandbox_aem_backups.id
  versioning_configuration {
    status = "Enabled"
  }
}

####################
# Set s3 Lifecycle Policy for AEM Backups
####################
resource "aws_s3_bucket_lifecycle_configuration" "nrg_sandbox_aem_backups" {
  bucket = aws_s3_bucket.nrg_sandbox_aem_backups.id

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
resource "aws_s3_bucket_server_side_encryption_configuration" "nrg_sandbox_aem_backups" {
  bucket = aws_s3_bucket.nrg_sandbox_aem_backups.id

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
  bucket = aws_s3_bucket.nrg_sandbox_aem_logs.id
  policy = data.aws_iam_policy_document.s3_logs_policy_doc.json
}

####################
# Create s3 Bucket for logs
####################
resource "aws_s3_bucket" "nrg_sandbox_aem_logs" {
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
resource "aws_s3_bucket_ownership_controls" "nrg_sandbox_aem_logs" {
  bucket = aws_s3_bucket.nrg_sandbox_aem_logs.id
  rule {
    object_ownership = "${local.bucket_object_ownership}"
  }
}
resource "aws_s3_bucket_acl" "nrg_sandbox_aem_logs" {
  bucket = aws_s3_bucket.nrg_sandbox_aem_logs.id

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
  depends_on = [aws_s3_bucket_ownership_controls.nrg_sandbox_aem_logs]
}

####################
# Set s3 Bucket Versioning for Logging
####################
resource "aws_s3_bucket_versioning" "nrg_sandbox_aem_logs" {
  bucket = aws_s3_bucket.nrg_sandbox_aem_logs.id
  versioning_configuration {
    status = "Disabled"
  }
}

####################
# Set s3 Lifecycle Policy for Logging
####################
resource "aws_s3_bucket_lifecycle_configuration" "nrg_sandbox_aem_logs" {
  bucket = aws_s3_bucket.nrg_sandbox_aem_logs.id
  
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
resource "aws_s3_bucket_server_side_encryption_configuration" "nrg_sandbox_aem_logs" {
  bucket = aws_s3_bucket.nrg_sandbox_aem_logs.id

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
  bucket = aws_s3_bucket.nrg_sandbox_digital_ops_assets.id
  policy = data.aws_iam_policy_document.s3_ops_assets_policy_doc.json
}

####################
# Create s3 Bucket for site operations assets
####################
resource "aws_s3_bucket" "nrg_sandbox_digital_ops_assets" {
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
resource "aws_s3_bucket_ownership_controls" "nrg_sandbox_digital_ops_assets" {
  bucket = aws_s3_bucket.nrg_sandbox_digital_ops_assets.id
  rule {
    object_ownership = "${local.bucket_object_ownership}"
  }
}
resource "aws_s3_bucket_acl" "nrg_sandbox_digital_ops_assets" {
  bucket = aws_s3_bucket.nrg_sandbox_digital_ops_assets.id
  acl = "private"
  depends_on = [aws_s3_bucket_ownership_controls.nrg_sandbox_digital_ops_assets]
}

####################
# Set s3 Bucket Versioning for site operations assets
####################
resource "aws_s3_bucket_versioning" "nrg_sandbox_digital_ops_assets" {
  bucket = aws_s3_bucket.nrg_sandbox_digital_ops_assets.id
  versioning_configuration {
    status = "Enabled"
  }
}

####################
# Set s3 Lifecycle Policy for site operations assets
####################
resource "aws_s3_bucket_lifecycle_configuration" "nrg_sandbox_digital_ops_assets" {
  bucket = aws_s3_bucket.nrg_sandbox_digital_ops_assets.id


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
resource "aws_s3_bucket_server_side_encryption_configuration" "nrg_sandbox_digital_ops_assets" {
  bucket = aws_s3_bucket.nrg_sandbox_digital_ops_assets.id

  rule {
    apply_server_side_encryption_by_default {
      sse_algorithm = "AES256"
    }
  }
}

####################
# Create s3 Bucket object to upload AEM WWW Dispatcher configuration files.
###################
 resource "aws_s3_object" "upload_aem_dispatcher_config_files" {
  for_each = fileset("${path.module}/configs/apache/sandbox/www-dispatcher", "**")
  bucket   = local.aem_software_s3_bucket
  key      = "aem/premium-brand/sandbox/www-dispatcher/${each.value}"
  source   = "${path.module}/configs/apache/sandbox/www-dispatcher/${each.value}"
  etag     = filemd5("${path.module}/configs/apache/sandbox/www-dispatcher/${each.value}")
}

####################
# Create s3 Bucket object to upload AEM WWW Dispatcher configuration files.
###################
 resource "aws_s3_object" "upload_aem_dispatcher_module_files" {
  for_each = fileset("${path.module}/configs/aem/dispatcher-module", "**")
  bucket   = local.aem_software_s3_bucket
  key      = "aem/premium-brand/sandbox/dispatcher-module/${each.value}"
  source   = "${path.module}/configs/aem/dispatcher-module/${each.value}"
  etag     = filemd5("${path.module}/configs/aem/dispatcher-module/${each.value}")
}

resource "aws_s3_object" "reliant_ops_config_folder" {
  bucket       = aws_s3_bucket.nrg_sandbox_digital_ops_assets.id
  acl          = "private"
  key          = "${local.s3_reliant_ops_config_folder_sandbox}/"
  content_type = "application/x-directory"
}

resource "aws_s3_object" "de_canada_ops_config_folder" {
  bucket       = aws_s3_bucket.nrg_sandbox_digital_ops_assets.id
  acl          = "private"
  key          = "${local.s3_de_canada_ops_config_folder_sandbox}/"
  content_type = "application/x-directory"
}

resource "aws_s3_object" "de_ops_config_folder" {
  bucket       = aws_s3_bucket.nrg_sandbox_digital_ops_assets.id
  acl          = "private"
  key          = "${local.s3_de_ops_config_folder_sandbox}/"
  content_type = "application/x-directory"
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
  role = module.aem_ec2_iam_role_sandbox.role_name
}

####################
# Invoke Module to create NRG AEM ec2 IAM Role
####################
module "aem_ec2_iam_role_sandbox" {
  source = "./modules/cross-account-role"
  providers = {
    aws = aws
  }

  role_name        = "svc-nrg-nrg-aem-ec2-iam-role-${local.environment}"
  role_description = "NRG AEM ec2 IAM Role"

  trusted_arns = [
    "ec2.amazonaws.com",
    "backup.amazonaws.com",
    "lambda.amazonaws.com"
  ]
  policy_type          = local.policy_type
  managed_policy_names = [local.aws_s3_backup_policy_name, "service-role/${local.aws_backup_policy_name}", local.aws_s3_backup_restore_policy_name, local.aws_backup_restore_policy_name]

  inline_policies = {
    NRG_NRG_AEM_Sandbox_ASG_Access            = data.aws_iam_policy_document.nrg_aem_autoscalegroup_manage_access.json
    NRG_NRG_AEM_Sandbox_ec2_Cloudwatch_Access = data.aws_iam_policy_document.nrg_aem_ec2_cloudwatch_access.json
    NRG_NRG_AEM_Sandbox_ec2_Route53_Access    = data.aws_iam_policy_document.nrg_aem_ec2_route53_access.json
    NRG_NRG_AEM_Sandbox_ec2_Access            = data.aws_iam_policy_document.nrg_aem_ec2_manage_tags_access.json
    NRG_NRG_AEM_Sandbox_s3_Access             = data.aws_iam_policy_document.nrg_aem_sandbox_s3_bucket_policy.json
    NRG_NRG_AEM_Dev_Backup_Access         = data.aws_iam_policy_document.nrg_aem_backup_read_access.json
    NRG_NRG_AEM_Dev_IAM_Passrole_Access   = data.aws_iam_policy_document.nrg_pb_aem_iam_passrole_access.json
    NRG_NRG_AEM_Dev_IAM_Backup_Passrole_Access   = data.aws_iam_policy_document.nrg_pb_aem_iam_passrole_backup_access_doc.json
    NRG_NRG_AEM_Dev_SNS_Access                    = data.aws_iam_policy_document.nrg_pb_aem_ec2_role_sns_access.json
  }
}

####################
# Invoke Module to create NRG AEM Lambda Runtime Role used to register EC2 instances in DNS that are part of ASG
####################
module "aem_lambda_execution_role_sandbox" {
  source = "./modules/cross-account-role"

  role_name        = "svc-${local.company}-${local.brand}-${local.project}-lambda-execution-role-${local.environment}"
  role_description = "NRG AEM Lambda Execution Role"

  trusted_arns = [
    "lambda.amazonaws.com"
  ]

  policy_type          = local.policy_type
  managed_policy_names = local.environment_account_managed_policies
  inline_policies = {
    NRG_NRG_AEM_Sandbox_ASG_Access         = data.aws_iam_policy_document.nrg_aem_autoscalegroup_lifecycle_access.json
    NRG_NRG_AEM_Sandbox_ec2_Route53_Access = data.aws_iam_policy_document.nrg_aem_ec2_route53_access.json
    NRG_NRG_AEM_Sandbox_ec2_Access         = data.aws_iam_policy_document.nrg_aem_ec2_manage_tags_access.json
  }
}

####################
# Invoke Module to create NRG AEM Lambda@Edge Execution Role used to execute lambda functions at Edge locations 
####################
module "aem_lambda_at_edge_execution_role_sandbox" {
  source = "./modules/cross-account-role"

  role_name        = "svc-${local.company}-${local.brand}-${local.project}-lambda-at-edge-execution-role-${local.environment}"
  role_description = "NRG AEM Lambda@Edge Execution Role"

  trusted_arns = [
    "lambda.amazonaws.com",
    "edgelambda.amazonaws.com"
  ]

  policy_type = local.policy_type
  inline_policies = {
    LAE_CloudWatch_Logs_Access = data.aws_iam_policy_document.lae_cloudwatch_logs_access_policy_doc.json
  }
}
