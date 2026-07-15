####################
# Get Terraform State from infrastructure-nrg-ccr-dev Workspace
####################
data "terraform_remote_state" "nrg_ccr_dev_infrastructure_workspace" {
  backend = "remote"
  config = {
    organization = "nrg-digital"
    workspaces = {
      name = "infrastructure-nrg-ccr-dev"
    }
  }
}

#####################
# Get Terraform State from infrastructure-nrg-shared-network core Workspace
#####################
data "terraform_remote_state" "nrg_shared_network_infrastructure_workspace" {
  backend = "remote"
  config = {
    organization = "nrg-digital"
    workspaces = {
      name = "infrastructure-nrg-shared-network-core"
    }
  }
}

#####################
# Get Terraform State from infrastructure-nrg-shared-network Workspace
#####################
data "terraform_remote_state" "nrg_shared_network_infrastructure_workspace_dev" {
  backend = "remote"
  config = {
    organization = "nrg-digital"
    workspaces = {
      name = "infrastructure-nrg-shared-network-dev"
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
data "aws_vpc" "nrg_ccr_dev_vpc" {
  id = data.terraform_remote_state.nrg_ccr_dev_infrastructure_workspace.outputs.vpc_id
}

####################
# CCAAS Project (Call Center As A Service)
# Create s3 Bucket folder for CCAAS used to store Lambda's and CloudFormation Templates .
####################
resource "aws_s3_object" "ccaas_folder" {
  bucket       = data.terraform_remote_state.nrg_ccr_dev_infrastructure_workspace.outputs.s3_sam_bucket_id
  acl          = "private"
  key          = "${local.project}/"
  content_type = "application/x-directory"
}

resource "aws_s3_object" "remittance_sam_artifacts_folder" {
  bucket       = data.terraform_remote_state.nrg_ccr_dev_infrastructure_workspace.outputs.s3_sam_bucket_id
  acl          = "private"
  key          = "${local.pci_remittance_sam_artifacts_folder_dev}/"
  content_type = "application/x-directory"
}

resource "aws_s3_object" "remittance_bank_sam_artifacts_folder" {
  bucket       = data.terraform_remote_state.nrg_ccr_dev_infrastructure_workspace.outputs.s3_sam_bucket_id
  acl          = "private"
  key          = "${local.pci_remittance_bank_sam_artifacts_folder_dev}/"
  content_type = "application/x-directory"
}

resource "aws_s3_object" "remittance_card_sam_artifacts_folder" {
  bucket       = data.terraform_remote_state.nrg_ccr_dev_infrastructure_workspace.outputs.s3_sam_bucket_id
  acl          = "private"
  key          = "${local.pci_remittance_card_sam_artifacts_folder_dev}/"
  content_type = "application/x-directory"
}

####################
# Create AWS Public API Gateway
####################
resource "aws_api_gateway_rest_api" "ccr_ccaas_api_gw" {
  name        = "${local.common_name_prefix}-public-api-gw"
  description = "Public API Gateway for CCAAS APIs"

  endpoint_configuration {
    types = ["REGIONAL"]
  }

  tags = merge(local.common_tags, {
    Name = "${local.common_name_prefix}-public-api-gw"
    OWResourceName = "${local.ccoe_naming_standards.cloud_provider}-${local.common_name_prefix}-public-api-gw"
  })
}

####################
# Create AWS Public API Gateway Custom Domain for NRG CCR CCAAS APIs
####################
resource "aws_api_gateway_domain_name" "ccr_ccaas_api_gw_domain" {
  regional_certificate_arn = aws_acm_certificate_validation.ccr_ccaas_dev_api_cert_arn.certificate_arn
  domain_name              = "${local.api_gw_domain_name}.${local.zone_prefix}.${local.root_domain}"
  security_policy          = "TLS_1_2"

  endpoint_configuration {
    types = ["REGIONAL"]
  }

  tags = merge(local.common_tags, {
    Name = "${local.common_name_prefix}-public-api-gw-custom-domain"
    OWResourceName = "${local.ccoe_naming_standards.cloud_provider}-${local.common_name_prefix}-public-api-gw-custom-domain"
  })
}

####################
# Create AWS Route 53 Zone Record for NRG CCR CCAAS API Gateway Custom Domain Name
####################
resource "aws_route53_record" "ccr_ccaas_api_gw_domain" {
  zone_id = data.terraform_remote_state.nrg_shared_network_infrastructure_workspace_dev.outputs.nrg_ccr_dev_private_zone_id
  name    = aws_api_gateway_domain_name.ccr_ccaas_api_gw_domain.domain_name
  type    = "A"

  alias {
    name                   = aws_api_gateway_domain_name.ccr_ccaas_api_gw_domain.regional_domain_name
    zone_id                = aws_api_gateway_domain_name.ccr_ccaas_api_gw_domain.regional_zone_id
    evaluate_target_health = true
  }
}

####################
# Create AWS Certificate Manager for NRG CCR CCAAS API
####################
resource "aws_acm_certificate" "ccr_ccaas_dev_api_cert" {
  domain_name       = "${local.api_gw_domain_name}.${local.zone_prefix}.${local.root_domain}"
  validation_method = "DNS"

  tags = merge(
    local.common_tags,
    {
      Name           = "${local.common_name_prefix}-ccr-ccaas-api-cert"
      OWResourceName = "${local.ccoe_naming_standards.cloud_provider}-${local.common_name_prefix}-ccr-ccaas-api-cert"
    }
  )

  lifecycle {
    create_before_destroy = true
  }
}

####################
# Create AWS Certificate Validation for Reliant OE API Gateway Custom Domain
####################
resource "aws_acm_certificate_validation" "ccr_ccaas_dev_api_cert_arn" {
  certificate_arn = aws_acm_certificate.ccr_ccaas_dev_api_cert.arn

    timeouts {
    create = "5m"
  }
}

####################
# Invoke Module to create Lambda execution role
####################
module "ccaas_lambda_execution_role_dev" {
  source = "./modules/cross-account-role"

  role_name        = "svc-nrg-ccr-ccaas-lambda-execution-role-${local.environment}"
  role_description = "CCAAS APIs Lambda Execution Role"

  trusted_arns = [
    "lambda.amazonaws.com",
    "apigateway.amazonaws.com"
  ]
  policy_type          = local.policy_type
  managed_policy_names = local.environment_account_managed_policies
  inline_policies = {
    NRG_CCR_CCAAS_Dev_APIGateway_Access     = data.aws_iam_policy_document.nrg_ccr_ccaas_api_gateway_access.json
    NRG_CCR_CCAAS_Dev_Lambda_Access         = data.aws_iam_policy_document.nrg_ccr_ccaas_lambda_execution_access.json
    NRG_CCR_CCAAS_Dev_ParameterStore_Access     = data.aws_iam_policy_document.nrg_ccr_ccaas_parameter_store_access.json
    NRG_CCR_CCAAS_Dev_SecretsManager_Access     = data.aws_iam_policy_document.nrg_ccr_dev_ccaas_api_secrets_manager_access.json
    NRG_CCR_CCAAS_Dev_CloudWatch_Logs_Access    = data.aws_iam_policy_document.nrg_ccr_ccaas_cloudwatch_logs_access.json
  }
}


####################
# Create CloudWatch log group for CCAAS app
####################
resource "aws_cloudwatch_log_group" "nrg_ccr_ccaas_cloudwatch_log_group" {
  name              = "${local.brand}-${local.project}-${local.environment}-log-group"
  retention_in_days = 0

  tags = merge(local.common_tags, {
    Name = "${local.common_name_prefix}-log-group"
  })
}


####################
# Setup Cloudwatch Logging for API Gateway
#
# Note: This only needs to be done once per AWS account as it is an account level setting. First project that uses API Gateway should setup.
#
####################
resource "aws_api_gateway_account" "cloudwatch_logs" {
  cloudwatch_role_arn = module.ccaas_cloudwatch_role_dev.role_arn
}

####################
# Invoke Module to create CloudWatch log role for API Gateway
####################
module "ccaas_cloudwatch_role_dev" {
  source           = "./modules/cross-account-role"
  role_name        = "${local.company}-${local.brand}-${local.project}-cloudwatch-log-role-${local.environment}"
  role_description = "CCAAS API DEV Account CloudWatch Log Role"

  trusted_arns = [
    "apigateway.amazonaws.com"
  ]
  policy_type          = local.policy_type
  managed_policy_names = ["service-role/AmazonAPIGatewayPushToCloudWatchLogs"]
  inline_policies      = {}
}


####################
# Invoke Module to create WAF for NRG CCR DEV account
####################
module "nrg_ccr_dev_ccaas_api_gw_waf" {
  source = "../../modules/waf"

  common_name_prefix = "${local.common_name_prefix}-account-api-gw"
  common_tags        = local.common_tags
  description        = "API Gateway WAF ACL for NRG CCR DEV CCAAS API"
  scope              = "REGIONAL"
  ip_address_version = "IPV4"
  ip_addresses = concat(
    data.terraform_remote_state.nrg_shared_network_infrastructure_workspace.outputs.waf_nrg_ip_list
  )
}


####################
# SNS notifications for the ccaas ops team alerts
####################
resource "aws_sns_topic" "ccaas_ops_team_alerts" {
  name = "${local.common_name_prefix}-ccass-ops-team-alerts"
}

resource "aws_sns_topic_policy" "ccaas_ops_team_alerts" {
  arn = aws_sns_topic.ccaas_ops_team_alerts.arn
  policy = data.aws_iam_policy_document.ccaas_ops_team_alerts_sns_policy_doc.json
}

data "aws_iam_policy_document" "ccaas_ops_team_alerts_sns_policy_doc" {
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
        local.aws_account_id.nrg_ccr_dev,
      ]
    }

    resources = ["${aws_sns_topic.ccaas_ops_team_alerts.arn}"]
    principals {
      type        = "AWS"
      identifiers = ["*"]
    }
  }
}

