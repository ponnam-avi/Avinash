
#####################
# Get Terraform State from infrastructure-nrg-digital-marketing-stage Workspace
#####################
data "terraform_remote_state" "infrastructure_nrg_digital_marketing_stage" {
  backend = "remote"
  config = {
    organization = "nrg-digital"
    workspaces = {
      name = "infrastructure-nrg-digital-marketing-stage"
    }
  }
}
####################
# Get Terraform State from infrastructure-nrg-shared-network Workspace
####################
data "terraform_remote_state" "nrg_shared_network_infrastructure_workspace" {
  backend = "remote"
  config = {
    organization = "nrg-digital"
    workspaces = {
      name = "infrastructure-nrg-shared-network-stage"
    }
  }
}
####################
# Get Terraform State from infrastructure-nrg-shared-network Workspace
####################
data "terraform_remote_state" "nrg_shared_network_infrastructure_workspace_core" {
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
# Create a VPC Origin for CloudFront Distribution
####################
/* resource "aws_cloudfront_vpc_origin" "marketing_alb_origin" {
  vpc_origin_endpoint_config {
    name                   = "${local.common_name_prefix}-marketing-alb-vpc-origin"
    arn                    = aws_lb.digital_marketing_alb.arn
    http_port              = 80
    https_port             = 443
    origin_protocol_policy = "https-only"

    origin_ssl_protocols {
      items    = ["TLSv1.2"]
      quantity = 1
    }
  }
  tags = merge(
    local.common_tags,
    {
      Name           = "${local.common_name_prefix}-cloudfront-vpc-origin"
      OWResourceName = "${local.ccoe_naming_standards.cloud_provider}-${local.common_name_prefix}-cloudfront-vpc-origin"
    }
  ) 
}
 */
####################
# Create s3 Bucket for digital_marketing
####################
module "digital_ops_assets_s3" {
  source                          = "app.terraform.io/nrg-digital/digital-create-private-bucket/aws"
  bucket_id                       = "${local.ops_bucket_name}"
  versioning_configuration_status = "Enabled"
  tags = merge(local.common_tags, {
    Name           = "${local.common_name_prefix}-digital_marketing-ops-assets"
    OWResourceName = "${local.ccoe_naming_standards.cloud_provider}-${local.common_name_prefix}-digital_marketing-ops-assets"
  })
}

resource "aws_s3_object" "wheelock_ops_config_folder" {
  bucket       = module.digital_ops_assets_s3.bucket_id
  acl          = "private"
  key          = "${local.s3_wheelock_ops_config_folder}/"
  content_type = "application/x-directory"
}

resource "aws_s3_object" "marketing_microsites_ops_config_folders" {
  bucket       = module.digital_ops_assets_s3.bucket_id
  key          = "${local.s3_marketing_microsites_ops_config_folder}/"
  acl          = "private"
  content_type = "application/x-directory"
}

####################
# Create s3 Bucket for digital_marketing logs
####################

module "digital_logs_s3" {
  source                                            = "app.terraform.io/nrg-digital/digital-create-private-bucket/aws"
  bucket_id                                         = "${local.ccoe_naming_standards.site}-s3-${local.environment}-${local.brand}-digital-marketing-logs"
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
# Create CloudWatch log group for digital marketing apps
####################
resource "aws_cloudwatch_log_group" "digital_marketing_cloudwatch_log_group" {
  name              = "${local.brand}-${local.project}-${local.environment}-log-group"
  retention_in_days = 90

  tags = merge(local.common_tags, {
    Name = "${local.common_name_prefix}-log-group"
  })
}

####################
# Create s3 Bucket Policy for digital marketing bucket
####################
resource "aws_s3_bucket_policy" "s3_ops_assets_policy" {
  bucket = module.digital_ops_assets_s3.bucket_id
  policy = data.aws_iam_policy_document.s3_ops_assets_policy_doc.json
  depends_on = [ module.digital_ops_assets_s3 ]
}

####################
# Create s3 Bucket for digital_marketing sam artifacts
####################
module "sam_artifacts_s3" {

  source = "app.terraform.io/nrg-digital/digital-create-private-bucket/aws"
  bucket_id = "${local.ccoe_naming_standards.site}-s3-${local.environment}-${local.brand}-digitalmarketing-sam-artifacts"
  acl                                               = "private"
  lifecycle_rule_id                                 = "${local.brand}-sam-artifacts"
  lifecycle_rule_status                             = "Enabled"
  lifecycle_rule_noncurrent_version_expiration_days = 30
  versioning_configuration_status                   = "Enabled"

  tags = merge(
    local.common_tags,
    {
    Name           = "${local.common_name_prefix}-s3-sam-artifacts"
    OWResourceName = "${local.ccoe_naming_standards.cloud_provider}-${local.common_name_prefix}-s3-sam-artifacts"
    }
 )
}

resource "aws_s3_object" "marketing_microsites_sam_artifacts_folders" {
  for_each = {
    for app in local.digital_marketing_apps : app => app
    if app != "wheelock"
  }

  bucket       = module.sam_artifacts_s3.bucket_id
  key          = "${local.sam_bucket_marketing_microsites_folder_path}/${each.value}/"
  acl          = "private"
  content_type = "application/x-directory"
}


resource "aws_s3_object" "wheelock_sam_artifacts_folder" {
  bucket       = module.sam_artifacts_s3.bucket_id
  acl          = "private"
  key          = "${local.sam_bucket_wheelock_folder_path}/"
  content_type = "application/x-directory"
}

####################
# Create s3 Bucket for digital_marketing static assets
####################

module "digital_marketing_static_assets_s3" {
  source = "app.terraform.io/nrg-digital/digital-create-private-bucket/aws"
  bucket_id                                 = "${local.ccoe_naming_standards.site}-s3-${local.environment}-${local.brand}-digital-marketing-static-assets"
  versioning_configuration_status           = "Enabled"

  tags = merge(
    local.common_tags,
    {
      Name           = "${local.common_name_prefix}-s3-digital-marketing-static-assets"
      OWResourceName = "${local.ccoe_naming_standards.cloud_provider}-${local.common_name_prefix}-s3-digital-marketing-static-assets"
    }
  )
}

resource "aws_s3_object" "marketing_microsites_static_assets_folders" {
  for_each = {
    for app in local.digital_marketing_apps : app => app
    if app != "wheelock"
  }

  bucket       = module.digital_marketing_static_assets_s3.bucket_id
  key          = "${local.marketing_microsites_static_assets_s3_folder_path}/${each.value}/"
  acl          = "private"
  content_type = "application/x-directory"
}

resource "aws_s3_object" "wheelock_static_assets_folder" {
  bucket       = module.digital_marketing_static_assets_s3.bucket_id
  acl          = "private"
  key          = "${local.Wheelock_static_assets_s3_folder_path }/"
  content_type = "application/x-directory"
}

resource "aws_s3_bucket_policy" "digital_marketing_static_assets_bucket_policy" {
  bucket = module.digital_marketing_static_assets_s3.bucket_id
  policy = data.aws_iam_policy_document.s3_digital_marketing_static_assets_policy_doc.json
  depends_on = [
    module.digital_marketing_static_assets_s3
  ]
}

