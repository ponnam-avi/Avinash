####################
# Create s3 Bucket folder for project related artifacts from SAM (e.g. Lambda's and CloudFormation Templates)
# This s3 Bucket is created in the infrastructure-de-canada-prelive project
####################
resource "aws_s3_object" "de_canada_prelive_project_folder" {
  bucket       = data.terraform_remote_state.infrastructure_de_canada_prelive.outputs.s3_sam_bucket_id
  acl          = "private"
  key          = "${local.project}/"
  content_type = "application/x-directory"
}


####################
# Create mobile apis SAM artifacts folder for project related artifacts 
# This s3 Bucket is created in the infrastructure-de-canada-prelive project
####################
resource "aws_s3_object" "de_canada_mobile_api_folder" {
  bucket       = data.terraform_remote_state.infrastructure_de_canada_prelive.outputs.s3_sam_bucket_id
  acl          = "private"
  key          = "${local.sam_bucket_de_canada_mobile_api_folder_path}/"
  content_type = "application/x-directory"
}

#####################
### shop Resources ####
#####################

####################
##### Configure S3 Bucket for DE Canada Shop DEP (Deregulated) Site Static Assets #####
####################

####################
# Create S3 Bucket Policy
####################
resource "aws_s3_bucket_policy" "de_canada_prelive_shop_dep_s3_static_asset_policy" {
  bucket = aws_s3_bucket.de_canada_prelive_shop_dep_static_assets.id
  policy = data.aws_iam_policy_document.de_canada_prelive_shop_dep_s3_static_assets_policy_doc.json
}

####################
# Create S3 Bucket
####################
resource "aws_s3_bucket" "de_canada_prelive_shop_dep_static_assets" {
  bucket        = "${local.ccoe_naming_standards.site}-s3-${local.environment}-${local.brand}-${local.project}-shop-dep-static-assets"
  force_destroy = true

  tags = merge(
    local.common_tags,
    {
      Name           = "${local.common_name_prefix}-s3-shop-dep-static-assets"
      OWResourceName = "${local.ccoe_naming_standards.cloud_provider}-${local.common_name_prefix}-s3-shop-dep-static-assets"
    }
  )
}

####################
# To keep ACL on bucket; todo: bring aws recommended setting 'BucketOwnerEnforce' and remove acl
####################
resource "aws_s3_bucket_ownership_controls" "de_canada_prelive_shop_dep_static_assets" {
  bucket = aws_s3_bucket.de_canada_prelive_shop_dep_static_assets.id
  rule {
    object_ownership = "ObjectWriter"
  }
}

####################
# Set S3 Bucket ACL
####################
resource "aws_s3_bucket_acl" "de_canada_prelive_shop_dep_static_assets" {
  bucket     = aws_s3_bucket.de_canada_prelive_shop_dep_static_assets.id
  acl        = "private"
  depends_on = [aws_s3_bucket_ownership_controls.de_canada_prelive_shop_dep_static_assets]
}

####################
# Set s3 Bucket Versioning
####################
resource "aws_s3_bucket_versioning" "de_canada_prelive_shop_dep_static_assets" {
  bucket = aws_s3_bucket.de_canada_prelive_shop_dep_static_assets.id
  versioning_configuration {
    status = "Enabled"
  }
}

####################
# Set s3 Lifecycle Policy
####################
resource "aws_s3_bucket_lifecycle_configuration" "de_canada_prelive_shop_dep_static_assets" {
  bucket = aws_s3_bucket.de_canada_prelive_shop_dep_static_assets.id
  transition_default_minimum_object_size = "varies_by_storage_class"

  rule {
    id     = "shop-dep-static-assets"
    status = "Enabled"
    filter{}

    noncurrent_version_expiration {
      noncurrent_days = 21
    }
  }
}

####################
# Set s3 Website Configuration
####################
resource "aws_s3_bucket_website_configuration" "de_canada_prelive_shop_dep_static_assets" {
  bucket = aws_s3_bucket.de_canada_prelive_shop_dep_static_assets.id

  index_document {
    suffix = "index.html"
  }
}

####################
# Set s3 Server Side Encryption
####################
resource "aws_s3_bucket_server_side_encryption_configuration" "de_canada_prelive_shop_dep_static_assets" {
  bucket = aws_s3_bucket.de_canada_prelive_shop_dep_static_assets.id

  rule {
    apply_server_side_encryption_by_default {
      sse_algorithm = "AES256"
    }
  }
}