####################
# Invoke Module to create WAF for CloudFront Distribution
####################
module "remittance_cloudfront_waf" {
  source = "../../modules/waf"

  common_name_prefix = "${local.common_name_prefix}-remittance-cloudfront"
  common_tags        = local.common_tags
  scope              = "CLOUDFRONT"
  ip_address_version = "IPV4"
  ip_addresses = concat(
    data.terraform_remote_state.nrg_shared_network_infrastructure_core_workspace.outputs.waf_nrg_ip_list
  )
}

####################
# Create s3 Bucket for Remittance Ops Config Folder
####################
module "digital_ops_assets_s3" {
  source                                            = "app.terraform.io/nrg-digital/digital-create-private-bucket/aws"
  bucket_id                                         = "${local.ccoe_naming_standards.site}-s3-${local.environment}-${local.brand}-digital-ops-remittance-assets"
  versioning_configuration_status                   = "Enabled"
  tags = merge(local.common_tags, {
    Name           = "${local.common_name_prefix}-ops-assets"
    OWResourceName = "${local.ccoe_naming_standards.cloud_provider}-${local.common_name_prefix}-ops-assets"
  })
}

resource "aws_s3_object" "pci_ops_config_folder" {
  bucket       = module.digital_ops_assets_s3.bucket_id
  acl          = "private"
  key          = "${local.s3_remittance_ops_config_folder_dev}/"
  content_type = "application/x-directory"
}

