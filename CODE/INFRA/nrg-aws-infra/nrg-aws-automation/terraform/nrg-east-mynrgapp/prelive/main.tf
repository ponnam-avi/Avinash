####################
# Get handle do account canonical user id
####################
data "aws_canonical_user_id" "current" {}

####################
# Get Terraform State from infrastructure-nrg-prelive Workspace
####################
data "terraform_remote_state" "nrg_east_infrastructure_workspace" {
  backend = "remote"
  config = {
    organization = "nrg-digital"
    workspaces = {
      name = "infrastructure-nrg-east-prelive"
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
      name = "infrastructure-nrg-shared-network-prelive"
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
# Get reference to VPC from Terraform Cloud state
#
# Note: vpc_id is used throughout project
####################
data "aws_vpc" "nrg_vpc" {
  id = data.terraform_remote_state.nrg_east_infrastructure_workspace.outputs.vpc_id
}

####################
# Invoke Module to create WAF for API Gateways  ####################
module "api_gw_waf" {
  count  = length(local.public_api_gateways) > 0 ? 1 : 0
  source = "../../modules/waf"

  common_name_prefix = "${local.common_name_prefix}-apigw"
  common_tags        = local.common_tags
  description        = "API Gateway WAF ACL for ${local.project} APIs"
  scope              = "REGIONAL"
  ip_address_version = "IPV4"
  ip_addresses       = "${concat(data.terraform_remote_state.nrg_shared_network_infrastructure_core_workspace.outputs.waf_nrg_ip_list, [local.nrg_network_cidr])}"

}

module "digital_public_api_gateways" {
  source = "app.terraform.io/nrg-digital/digital-rest-api-gateway-regional/aws"

  for_each    = local.public_api_gateways
  api_gw_name = "${local.common_name_prefix}-${each.value}-apigw"
  api_gw_tags = merge(local.common_tags, {
    Name           = "${local.common_name_prefix}-${each.value}-apigw"
    OWResourceName = "${local.ccoe_naming_standards.cloud_provider}-${local.common_name_prefix}-${each.value}-apigw"
  })
  api_gw_domain_name = "${each.value}.${local.zone_prefix}.${local.root_domain}"
  api_gw_domain_tags = merge(local.common_tags, {
    Name           = "${local.common_name_prefix}-${each.value}-apigw-custom-domain"
    OWResourceName = "${local.ccoe_naming_standards.cloud_provider}-${local.common_name_prefix}-${each.value}-apigw-custom-domain"
  })
  zone_id          = local.private_zone_id
  cert_domain_name = "${each.value}.${local.zone_prefix}.${local.root_domain}"
  api_gw_cert_tags = merge(local.common_tags, {
    Name           = "${local.common_name_prefix}-${each.value}-apigw-cert"
    OWResourceName = "${local.ccoe_naming_standards.cloud_provider}-${local.common_name_prefix}-${each.value}-apigw-cert"
  })
}


################################## Cognito Pool Resource Definitions ###############################

module "ner_cognito_user_pools" {
  source   = "../../nrg-digital-commons/modules/nrg-digital-ner-cognito-user-pool"
  for_each = local.nrg_east_cognito_messaging_config
  name     = "${local.common_name_prefix}-${each.value.name}-cognito-user-pool"
  account_recovery_mechanisms = each.value.account_recovery_mechanisms
  auto_verified_attributes  = [ "email" ]
  email_source_arn          = each.value.source_arn_name
  email_sending_account     = each.value.email_sending_account
  email_reply_to_address    = each.value.email_reply_to_address
  email_from_address        = each.value.email_from_address

  schema_attributes = [
    {
      name       = "brand_slug"
      type       = "String"
      mutable    = false
      min_length = 0
      max_length = 2048
    },
    {
      name       = "token"
      type       = "String"
      mutable    = false
      min_length = 0
      max_length = 2048
    },
    {
      name       = "email"
      type       = "String"
      mutable    = true
      required   = true
      min_length = 1
      max_length = 2048
    }
  ]

  lambda_config = {
    pre_sign_up    = local.cognito-lambda-trigger-config.is_cognito_trigger_enabled ? local.cognito-lambda-trigger-config.pre_sign_up_function : null
    custom_message = local.cognito-lambda-trigger-config.is_cognito_trigger_enabled ? local.cognito-lambda-trigger-config.custom_message_function : null    
    }
    
  cognito_tags = merge(local.common_tags, {
    Name           = "${local.common_name_prefix}-${each.value.name}-cognito-pool"
    OWResourceName = "${local.ccoe_naming_standards.cloud_provider}-${local.common_name_prefix}-${each.value.name}-cognito-pool"
  })
}


resource "aws_cognito_user_pool_client" "nrg_residential_client" {
  for_each        = local.nrg_east_cognito_messaging_config
  name            = "${local.common_name_prefix}-${each.value.name}-cognito-user-pool-client"
  user_pool_id    = module.ner_cognito_user_pools["${each.value.name}"].id
  generate_secret = false

  explicit_auth_flows = lookup(each.value, "explicit_auth_flows", null) 
  
  access_token_validity  = 60
  id_token_validity      = 60
  refresh_token_validity = 30

  token_validity_units {
    access_token  = "minutes"
    id_token      = "minutes"
    refresh_token = "days"
  }
}



####################
# Create App Security Group 
####################
resource "aws_security_group" "nrg_east_app_sg" {
  name   = "${local.brand}-${local.project}-app-${local.environment}"
  vpc_id = data.terraform_remote_state.nrg_east_infrastructure_workspace.outputs.vpc_id

  ingress {
    from_port = 443
    to_port   = 443
    protocol  = "tcp"

    cidr_blocks = [
      local.nrg_network_cidr
    ]
  }

  egress {
    protocol    = "-1"
    cidr_blocks = ["0.0.0.0/0"]
    from_port   = 0
    to_port     = 0
  }

  tags = merge(local.common_tags, {
    Name = "${local.common_name_prefix}-app-sg"
  })
}

####################
# Create All the s3 buckets needed for the application
####################

####################
# Create s3 for SAM artifacts
####################
module "sam-artifacts-s3" {
  source                                            = "app.terraform.io/nrg-digital/digital-create-private-bucket/aws"
  bucket_id                                         = "${local.ccoe_naming_standards.site}-s3-${local.environment}-${local.brand}-sam-artifacts"
  lifecycle_rule_id                                 = "${local.company}-${local.brand}-sam-artifacts"
  lifecycle_rule_status                             = "Enabled"
  lifecycle_rule_noncurrent_version_expiration_days = 30
  tags = merge(local.common_tags, {
    Name           = "${local.common_name_prefix}-s3-sam-artifacts"
    OWResourceName = "${local.ccoe_naming_standards.cloud_provider}-${local.common_name_prefix}-s3-sam-artifacts"
  })
}

####################
# Create s3 folder for SAM artifacts
####################
resource "aws_s3_object" "nrg_east_mynrg_app_sam_artifacts_folder" {
  bucket       = module.sam-artifacts-s3.bucket_id
  acl          = "private"
  key          = local.sam_bucket_east_mynrgapp_folder_path
  content_type = "application/x-directory"
}

####################
# Creating s3 buckets for logs.
####################
module "logs_s3" {
  source                                            = "app.terraform.io/nrg-digital/digital-create-private-bucket/aws"
  bucket_id                                         = "${local.ccoe_naming_standards.site}-s3-${local.environment}-${local.company}-${local.brand}-logs"
  versioning_configuration_status                   = "Suspended"
  lifecycle_rule_id                                 = "${local.company}-${local.brand}-logs"
  lifecycle_rule_status                             = "Enabled"
  lifecycle_rule_noncurrent_version_expiration_days = 21
  tags = merge(local.common_tags, {
    Name           = "${local.common_name_prefix}-s3-logs"
    OWResourceName = "${local.ccoe_naming_standards.cloud_provider}-${local.common_name_prefix}-s3-logs"
  })
}


module "digital_ops_assets_s3" {
  source    = "app.terraform.io/nrg-digital/digital-create-private-bucket/aws"
  bucket_id = "${local.ccoe_naming_standards.site}-s3-${local.environment}-${local.company}-${local.brand}-digital-ops-assets"

  versioning_configuration_status                   = "Enabled"
  lifecycle_rule_id                                 = "${local.company}-${local.brand}-ops-assets"
  lifecycle_rule_status                             = "Enabled"
  lifecycle_rule_noncurrent_version_expiration_days = 21
  tags = merge(local.common_tags, {
    Name           = "${local.common_name_prefix}-s3-ops-assets"
    OWResourceName = "${local.ccoe_naming_standards.cloud_provider}-${local.common_name_prefix}-s3-ops-assets"
  })
}


####################
# Create ops s3 folder for mynrgapp
####################
resource "aws_s3_object" "nrg_east_mynrgapp_ops_folder" {
  bucket       = module.sam-artifacts-s3.bucket_id
  acl          = "private"
  key          = local.s3_east_mynrgapp_ops_config_folder
  content_type = "application/x-directory"
}

module "app_assets_s3" {
  source    = "app.terraform.io/nrg-digital/digital-create-private-bucket/aws"
  bucket_id = "${local.ccoe_naming_standards.site}-s3-${local.environment}-${local.company}-${local.brand}-app-assets"

  versioning_configuration_status                   = "Enabled"
  lifecycle_rule_id                                 = "${local.company}-${local.brand}-app-assets"
  lifecycle_rule_status                             = "Enabled"
  lifecycle_rule_noncurrent_version_expiration_days = 21
  tags = merge(local.common_tags, {
    Name           = "${local.common_name_prefix}-s3-app-assets"
    OWResourceName = "${local.ccoe_naming_standards.cloud_provider}-${local.common_name_prefix}-s3-app-assets"
  })
}

####################
# Create ops s3 folder for email templates
####################
resource "aws_s3_object" "ses_email_templates_folder" {
  bucket       = module.app_assets_s3.bucket_id
  acl          = "private"
  key          = local.s3_ses_email_templates_folder
  content_type = "application/x-directory"
}

####################
# Create s3 folder for usage data
####################
resource "aws_s3_object" "usage_data_folder" {
  bucket       = module.app_assets_s3.bucket_id
  acl          = "private"
  key          = local.s3_usage_data_folder
  content_type = "application/x-directory"
}

####################
# Create s3 folder for registration requests
####################
resource "aws_s3_object" "registration_requests_folder" {
  bucket       = module.app_assets_s3.bucket_id
  acl          = "private"
  key          = local.s3_registration_requests_folder
  content_type = "application/x-directory"
}

####################
# Create s3 Bucket Policy
####################
resource "aws_s3_bucket_policy" "app_assests_s3" {
  bucket = module.app_assets_s3.bucket_id
  policy = data.aws_iam_policy_document.s3_app_assets_cross_account_access_policy.json
}

####################
# Create ops s3 folder for usage bill cycle
####################
resource "aws_s3_object" "usage_billcycle_folder" {
  bucket       = module.app_assets_s3.bucket_id
  acl          = "private"
  key          = local.s3_usage_billcycle_folder
  content_type = "application/x-directory"
}

####################
# Setup Cloudwatch Logging for API Gateway
#
# Note: This only needs to be done once per AWS account as it is an account level setting. First project that uses API Gateway should setup.
#
####################
resource "aws_api_gateway_account" "cloudwatch_logs" {
  cloudwatch_role_arn = module.nrg_east_mynrgapp_cloudwatch_role_prelive.role_arn
}

####################
# Invoke Module to create CloudWatch log role for API Gateway
####################
module "nrg_east_mynrgapp_cloudwatch_role_prelive" {
  source           = "app.terraform.io/nrg-digital/digital-cross-account-role/aws"
  role_name        = "${local.company}-${local.brand}-${local.project}-cloudwatch-log-role-${local.environment}"
  role_description = "NRG East Account CloudWatch Log Role"

  trusted_arns = [
    "apigateway.amazonaws.com"
  ]
  policy_type          = local.policy_type
  managed_policy_names = ["service-role/AmazonAPIGatewayPushToCloudWatchLogs"]
  inline_policies      = {}
}

####################
# SNS notifications for the ops team alerts
####################
resource "aws_sns_topic" "ops_team_alerts" {
  name = "${local.common_name_prefix}-ops-team-alerts"
}

resource "aws_sns_topic_policy" "ops_team_alerts" {
  arn = aws_sns_topic.ops_team_alerts.arn
  policy = data.aws_iam_policy_document.ops_team_alerts_sns_policy_doc.json
}

data "aws_iam_policy_document" "ops_team_alerts_sns_policy_doc" {
  version = "2012-10-17"
  statement {
    sid    = "SNSAccessToOpsTeamAlerts"
    effect = "Allow"
    actions = [
      "SNS:GetTopicAttributes",
      "SNS:SetTopicAttributes",
      "SNS:AddPermission",
      "SNS:RemovePermission",
      "SNS:DeleteTopic",
      "SNS:Subscribe",
      "SNS:ListSubscriptionsByTopic",
      "SNS:Publish",
      "SNS:Receive"
    ]

    condition {
      test     = "StringEquals"
      variable = "AWS:SourceOwner"

      values = [
        local.aws_account_id.nrg_east
      ]
    }

    resources = ["${aws_sns_topic.ops_team_alerts.arn}"]
    principals {
      type        = "AWS"
      identifiers = ["*"]
    }
  }
}

