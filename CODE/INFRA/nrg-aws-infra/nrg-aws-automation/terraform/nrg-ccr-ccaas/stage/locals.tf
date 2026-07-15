locals {
  aws_account_id = {
    nrg_ccr_stage   = "013386291780"
  }

  aws_region = "us-east-1"

  # CCoE Naming Standards
  ccoe_naming_standards = {
    site           = "awu1"
    cloud_provider = "aw"
  }

  company = "nrg"
  brand   = "nrg"
  project = "ccaas"
  environment = "stage"
  account = "nrg_ccr_stage"

  ############################# Tagging Variables : Start ##########################################

  # CCoE Mandatory Tags
  ccoe_mandatory_tags = {
    OWBusinessApplication = "Web-AWS-CCR-CCAAS"
    OWCostCenter          = "177501"
    OWCompanyCode         = "7003"
    OWRegion              = local.aws_region
    OWEnvironment         = local.environment
  }

  # Insert Terraform metadata tags to better track resources managed by Terraform.
  terraform_tags = {
    TerraformWorkspace = terraform.workspace
  }

  project_tags = {
    Application = "${local.brand}-${local.project}"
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
  common_name_prefix = "${local.company}-${local.brand}-${local.project}-${local.environment}"

  ############################# Tagging Variables : End ##########################################

  root_domain        = "nrgdigitalawscloud.com"
  zone_prefix        = replace(local.account, "_", "-")
  api_gw_domain_name = "${local.project}-api"
  
  nrg_network_cidr = "10.0.0.0/8"

  s3_remittance_ops_config_folder_stage   = "pci/remittance/stage"
  s3_remittance_bank_ops_config_folder_stage   = "pci/remittance/bank/stage"
  s3_remittance_card_ops_config_folder_stage   = "pci/remittance/card/stage"
  pci_remittance_sam_artifacts_folder_stage        = "remittance/remittance"
  pci_remittance_bank_sam_artifacts_folder_stage   = "remittance/bank"
  pci_remittance_card_sam_artifacts_folder_stage   = "remittance/card"
  remittance_domain_name                = "remittance.${local.zone_prefix}.${local.root_domain}"
  remittance_bank_domain_name           = "remittance-bank.${local.zone_prefix}.${local.root_domain}"
  remittance_card_domain_name           = "remittance-card.${local.zone_prefix}.${local.root_domain}"
  website_config_index_suffix           = "index.html"

  # Settings used to define custom IAM policies for application specific service accounts
  environment_account_managed_policies = [
    "service-role/AWSLambdaBasicExecutionRole",
    "service-role/AWSLambdaVPCAccessExecutionRole",
    "AWSXRayDaemonWriteAccess"
  ]

  # Used in Cross-Account-Role module
  policy_type = "Service"

  api_gateway_actions = [
    "apigateway:*"
  ]

  iam_pass_role_actions = [
    "iam:PassRole"
  ]

  lambda_actions = [
    "lambda:DeleteFunction",
    "lambda:InvokeFunction",
    "lambda:ListVersionsByFunction"
  ]

  ssm_read_actions = [
    "ssm:GetParameters",
    "ssm:GetParameter",
    "ssm:GetParametersByPath",
    "ssm:DescribeParameters"
  ]

  secrets_manager_read_actions = [
    "secretsmanager:DescribeSecret",
    "secretsmanager:GetRandomPassword",
    "secretsmanager:GetSecretValue",
    "secretsmanager:ListSecrets"
  ]

  cloudwatch_log_write_actions = [
    "logs:CreateLogGroup",
    "logs:CreateLogStream",
    "logs:PutLogEvents",
    "logs:DescribeLogStreams"
  ]

  secrets_manager_retrieve_project_secret_actions = [
    "secretsmanager:DescribeSecret",
    "secretsmanager:GetRandomPassword",
    "secretsmanager:GetSecretValue"
  ]
  secrets_manager_list_all_actions = [
    "secretsmanager:ListSecrets"
  ]

  s3_read_actions = [
    "s3:Get*"
  ]

  s3_list_bucket = [
    "s3:ListBucket"
  ]
  
  s3_write_actions = [
    "s3:DeleteObject*",
    "s3:PutObject*"
  ]

   ecs_cluster_capacity_providers = {
    available_providers = ["FARGATE", "FARGATE_SPOT"]
    default_provider    = "FARGATE_SPOT"
    default_base        = 1
    default_weight      = 4
  }

  # Spec Services security group ingress map used to dynamically build security group rules
  nrg_pci_ecs_security_group_map = {
    proxy-service = {
      port     = 3778
      protocol = "tcp"
    }
  }

  nrg_pci = {
    autoscale_config = {
      availability_zone_count = 4
      min_capacity            = 1
      max_capacity            = 2
      web_port_http           = 80
      web_port_https          = 443
      target_type             = "ip"
      health_check_interval   = "30"
      health_check_path       = "/"
      healthy_threshold       = "3"
      unhealthy_threshold     = "2"
    }
  }

  target_group_config = {
    cybersource-proxy-service-tg = {
      port        = local.nrg_pci_ecs_security_group_map.proxy-service.port
      protocol    = "HTTP"
      target_type = "ip"
      health_check = {
        healthy_threshold   = 2
        unhealthy_threshold = 2
        interval            = 60
        timeout             = 29
        port                = local.nrg_pci_ecs_security_group_map.proxy-service.port
        path                = "/health"
        protocol            = "HTTP"
        matcher             = "200"
      }
      listener_rules = {
        priority     = 6
        path_pattern = "/proxy-service*"
      }
    }
  }

}
