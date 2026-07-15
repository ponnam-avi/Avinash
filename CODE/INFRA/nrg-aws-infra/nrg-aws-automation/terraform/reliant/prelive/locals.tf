locals {
  aws_account_id = {
    reliant = "906035210033"
  }

  aws_region = "us-east-1"

  # CCoE Naming Standards
  ccoe_naming_standards = {
    site           = "awu1"
    cloud_provider = "aw"
  }

   # CCoE Mandatory Tags
  ccoe_mandatory_tags = {
    "nrg:BusinessApp"       = "Web-AWS-Reliant"
    "nrg:CostCenter"        = "177501"
    "nrg:CompanyCode"       = "0121"
    "nrg:Region"            = local.aws_region
    "nrg:Environment"       = local.environment
    "nrg:DataPriority"      = "private"
  }
 
  # Insert Terraform metadata tags to better track resources managed by Terraform.
  terraform_tags = {
    "nrg:TerraformWorkspace" = terraform.workspace
  }

  company          = "nrg"
  brand            = "reliant"
  #project          = "oam"
  account          = "reliant_prelive"
  environment      = "prelive"
  app_display_name = "Reliant"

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

  root_domain = "nrgdigitalawscloud.com"
  external_root_domain = "reliant.com"
  zone_prefix = replace(local.account, "_", "-")

  oam_site_domain_name     = "oam.${local.zone_prefix}.${local.root_domain}"

  public_api_gateways = toset(["oam-api"])
  create_sns_topics   = toset(["oam-api-alerts"])

  sam_bucket_folder_paths              = toset(["oam"])
  s3_reliant_oam_ops_config_folder     = "reliant/prelive/oam"
  s3_reliant_shop_ops_config_folder    = "reliant/prelive/shop"
  s3_reliant_signup_ops_config_folder  = "reliant/prelive/signup"

  # reliant_vendor_iplist = ["185.172.54.127/32"]
  
public_api_gateway_external_custom_domains = {
    oam-api = { // The key for each element in this map should match the values from the above set "public_api_gateways"
      api_gw_external_domain_name = local.external_sites.api-oam.domain_name
      api_gw_external_cert_arn    = aws_acm_certificate.prelive_api_oam_reliant_com_cert.arn
    }
  }

  # Map of external SSL certificates used to import into ACM to create certs. These certs are stored in the nrg-shared-network AWS account.
  external_ssl_certs = {
    prelive_api_oam_reliant_com_cert = {
      certificate_body  = nonsensitive(data.aws_secretsmanager_secret_version.nrg_prelive_api_oam_reliant_com_cert_body.secret_string)
      certificate_chain = nonsensitive(data.aws_secretsmanager_secret_version.nrg_prelive_api_oam_reliant_com_cert_chain.secret_string)
      private_key       = nonsensitive(data.aws_secretsmanager_secret_version.nrg_prelive_api_oam_reliant_com_cert_private_key.secret_string)
    },
    prelive_oam_reliant_com_cert = {
      certificate_body  = nonsensitive(data.aws_secretsmanager_secret_version.nrg_prelive_oam_reliant_com_cert_body.secret_string)
      certificate_chain = nonsensitive(data.aws_secretsmanager_secret_version.nrg_prelive_oam_reliant_com_cert_chain.secret_string)
      private_key       = nonsensitive(data.aws_secretsmanager_secret_version.nrg_prelive_oam_reliant_com_cert_private_key.secret_string)
    }
  }

  external_sites = {
    oam = {
      domain_name = "prelive-oam.reliant.com"
    },
    api-oam = {
      domain_name = "prelive-api-oam.reliant.com"
    }
  }

  # Used in Cross-Account-Role module
  policy_type = "Service"
 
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

}