####################
##### Configure S3 Bucket for DE Canada Shop DERS (Regulated) Site Static Assets #####
####################

####################
# Create S3 Bucket Policy
####################
resource "aws_s3_bucket_policy" "de_canada_prelive_shop_ders_s3_static_asset_policy" {
  bucket = aws_s3_bucket.de_canada_prelive_shop_ders_static_assets.id
  policy = data.aws_iam_policy_document.de_canada_prelive_shop_ders_s3_static_assets_policy_doc.json
}

####################
# Create S3 Bucket
####################
resource "aws_s3_bucket" "de_canada_prelive_shop_ders_static_assets" {
  bucket        = "${local.ccoe_naming_standards.site}-s3-${local.environment}-${local.brand}-${local.project}-shop-ders-static-assets"
  force_destroy = true

  tags = merge(
    local.common_tags,
    {
      Name           = "${local.common_name_prefix}-s3-shop-ders-static-assets"
      OWResourceName = "${local.ccoe_naming_standards.cloud_provider}-${local.common_name_prefix}-s3-shop-ders-static-assets"
    }
  )
}

####################
# To keep ACL on bucket; todo: bring aws recommended setting 'BucketOwnerEnforce' and remove acl
####################
resource "aws_s3_bucket_ownership_controls" "de_canada_prelive_shop_ders_static_assets" {
  bucket = aws_s3_bucket.de_canada_prelive_shop_ders_static_assets.id
  rule {
    object_ownership = "ObjectWriter"
  }
}

####################
# Set S3 Bucket ACL
####################
resource "aws_s3_bucket_acl" "de_canada_prelive_shop_ders_static_assets" {
  bucket     = aws_s3_bucket.de_canada_prelive_shop_ders_static_assets.id
  acl        = "private"
  depends_on = [aws_s3_bucket_ownership_controls.de_canada_prelive_shop_ders_static_assets]
}

####################
# Set s3 Bucket Versioning
####################
resource "aws_s3_bucket_versioning" "de_canada_prelive_shop_ders_static_assets" {
  bucket = aws_s3_bucket.de_canada_prelive_shop_ders_static_assets.id
  versioning_configuration {
    status = "Enabled"
  }
}

####################
# Set s3 Lifecycle Policy
####################
resource "aws_s3_bucket_lifecycle_configuration" "de_canada_prelive_shop_ders_static_assets" {
  bucket = aws_s3_bucket.de_canada_prelive_shop_ders_static_assets.id
  transition_default_minimum_object_size = "varies_by_storage_class"

  rule {
    id     = "shop-ders-static-assets"
    status = "Enabled"
    filter{}

    noncurrent_version_expiration {
      noncurrent_days = 21
    }
  }
}

####################
# Set s3 Website Configuration
####################
resource "aws_s3_bucket_website_configuration" "de_canada_prelive_shop_ders_static_assets" {
  bucket = aws_s3_bucket.de_canada_prelive_shop_ders_static_assets.id

  index_document {
    suffix = "index.html"
  }
}

####################
# Set s3 Server Side Encryption
####################
resource "aws_s3_bucket_server_side_encryption_configuration" "de_canada_prelive_shop_ders_static_assets" {
  bucket = aws_s3_bucket.de_canada_prelive_shop_ders_static_assets.id

  rule {
    apply_server_side_encryption_by_default {
      sse_algorithm = "AES256"
    }
  }
}

#####################
### account Resources ###
#####################
####################
# Create s3 Bucket Policy for DE Canada account site static assets to let VPC endpoint access it
####################
resource "aws_s3_bucket_policy" "de_canada_prelive_account_s3_static_asset_policy" {
  bucket = aws_s3_bucket.de_canada_prelive_account_static_assets.id
  policy = data.aws_iam_policy_document.de_canada_prelive_account_s3_static_assets_policy_doc.json
}

####################
# Create s3 Bucket for DE Canada account site static assets
####################
resource "aws_s3_bucket" "de_canada_prelive_account_static_assets" {
  bucket        = "${local.ccoe_naming_standards.site}-s3-${local.environment}-${local.brand}-${local.project}-account-static-assets"
  force_destroy = true

  tags = merge(
    local.common_tags,
    {
      Name           = "${local.common_name_prefix}-s3-account-static-assets"
      OWResourceName = "${local.ccoe_naming_standards.cloud_provider}-${local.common_name_prefix}-s3-account-static-assets"
    }
  )
}