resource "aws_s3_object" "pci_ops_config_folder_bank" {
  bucket       = module.digital_ops_assets_s3.bucket_id
  acl          = "private"
  key          = "${local.s3_remittance_bank_ops_config_folder_dev}/"
  content_type = "application/x-directory"
}

resource "aws_s3_object" "pci_ops_config_folder_card" {
  bucket       = module.digital_ops_assets_s3.bucket_id
  acl          = "private"
  key          = "${local.s3_remittance_card_ops_config_folder_dev}/"
  content_type = "application/x-directory"
}


module "digital_logs_s3" {
  source                                            = "app.terraform.io/nrg-digital/digital-create-private-bucket/aws"
  bucket_id                                         = "${local.ccoe_naming_standards.site}-s3-${local.environment}-${local.brand}-digital-remittance-logs"
  versioning_configuration_status                   = "Suspended"
  lifecycle_rule_id                                 = "${local.company}-${local.brand}-logs"
  lifecycle_rule_status                             = "Enabled"
  lifecycle_rule_noncurrent_version_expiration_days = 21
  tags = merge(local.common_tags, {
    Name           = "${local.common_name_prefix}-logs"
    OWResourceName = "${local.ccoe_naming_standards.cloud_provider}-${local.common_name_prefix}-logs"
  })
}

module "remittance_static_assets_s3" {
  source                                            = "app.terraform.io/nrg-digital/digital-create-private-bucket/aws"
  bucket_id                                         = "${local.ccoe_naming_standards.site}-s3-${local.environment}-${local.brand}-remittance-static-assets"
  versioning_configuration_status                   = "Enabled"
  tags = merge(local.common_tags, {
    Name           = "${local.common_name_prefix}-static-assets"
    OWResourceName = "${local.ccoe_naming_standards.cloud_provider}-${local.common_name_prefix}-static-assets"
  })
}

resource "aws_s3_bucket_policy" "s3_remittance_app_bucket_policy" {
  bucket = module.pci_cloudfront_remittance.s3_bucket_ids["app_bucket"]
  policy = data.aws_iam_policy_document.nrg_remittance_app_bucket_policy_doc.json
}

resource "aws_s3_bucket_policy" "s3_remittance_bank_app_bucket_policy" {
  bucket = module.pci_cloudfront_remittance_bank.s3_bucket_ids["app_bucket"]
  policy = data.aws_iam_policy_document.nrg_remittance_bank_app_bucket_policy_doc.json
}

resource "aws_s3_bucket_policy" "s3_remittance_card_app_bucket_policy" {
  bucket = module.pci_cloudfront_remittance_card.s3_bucket_ids["app_bucket"]
  policy = data.aws_iam_policy_document.nrg_remittance_card_app_bucket_policy_doc.json
}

####################
# Create s3 Bucket Policy for pci remittance bucket
####################
resource "aws_s3_bucket_policy" "s3_ops_assets_policy" {
  bucket = module.digital_ops_assets_s3.bucket_id
  policy = data.aws_iam_policy_document.s3_ops_assets_policy_doc.json
}