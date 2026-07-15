####################
# Get handle do account canonical user id
####################
data "aws_canonical_user_id" "current" {}

####################
# Get Terraform State from infrastructure-nrg-dev Workspace
####################
data "terraform_remote_state" "nrg_infrastructure_workspace" {
  backend = "remote"
  config = {
    organization = "nrg-digital"
    workspaces = {
      name = "infrastructure-nrg-dev"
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
# Get Terraform State from infrastructure-nrg-dev Workspace
####################
data "terraform_remote_state" "nrg_weekly_summary_email" {
  backend = "remote"
  config = {
    organization = "nrg-digital"
    workspaces = {
      name = "nrg-weekly-summary-email-dev"
    }
  }
}

####################
# Get reference to VPC from Terraform Cloud state
#
# Note: vpc_id is used throughout project
####################
data "aws_vpc" "nrg_vpc" {
  id = data.terraform_remote_state.nrg_infrastructure_workspace.outputs.vpc_id
}

####################
# Invoke Module to create WAF for API Gateways
####################
module "api_gw_waf" {
  count = length(local.public_api_gateways) > 0 ? 1 : 0
  source = "../../modules/waf"

  common_name_prefix = "${local.common_name_prefix}-apigw"
  common_tags        = local.common_tags
  description        = "API Gateway WAF ACL for ${local.app_display_name} APIs"
  scope              = "REGIONAL"
  ip_address_version = "IPV4"
  ip_addresses = concat(
    data.terraform_remote_state.nrg_shared_network_infrastructure_core_workspace.outputs.waf_nrg_ip_list, ["10.0.0.0/8"]
  )
}

module "digital_public_api_gateways" {
    source = "app.terraform.io/nrg-digital/digital-rest-api-gateway-regional/aws"

    for_each = local.public_api_gateways
    api_gw_name = "${local.common_name_prefix}-${each.value}-apigw"
    api_gw_tags = merge(local.common_tags,{
        Name           = "${local.common_name_prefix}-${each.value}-apigw"
        OWResourceName = "${local.ccoe_naming_standards.cloud_provider}-${local.common_name_prefix}-${each.value}-apigw"
    })
    api_gw_domain_name = "${each.value}.${local.zone_prefix}.${local.root_domain}"
    api_gw_domain_tags = merge(local.common_tags, {
        Name           = "${local.common_name_prefix}-${each.value}-apigw-custom-domain"
        OWResourceName = "${local.ccoe_naming_standards.cloud_provider}-${local.common_name_prefix}-${each.value}-apigw-custom-domain"
    })
    zone_id = "${local.private_zone_id}"
    cert_domain_name = "${each.value}.${local.zone_prefix}.${local.root_domain}"
    api_gw_cert_tags = merge(local.common_tags,{
        Name           = "${local.common_name_prefix}-${each.value}-apigw-cert"
        OWResourceName = "${local.ccoe_naming_standards.cloud_provider}-${local.common_name_prefix}-${each.value}-apigw-cert"
    })
}

####################
# Set Resource Policy on AWS Private API Gateway
####################
resource "aws_api_gateway_rest_api_policy" "digital_private_api_gateways" {
  for_each = local.private_api_gateways
  rest_api_id = aws_api_gateway_rest_api.digital_private_api_gateways[each.value].id
  policy      = data.aws_iam_policy_document.digital_private_api_gw_policy_doc.json
}
resource "aws_api_gateway_rest_api" "digital_private_api_gateways" {
    for_each = local.private_api_gateways
    name = "${local.common_name_prefix}-${replace(each.value, "-api","-private-api")}-apigw"

    endpoint_configuration {
      types            = ["PRIVATE"]
      vpc_endpoint_ids = [local.api_gw_vpc_endpoint_id]
    }

    tags =  merge(local.common_tags,{
      Name           = "${local.common_name_prefix}-${each.value}-apigw"
      OWResourceName = "${local.ccoe_naming_standards.cloud_provider}-${local.common_name_prefix}-${each.value}-apigw"
  })
}

####################
# Create AWS Private API Gateway
####################
/*resource "aws_api_gateway_rest_api" "oe_private_api_gw" {
  name = "${local.common_name_prefix}-${local.oe_private_api_gateway_name}-apigw"
  description = "Private API Gateway for ${title(local.oe_private_api_gateway_name)}"

  endpoint_configuration {
    types            = ["PRIVATE"]
    vpc_endpoint_ids = [local.api_gw_vpc_endpoint_id]
  }

  tags = merge(
    local.common_tags,
    {
      Name           = "${local.common_name_prefix}-private-api-gw"
      OWResourceName = "${local.ccoe_naming_standards.cloud_provider}-${local.common_name_prefix}-private-api-gw"
    }
  )
}*/

####################
# Create SES sender email identity
####################
resource "aws_ses_email_identity" "letter_of_authorization_from_email" {
  email = local.letter_of_authorization_from_email
}

resource "aws_ses_email_identity" "offer_qc_from_email" {
  email = local.offer_qc_from_email
}

/*
This is already defined for this account in weekly summary project

resource "aws_api_gateway_account" "cloudwatch_logs" {
  cloudwatch_role_arn = module.digital_api_oe_cloudwatch_role_dev.role_arn
}

####################
# Invoke Module to create CloudWatch log role for API Gateway
####################
module "digital_api_oe_cloudwatch_role_dev" {
  source           = "app.terraform.io/nrg-digital/digital-cross-account-role/aws"
  role_name        = "${local.company}-${local.brand}-${local.project}-cloudwatch-log-role-${local.environment}"
  role_description = "NRG DEV Account CloudWatch Log Role"

  trusted_arns = [
    "apigateway.amazonaws.com"
  ]
  policy_type          = local.policy_type
  managed_policy_names = ["service-role/AmazonAPIGatewayPushToCloudWatchLogs"]
  inline_policies      = {}
}*/

####################
# Create CloudWatch log group for de canada apps
####################
resource "aws_cloudwatch_log_group" "nrg_spec_svc_cloudwatch_log_group" {
  name              = "${local.brand}-${local.project}-${local.environment}-spec-svc-log-group"
  retention_in_days = 90

  tags = merge(local.common_tags, {
    Name = "${local.common_name_prefix}-spec-svc-log-group"
  })
}

####################
# Create CloudWatch log group for VPP State Machines
####################
resource "aws_cloudwatch_log_group" "nrg_vpp_statemachine_cloudwatch_log_group" {
  name              = "/aws/vendedlogs/states/VPPEnrollementStateMachine-execution-logs"
  retention_in_days = 30

  tags = merge(local.common_tags, {
    Name = "/aws/vendedlogs/states/VPPEnrollementStateMachine-execution-logs"
  })
}

####################
# Create CloudWatch log group for SMS State Machines
####################
resource "aws_cloudwatch_log_group" "nrg_sms_statemachine_cloudwatch_log_group" {
  name              = "/aws/smsalerts/states/RetryProcessingStateMachine-execution-logs"
  retention_in_days = 30

  tags = merge(local.common_tags, {
    Name = "/aws/smsalerts/states/RetryProcessingStateMachine-execution-logs"
  })
}

resource "aws_cloudwatch_log_group" "nrg_sms_statemachine_batch_cloudwatch_log_group" {
  name              = "/aws/smsalerts/states/BatchProcessingStateMachine-execution-logs"
  retention_in_days = 30

  tags = merge(local.common_tags, {
    Name = "/aws/smsalerts/states/BatchProcessingStateMachine-execution-logs"
  })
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

####################
# SNS notifications for the OAM ops team alerts
####################
resource "aws_sns_topic" "oam_ops_team_alerts" {
  name = "${local.common_name_prefix}-oam-ops-team-alerts"
}

resource "aws_sns_topic_policy" "oam_ops_team_alerts" {
  arn = aws_sns_topic.oam_ops_team_alerts.arn
  policy = data.aws_iam_policy_document.oam_ops_team_alerts_sns_policy_doc.json
}

####################
# SNS notifications for the Mobile API alerts
####################
resource "aws_sns_topic" "mobile_api_alerts" {
  name = "${local.common_name_prefix}-mobile-api-alerts"
}

resource "aws_sns_topic_policy" "mobile_api_alerts" {
  arn = aws_sns_topic.mobile_api_alerts.arn
  policy = data.aws_iam_policy_document.mobile_api_alerts_sns_policy_doc.json
}

####################
# SNS notifications for the SMS API alerts
####################
resource "aws_sns_topic" "sms_api_alerts" {
  name = "${local.common_name_prefix}-sms-api-alerts"
}

resource "aws_sns_topic_policy" "sms_api_alerts" {
  arn = aws_sns_topic.sms_api_alerts.arn
  policy = data.aws_iam_policy_document.sms_api_alerts_sns_policy_doc.json
}

####################
# SNS notifications for the Home api alerts
####################
resource "aws_sns_topic" "home_api_alerts" {
  name = "${local.common_name_prefix}-home-api-alerts"
}

resource "aws_sns_topic_policy" "home_api_alerts" {
  arn = aws_sns_topic.home_api_alerts.arn
  policy = data.aws_iam_policy_document.home_api_alerts_sns_policy_doc.json
}

####################
# Invoke Module to create DE Dynamo DB Role
####################
module "nrg_datalakes_rds_role" {
  source = "app.terraform.io/nrg-digital/digital-cross-account-role/aws"
  providers = {
    aws = aws
  }

  role_name        = "svc-${local.company}-datalake-eda-rds-access-${local.environment}"
  role_description = "NRG ${local.environment} Datalake RDS Role"

  trusted_arns = [
    local.datalake_iam_role_arn
  ]
  policy_type          = "AWS"
  inline_policies = {
    NRG_Dev_RDS_Access         = data.aws_iam_policy_document.nrg_rds_read_access.json
  }
}