####################
# To keep ACL on bucket; todo: bring aws recommended setting 'BucketOwnerEnforce'
# and remove acl
####################
resource "aws_s3_bucket_ownership_controls" "de_canada_prelive_account_static_assets" {
  bucket = aws_s3_bucket.de_canada_prelive_account_static_assets.id
  rule {
    object_ownership = "ObjectWriter"
  }
}

####################
# Set s3 Bucket ACL for DE Canada account site static assets
####################
resource "aws_s3_bucket_acl" "de_canada_prelive_account_static_assets" {
  bucket     = aws_s3_bucket.de_canada_prelive_account_static_assets.id
  acl        = "private"
  depends_on = [aws_s3_bucket_ownership_controls.de_canada_prelive_account_static_assets]
}

####################
# Set s3 Bucket Versioning for DE Canada account site static assets
####################
resource "aws_s3_bucket_versioning" "de_canada_prelive_account_static_assets" {
  bucket = aws_s3_bucket.de_canada_prelive_account_static_assets.id
  versioning_configuration {
    status = "Enabled"
  }
}

####################
# Set s3 Lifecycle Policy for DE Canada account site static assets
####################
resource "aws_s3_bucket_lifecycle_configuration" "de_canada_prelive_account_static_assets" {
  bucket = aws_s3_bucket.de_canada_prelive_account_static_assets.id
  transition_default_minimum_object_size = "varies_by_storage_class"

  rule {
    id     = "account-static-assets"
    status = "Enabled"
    filter{}

    noncurrent_version_expiration {
      noncurrent_days = 21
    }
  }
}

####################
# Set s3 Website Configuration for DE Canada account site static assets
####################
resource "aws_s3_bucket_website_configuration" "de_canada_prelive_account_static_assets" {
  bucket = aws_s3_bucket.de_canada_prelive_account_static_assets.id

  index_document {
    suffix = "index.html"
  }
}

####################
# Set s3 Server Side Encryption for DE Canada account site static assets
####################
resource "aws_s3_bucket_server_side_encryption_configuration" "de_canada_prelive_account_static_assets" {
  bucket = aws_s3_bucket.de_canada_prelive_account_static_assets.id

  rule {
    apply_server_side_encryption_by_default {
      sse_algorithm = "AES256"
    }
  }
}

#########################
### Logging Resources ###
#########################

