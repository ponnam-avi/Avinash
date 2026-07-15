locals {
  aws_account_id = {
    dptx = "590183696527"
  }

  aws_region = "us-east-1"

  # CCoE Naming Standards
  ccoe_naming_standards = {
    site           = "awu1"
    cloud_provider = "aw"
  }

  # CCoE Mandatory Tags
  ccoe_mandatory_tags = {
    "nrg:BusinessApp"  = "Web-AWS-DPTX"
    "nrg:CostCenter"   = "177501"
    "nrg:CompanyCode"  = "0391"
    "nrg:Region"       = local.aws_region
    "nrg:Environment"  = local.environment
    "nrg:DataPriority" = "private"
  }

  # Insert Terraform metadata tags to better track resources managed by Terraform.
  terraform_tags = {
    "nrg:TerraformWorkspace" = terraform.workspace
  }

  company          = "nrg"
  brand            = "dptx"
  account          = "dptx_prelive"
  environment      = "prelive"
  app_display_name = "dptx"

  project_tags = {
    Application = "${local.brand}"
    Environment = title(local.environment)
    Account     = replace(local.account, "_", "-")
    ManagedBy   = "Terraform"
    ADOProject  = "Cloud Architecture Platform"
    Repository  = "nrg-aws-infra"
  }

  # Placeholder for future tags
  audit_tags = {
    Compliance = "N/A"
  }

  # Merge tag maps into common_tags used on all resources
  common_tags = merge(local.terraform_tags, local.project_tags, local.audit_tags, local.ccoe_mandatory_tags)

  # Used in tagging resourcse
  common_name_prefix = "${local.company}-${local.brand}-${local.environment}"

  root_domain          = "nrgdigitalawscloud.com"
  external_root_domain = "discountpowertx.com"
  zone_prefix          = replace(local.account, "_", "-")

  oe_api_gw_domain_name   = "oe-api"
  shop_site_domain_name   = "shop.${local.zone_prefix}.${local.root_domain}"
  signup_site_domain_name = "signup.${local.zone_prefix}.${local.root_domain}"

  shop_site_external_domain_name = "prelive-shop.${local.external_root_domain}"

  oam_api_gw_domain_name = "oam-api"
  oam_site_domain_name   = "oam.${local.zone_prefix}.${local.root_domain}"


  s3_dptx_shop_ops_config_folder   = "dptx/prelive/shop"
  s3_dptx_signup_ops_config_folder = "dptx/prelive/signup"
  s3_dptx_oam_ops_config_folder    = "dptx/prelive/oam"

  public_api_gateways = toset(["${local.oe_api_gw_domain_name}", "${local.oam_api_gw_domain_name}"])
  public_api_gateway_external_custom_domains = {
    oe-api = { // The key for each element in this map should match the values from the above set "public_api_gateways"
      api_gw_external_domain_name = local.external_sites.api-oe.domain_name
      api_gw_external_cert_arn    = aws_acm_certificate.prelive_api_oe_discountpowertx_com_cert.arn
    },
    oam-api = { // The key for each element in this map should match the values from the above set "public_api_gateways"
      api_gw_external_domain_name = local.external_sites.api-oam.domain_name
      api_gw_external_cert_arn    = aws_acm_certificate.prelive_api_oam_discountpowertx_com_cert.arn
    }
  }


  ## This map is used to create additional Lambda@Edge functions to be used for cloudfront's Additional Ordered cache behavior which are not handled within the oe-oam common module.
  ## This is not a common scenario. In most cases we do NOT need to create Lambda@Edge functions ooutside of module.
  additional_lae_map = {
    shop_aocb = {
      OpsBucketName = "${local.ccoe_naming_standards.site}-s3-${local.environment}-${local.brand}-digital-ops-assets",
      OpsBucketPath = "${local.s3_dptx_shop_ops_config_folder}"
    }
    signup_aocb = {
      OpsBucketName = "${local.ccoe_naming_standards.site}-s3-${local.environment}-${local.brand}-digital-ops-assets",
      OpsBucketPath = "${local.s3_dptx_signup_ops_config_folder}"
    }
  }

  # Map of external SSL certificates used to import into ACM to create certs. These certs are stored in the nrg-shared-network AWS account.
  external_ssl_certs = {
    prelive_api_oe_discountpowertx_com_cert= {
      certificate_body  = nonsensitive(data.aws_secretsmanager_secret_version.nrg_prelive_api_oe_discountpowertx_com_cert_body.secret_string)
      certificate_chain = nonsensitive(data.aws_secretsmanager_secret_version.nrg_prelive_api_oe_discountpowertx_com_cert_chain.secret_string)
      private_key       = nonsensitive(data.aws_secretsmanager_secret_version.nrg_prelive_api_oe_discountpowertx_com_cert_private_key.secret_string)
    },
    prelive_api_oam_discountpowertx_com_cert = {
      certificate_body  = nonsensitive(data.aws_secretsmanager_secret_version.nrg_prelive_api_oam_discountpowertx_com_cert_body.secret_string)
      certificate_chain = nonsensitive(data.aws_secretsmanager_secret_version.nrg_prelive_api_oam_discountpowertx_com_cert_chain.secret_string)
      private_key       = nonsensitive(data.aws_secretsmanager_secret_version.nrg_prelive_api_oam_discountpowertx_com_cert_private_key.secret_string)
    },
    prelive_oam_discountpowertx_com_cert = {
      certificate_body  = nonsensitive(data.aws_secretsmanager_secret_version.nrg_prelive_oam_discountpowertx_com_cert_body.secret_string)
      certificate_chain = nonsensitive(data.aws_secretsmanager_secret_version.nrg_prelive_oam_discountpowertx_com_cert_chain.secret_string)
      private_key       = nonsensitive(data.aws_secretsmanager_secret_version.nrg_prelive_oam_discountpowertx_com_cert_private_key.secret_string)
    },
    prelive_signup_discountpowertx_com_cert = {
      certificate_body  = nonsensitive(data.aws_secretsmanager_secret_version.nrg_prelive_signup_discountpowertx_com_cert_body.secret_string)
      certificate_chain = nonsensitive(data.aws_secretsmanager_secret_version.nrg_prelive_signup_discountpowertx_com_cert_chain.secret_string)
      private_key       = nonsensitive(data.aws_secretsmanager_secret_version.nrg_prelive_signup_discountpowertx_com_cert_private_key.secret_string)
    },
    prelive_shop_discountpowertx_com_cert = {
      certificate_body  = nonsensitive(data.aws_secretsmanager_secret_version.nrg_prelive_shop_discountpowertx_com_cert_body.secret_string)
      certificate_chain = nonsensitive(data.aws_secretsmanager_secret_version.nrg_prelive_shop_discountpowertx_com_cert_chain.secret_string)
      private_key       = nonsensitive(data.aws_secretsmanager_secret_version.nrg_prelive_shop_discountpowertx_com_cert_private_key.secret_string)
    }
  }

  external_sites = {
    oam = {
      domain_name = "prelive-oam.discountpowertx.com"
    },
    api-oam = {
      domain_name = "prelive-api-oam.discountpowertx.com"
    },
    signup = {
      domain_name = "prelive-signup.discountpowertx.com"
    },
    shop = {
      domain_name = "prelive-shop.discountpowertx.com"
    },
    api-oe = {
      domain_name = "prelive-api-oe.discountpowertx.com"
    }
  }

  # Used in Cross-Account-Role module
  policy_type = "Service"

  # Cognito messaging configurations
  dptx_oam_cognito_messaging_config = {
    cognito_from_email     = "smalvi1@nrg.com" 
    reply_to_email_address = "smalvi1@nrg.com" 
    #cognito_email_verification_subject = "Direct Energy - Online Account - Verification Code"
    #cognito_email_verification_message = file("${path.module}/templates/email/de_tx_oam_email_verification_message.html.tpl")
    #cognito_email_invitation_subject   = "Direct Energy - Online Account Update"
    #cognito_email_invitation_message   = file("${path.module}/templates/email/de_tx_oam_email_invitation_message.html.tpl")
    #cognito_sms_invitation_message     = "Your username is {username} and temporary password is {####}"
    # Set this to false the very first time you run TF when the lambda does not exist
    is_cognito_trigger_enabled   = false
    pre_authentication_function  = "arn:aws:lambda:${local.aws_region}:${local.aws_account_id.dptx}:function:CognitoTriggerRouter"
    post_authentication_function = "arn:aws:lambda:${local.aws_region}:${local.aws_account_id.dptx}:function:CognitoTriggerRouter"
    custom_message_function      = "arn:aws:lambda:${local.aws_region}:${local.aws_account_id.dptx}:function:CognitoTriggerRouter"
    post_confirmation_function   = "arn:aws:lambda:${local.aws_region}:${local.aws_account_id.dptx}:function:CognitoTriggerRouter"
  }


  s3_read_actions       = ["s3:Get*"]
  s3_getobject_actions  = ["s3:GetObject"]
  s3_listbucket_actions = ["s3:ListBucket"]
  s3_write_actions = [
    "s3:DeleteObject*",
    "s3:PutObject*"
  ]

  dynamodb_read_actions = [
    "dynamodb:BatchGetItem",
    "dynamodb:Describe*",
    "dynamodb:List*",
    "dynamodb:GetItem",
    "dynamodb:Query",
    "dynamodb:Scan"
  ]

  dynamodb_write_actions = [
    "dynamodb:BatchWriteItem",
    "dynamodb:CreateGlobalTable",
    "dynamodb:CreateTable",
    "dynamodb:DeleteTable",
    "dynamodb:DeleteItem",
    "dynamodb:PutItem"
  ]

  dynamodb_manage_actions = [
    "dynamodb:TagResource",
    "dynamodb:UntagResource",
    "dynamodb:UpdateItem",
    "dynamodb:UpdateTable"
  ]

  ssm_read_actions = [
    "ssm:GetParameters",
    "ssm:GetParameter",
    "ssm:GetParametersByPath",
    "ssm:DescribeParameters"
  ]

  cognito_read_actions = [
    "cognito-idp:ListUserPools",
    "cognito-idp:ListUserPoolClients",
    "cognito-idp:ListUsers",
    "cognito-idp:AdminGetUser",
    "cognito-idp:Describe*"

  ]

  cognito_write_actions = [
    "cognito-idp:AdminDeleteUserAttributes",
    "cognito-idp:AdminCreateUser",
    "cognito-idp:AdminDeleteUser",
    "cognito-idp:AdminSetUserPassword",
    "cognito-idp:AdminUpdateUserAttributes"
  ]

  ses_actions = [
    "SES:SendTemplatedEmail",
    "SES:GetTemplate"
  ]

  ses_mail_actions = [
    "SES:SendEmail",
    "SES:SendRawEmail"
  ]

  cloudwatch_log_write_actions = [
    "logs:CreateLogGroup",
    "logs:CreateLogStream",
    "logs:PutLogEvents",
    "logs:DescribeLogStreams"
  ]

  sqs_manage_actions = [
    "sqs:ReceiveMessage",
    "sqs:SendMessage",
    "sqs:DeleteMessage",
    "sqs:DeleteMessageBatch",
    "sqs:ChangeMessageVisibility",
    "sqs:ChangeMessageVisibilityBatch",
    "sqs:GetQueueUrl",
    "sqs:GetQueueAttributes"
  ]

  sns_topic_actions = [
    "sns:Subscribe",
    "sns:Publish", 
    "sns:ListSubscriptionsByTopic",
    "sns:GetTopicAttributes"
  ]
    # Define SQS queue properties here
sqs_queues = {
  //common properties
  default_max_message_size = 262144

  queue_delay_seconds              = 0
  queue_message_retention_seconds  = 604800 // 7 days
  queue_visibility_timeout_seconds = 300    // 5 minutes
  dlq_delay_seconds                = 0
  dlq_message_retention_seconds    = 604800 // 7 days
  dlq_visibility_timeout_seconds   = 30     // 30 seconds

  //queue specific properties
  forgot_username_queue_name = "forgot-username-queue"
  forgot_username_dlq_name   = "forgot-username-dlq"
  }
  # SNS Topics to create
  create_sns_topics = toset(["oam-ops-alerts"])
}