####################
# Create s3 Bucket for logging for Cloudfront
####################
resource "aws_s3_bucket" "de_canada_prelive_logs" {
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
# To keep ACL on bucket; todo: bring aws recommended setting 'BucketOwnerEnforce'
# and remove acl
####################
resource "aws_s3_bucket_ownership_controls" "de_canada_prelive_logs" {
  bucket = aws_s3_bucket.de_canada_prelive_logs.id
  rule {
    object_ownership = "ObjectWriter"
  }
}

####################
# Set s3 Bucket ACL for site logging
####################
resource "aws_s3_bucket_acl" "de_canada_prelive_logs" {
  bucket     = aws_s3_bucket.de_canada_prelive_logs.id
  acl        = "private"
  depends_on = [aws_s3_bucket_ownership_controls.de_canada_prelive_logs]
}

####################
# Set s3 Bucket Versioning for logging
####################
resource "aws_s3_bucket_versioning" "de_canada_prelive_logs" {
  bucket = aws_s3_bucket.de_canada_prelive_logs.id
  versioning_configuration {
    status = "Suspended"
  }
}

####################
# Set s3 Lifecycle Policy for logging
####################
resource "aws_s3_bucket_lifecycle_configuration" "de_canada_prelive_logs" {
  bucket = aws_s3_bucket.de_canada_prelive_logs.id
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
# Set s3 Server Side Encryption for logging
####################
resource "aws_s3_bucket_server_side_encryption_configuration" "de_canada_prelive_logs" {
  bucket = aws_s3_bucket.de_canada_prelive_logs.id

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
  bucket = aws_s3_bucket.de_canada_prelive_digital_ops_assets.id
  policy = data.aws_iam_policy_document.s3_ops_assets_policy_doc.json
}

####################
# Create s3 Bucket for site operations assets
####################
resource "aws_s3_bucket" "de_canada_prelive_digital_ops_assets" {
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
# To keep ACL on bucket; todo: bring aws recommended setting 'BucketOwnerEnforce'
# and remove acl
####################
resource "aws_s3_bucket_ownership_controls" "de_canada_prelive_digital_ops_assets" {
  bucket = aws_s3_bucket.de_canada_prelive_digital_ops_assets.id
  rule {
    object_ownership = "ObjectWriter"
  }
}

####################
# Set s3 Bucket ACL for site operations assets
####################
resource "aws_s3_bucket_acl" "de_canada_prelive_digital_ops_assets" {
  bucket     = aws_s3_bucket.de_canada_prelive_digital_ops_assets.id
  acl        = "private"
  depends_on = [aws_s3_bucket_ownership_controls.de_canada_prelive_digital_ops_assets]
}

####################
# Set s3 Bucket Versioning for site operations assets
####################
resource "aws_s3_bucket_versioning" "de_canada_prelive_digital_ops_assets" {
  bucket = aws_s3_bucket.de_canada_prelive_digital_ops_assets.id
  versioning_configuration {
    status = "Enabled"
  }
}

####################
# Set s3 Lifecycle Policy for site operations assets
####################
resource "aws_s3_bucket_lifecycle_configuration" "de_canada_prelive_digital_ops_assets" {
  bucket = aws_s3_bucket.de_canada_prelive_digital_ops_assets.id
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
resource "aws_s3_bucket_server_side_encryption_configuration" "de_canada_prelive_digital_ops_assets" {
  bucket = aws_s3_bucket.de_canada_prelive_digital_ops_assets.id

  rule {
    apply_server_side_encryption_by_default {
      sse_algorithm = "AES256"
    }
  }
}

####################
# Create s3 Bucket object to upload de_canada shop operations configuration files like vanities, redirects, mainteanance block, favicon.ico etc...
# Not uploading config files from terraform at this point as these config might be managed externally.
####################
resource "aws_s3_object" "de_canada_shop_ops_config_folder" {
  bucket       = aws_s3_bucket.de_canada_prelive_digital_ops_assets.id
  acl          = "private"
  key          = "${local.s3_de_canada_shop_ops_config_folder_prelive}/"
  content_type = "application/x-directory"
}

####################
# Create s3 Bucket object to upload de_canada account operations configuration files like vanities, redirects, mainteanance block, favicon.ico etc...
# Not uploading config files from terraform at this point as these config might be managed externally.
####################
resource "aws_s3_object" "de_canada_account_ops_config_folder" {
  bucket       = aws_s3_bucket.de_canada_prelive_digital_ops_assets.id
  acl          = "private"
  key          = "${local.s3_de_canada_account_ops_config_folder_prelive}/"
  content_type = "application/x-directory"
}

####################
# Create s3 Bucket Policy for Enrollment Artifacts
####################
resource "aws_s3_bucket_policy" "de_canada_prelive_oe_artifacts" {
  bucket = aws_s3_bucket.de_canada_prelive_oe_artifacts.id
  policy = data.aws_iam_policy_document.nrg_de_canada_prelive_s3_oe_artifacts.json
}

####################
# Create s3 Bucket for Enrollment artifacts
####################
resource "aws_s3_bucket" "de_canada_prelive_oe_artifacts" {
  bucket        = "${local.ccoe_naming_standards.site}-s3-${local.environment}-${local.project}-enrollment-artifacts"
  force_destroy = true

  tags = merge(
    local.common_tags,
    {
      Name           = "${local.common_name_prefix}-s3-enrollment-artifacts"
      OWResourceName = "${local.ccoe_naming_standards.cloud_provider}-${local.common_name_prefix}-s3-enrollment-artifacts"
    }
  )
}

####################
# To keep ACL on bucket; todo: bring aws recommended setting 'BucketOwnerEnforce'
# and remove acl
####################
resource "aws_s3_bucket_ownership_controls" "de_canada_prelive_oe_artifacts" {
  bucket = aws_s3_bucket.de_canada_prelive_oe_artifacts.id
  rule {
    object_ownership = "ObjectWriter"
  }
}

####################
# Set s3 Bucket ACL for site Enrollment Artifacts
####################
resource "aws_s3_bucket_acl" "de_canada_prelive_oe_artifacts" {
  bucket     = aws_s3_bucket.de_canada_prelive_oe_artifacts.id
  acl        = "private"
  depends_on = [aws_s3_bucket_ownership_controls.de_canada_prelive_oe_artifacts]
}

####################
# Set s3 Bucket Versioning for Enrollment Artifacts
####################
resource "aws_s3_bucket_versioning" "de_canada_prelive_oe_artifacts" {
  bucket = aws_s3_bucket.de_canada_prelive_oe_artifacts.id
  versioning_configuration {
    status = "Suspended"
  }
}

####################
# Set s3 Server Side Encryption for Enrollment Artifacts 
####################
resource "aws_s3_bucket_server_side_encryption_configuration" "de_canada_prelive_oe_artifacts" {
  bucket = aws_s3_bucket.de_canada_prelive_oe_artifacts.id

  rule {
    apply_server_side_encryption_by_default {
      sse_algorithm = "AES256"
    }
  }
}

####################
# Create s3 Bucket Policy for Regulated Enrollment Artifacts
####################
resource "aws_s3_bucket_policy" "de_canada_prelive_oe_reg_artifacts" {
  bucket = aws_s3_bucket.de_canada_prelive_oe_reg_artifacts.id
  policy = data.aws_iam_policy_document.nrg_de_canada_prelive_s3_oe_reg_artifacts.json
}

####################
# Create s3 Bucket for Regulated Enrollment artifacts
####################
resource "aws_s3_bucket" "de_canada_prelive_oe_reg_artifacts" {
  bucket        = "${local.ccoe_naming_standards.site}-s3-${local.environment}-${local.project}-regulated-enrollment-artifacts"
  force_destroy = true

  tags = merge(
    local.common_tags,
    {
      Name           = "${local.common_name_prefix}-s3-regulated-enrollment-artifacts"
      OWResourceName = "${local.ccoe_naming_standards.cloud_provider}-${local.common_name_prefix}-s3-regulated-enrollment-artifacts"
    }
  )
}

####################
# To keep ACL on bucket; todo: bring aws recommended setting 'BucketOwnerEnforce'
# and remove acl
####################
resource "aws_s3_bucket_ownership_controls" "de_canada_prelive_oe_reg_artifacts" {
  bucket = aws_s3_bucket.de_canada_prelive_oe_reg_artifacts.id
  rule {
    object_ownership = "ObjectWriter"
  }
}

####################
# Set s3 Bucket ACL for site Regulated Enrollment Artifacts
####################
resource "aws_s3_bucket_acl" "de_canada_prelive_oe_reg_artifacts" {
  bucket     = aws_s3_bucket.de_canada_prelive_oe_reg_artifacts.id
  acl        = "private"
  depends_on = [aws_s3_bucket_ownership_controls.de_canada_prelive_oe_reg_artifacts]
}

####################
# Set s3 Bucket Versioning for Regulated Enrollment Artifacts
####################
resource "aws_s3_bucket_versioning" "de_canada_prelive_oe_reg_artifacts" {
  bucket = aws_s3_bucket.de_canada_prelive_oe_reg_artifacts.id
  versioning_configuration {
    status = "Suspended"
  }
}

####################
# Set s3 Server Side Encryption for Regulated Enrollment Artifacts
####################
resource "aws_s3_bucket_server_side_encryption_configuration" "de_canada_prelive_oe_reg_artifacts" {
  bucket = aws_s3_bucket.de_canada_prelive_oe_reg_artifacts.id

  rule {
    apply_server_side_encryption_by_default {
      sse_algorithm = "AES256"
    }
  }
}

####################
# Create S3 Bucket for Business Report Assets using existing module
####################
module "de_canada_prelive_business_report_assets" {
  source = "app.terraform.io/nrg-digital/digital-create-private-bucket/aws"
 
  bucket_id                              = "${local.ccoe_naming_standards.site}-s3-${local.environment}-${local.brand}-${local.project}-business-report-assets"
  versioning_configuration_status       = "Enabled"
  lifecycle_rule_id                     = "${local.brand}-business-report-assets"
  lifecycle_rule_status                 = "Enabled"
  lifecycle_rule_noncurrent_version_expiration_days = 30
  tags = merge(local.common_tags, {
    Name           = "${local.common_name_prefix}-s3-business-report-assets"
    OWResourceName = "${local.ccoe_naming_standards.cloud_provider}-${local.common_name_prefix}-s3-business-report-assets"
  })
}
 
####################
# Create OAM folder in Business Report Assets bucket
####################
resource "aws_s3_object" "de_canada_prelive_business_report_assets_oam_folder" {
  bucket       = module.de_canada_prelive_business_report_assets.bucket_id
  acl          = "private"
  key          = "oam/"
  content_type = "application/x-directory"
}



