locals {
  aws_account_id = {
    pci                     = "132995725112"
    nrg_shared_tooling_prod = "093085101558"
  }

  aws_region = "us-east-1"

  nrg_network_cidr = "10.0.0.0/8"

  # CCoE Naming Standards
  ccoe_naming_standards = {
    site           = "awu1"
    cloud_provider = "aw"
  }

  # CCoE Mandatory Tags
  ccoe_mandatory_tags = {
    "nrg:BusinessApp"  = "Web-AWS-PCI"
    "nrg:CostCenter"   = "177501"
    "nrg:CompanyCode"  = "0121"
    "nrg:Region"       = local.aws_region
    "nrg:Environment"  = local.environment
    "nrg:DataPriority" = "private"
  }

  # Insert Terraform metadata tags to better track resources managed by Terraform.
  terraform_tags = {
    "nrg:TerraformWorkspace" = terraform.workspace
  }

  company          = "nrg"
  brand            = "pci"
  project          = "paycc"
  account          = "nrg_pci_dev"
  environment      = "dev"
  app_display_name = "PCI"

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

  ## Dynatrace Specific Variables : Start

  resolved_app_tier_ami_owners = compact(concat(tolist(["self", "amazon", "aws-marketplace", "microsoft"]), tolist([local.aws_account_id.pci]), tolist([local.aws_account_id.nrg_shared_tooling_prod])))

  # Get references to Dynatrace ActiveGate Api Token to set in cloud-init
  dynatrace_activegate_digital_api_token = nonsensitive(data.aws_secretsmanager_secret_version.dynatrace_ag_digital_api_token_secret_version.secret_string)

  nrg_pci_dyntrace_tenant = "ttb15047.live.dynatrace.com"

  #  
  # Dynatrace ActiveGate autoscale settings
  # For sizing, refer : https://www.dynatrace.com/support/help/setup-and-configuration/dynatrace-activegate/installation/linux/linux-activegate-hardware-and-system-requirements
  #
  dynatrace_activegate_host_configs = {
    hostname_ag1_az1 = "awlinpcidtagd01"
    hostname_ag2_az2 = "awlinpcidtagd02"
    webops_user      = "webops"
    autoscale_config = {
      ami                          = "ami-08931c2e9630f6bf1"
      availability_zone_count      = 2
      deregistration_delay         = 150
      desired_capacity             = 1
      min_size                     = 1
      max_size                     = 1
      instance_type                = "c6i.2xlarge"
      keypair_name                 = "nrg-pci-dev-app-key"
      root_volume_size             = 126
      encrypt_ebs                  = true
      detailed_monitoring          = true
      asg_health_check_type        = "EC2"
      ingress_port                 = 9999
      activegate_to_dt_egress_port = 443
      target_type                  = "instance"
      health_check_interval        = 30
      health_check_path            = "/rest/state" // Example : https://txlinutlp02.nrgenergy.com:9999/rest/state
      ssl_policy                   = "ELBSecurityPolicy-2016-08"
    }
  }

  # Dynatrace AG security group ingress map
  dynatrace_activegate_alb_security_group_map = {
    ssh = {
      port     = 22
      protocol = "tcp"
    },
    https = {
      port        = 9999
      protocol    = "tcp"
      description = "Allow HTTPS traffic"
    }
  }

  # Variables for Software installation
  download_directory = "/opt/software"
  logs_directory     = "${local.download_directory}/logs"

  dynatrace_activegate_config = {
    network_zone        = "${local.common_name_prefix}-aws-network-zone"
    installation_script = "Dynatrace-ActiveGate-Linux-x86-latest.sh"
    installation_url    = "https://${local.nrg_pci_dyntrace_tenant}/api/v1/deployment/installer/gateway/unix/latest?arch=x86"
    api_token           = local.dynatrace_activegate_digital_api_token
    dt_ca_cert_url      = "https://ca.dynatrace.com/dt-root.cert.pem"
  }


  ## Dynatrace Specific Variables : End



  root_domain                 = "nrgdigitalawscloud.com"
  zone_prefix                 = replace(local.account, "_", "-")
  paycc_domain_name           = "${local.environment}-paycc.${local.zone_prefix}.${local.root_domain}"
  pay_ccr_domain_name         = "${local.environment}-pay-ccr.${local.zone_prefix}.${local.root_domain}"
  website_config_index_suffix = "index.html"

  private_zone_id = data.terraform_remote_state.nrg_shared_network_infrastructure_workspace.outputs.nrg_pci_dev_private_zone_id
  ops_bucket_name = "${local.ccoe_naming_standards.site}-s3-${local.environment}-${local.brand}-digital-ops-assets"
  public_api_gateways_external = toset(["paycc-api"])
  public_api_gateways_internal = toset(["pay-ccr-api"])

  sam_bucket_pci_payapps_folder_path = "paycc/"
  sam_bucket_pci_pay_ccr_folder_path = "pay_ccr/"
  s3_paycc_ops_config_folder_dev     = "nrg_pci/dev/paycc"
  s3_pay_ccr_ops_config_folder_dev   = "nrg_pci/dev/pay-ccr"
  s3_call_archival_ops_config_folder_dev   = "nrg_pci/dev/call-retrieval"

  # Used in Cross-Account-Role module
  policy_type = "Service"


  app_security_group_map = {
    # http = {
    #   port        = 80
    #   protocol    = "tcp"
    #   description = "Allow HTTP traffic"
    # },
    https = {
      port        = 443
      protocol    = "tcp"
      description = "Allow HTTPS traffic"
    }
  }

  additional_lae_map = {
    paycc = {
      OpsBucketName = "${local.ops_bucket_name}"
      BucketPath    = "${local.s3_paycc_ops_config_folder_dev}"
    },
    payccr = {
      OpsBucketName = "${local.ops_bucket_name}"
      BucketPath    = "${local.s3_pay_ccr_ops_config_folder_dev}"
    }
  }


  route53_read_actions = [
    "route53:ListHostedZones",
    "route53:ListHostedZonesByName"
  ]

  route53_manage_actions = [
    "route53:ChangeResourceRecordSets",
    "route53:GetHostedZone"
  ]

  ec2_read_actions = [
    "ec2:DescribeAddresses",
    "ec2:DescribeInstances",
    "ec2:DescribeTags"
  ]

  ec2_manage_actions = [
    "ec2:CreateTags"
  ]

  autoscalegroup_lifecycle_actions = [
    "autoscaling:CompleteLifecycleAction"
  ]

  autoscalegroup_manage_actions = [
    "autoscaling:EnterStandBy",
    "autoscaling:ExitStandBy",
    "autoscaling:UpdateAutoScalingGroup"
  ]

  autoscalegroup_read_actions = [
    "autoscaling:DescribeAutoScalingGroups"
  ]


  s3_read_actions       = ["s3:Get*"]
  s3_getobject_actions  = ["s3:GetObject"]
  s3_listbucket_actions = ["s3:ListBucket"]
  s3_write_actions = [
    "s3:DeleteObject*",
    "s3:PutObject*"
  ]
  api_gateway_actions = [
    "apigateway:*"
  ]
  lambda_actions = [
    "lambda:DeleteFunction",
    "lambda:InvokeFunction",
    "lambda:ListVersionsByFunction"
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
  # Settings used to define custom IAM policies for application specific service accounts
  environment_account_managed_policies = [
    "service-role/AWSLambdaBasicExecutionRole",
    "service-role/AWSLambdaVPCAccessExecutionRole",
    "AWSXRayDaemonWriteAccess"
  ]
  ssm_read_actions = [
    "ssm:GetParameters",
    "ssm:GetParameter",
    "ssm:GetParametersByPath",
    "ssm:DescribeParameters"
  ]

  sqs_message_actions = [
    "sqs:ChangeMessageVisibility",
    "sqs:ChangeMessageVisibilityBatch",
    "sqs:DeleteMessage",
    "sqs:DeleteMessageBatch",
    "sqs:GetQueueAttributes",
    "sqs:ReceiveMessage",
    "sqs:SendMessage"
  ]

  sns_topic_actions = [
    "sns:ListSubscriptionsByTopic",
    "sns:Subscribe",
    "sns:Publish"
  ]

  ses_mail_actions = [
    "SES:SendEmail",
    "SES:SendRawEmail"
  ]

  kms_full_access = [
    "kms:*"
  ]

  kms_actions = [
    "kms:Describe*",
    "kms:GenerateDataKey",
    "kms:Decrypt"
  ]

  kms_grants = [
    "CreateGrant",
    "Decrypt",
    "DescribeKey",
    "Encrypt",
    "GenerateDataKey",
    "GenerateDataKeyWithoutPlaintext",
    "ReEncryptFrom",
    "ReEncryptTo"
  ]

  lb_actions = [
    "elasticloadbalancing:CreateTargetGroup",
    "elasticloadbalancing:RegisterTargets",
    "elasticloadbalancing:SetIpAddressType"
  ]

  dynatrace_aws_monitoring_actions = [
    "acm-pca:ListCertificateAuthorities",
    "apigateway:GET",
    "apprunner:ListServices",
    "appstream:DescribeFleets",
    "appsync:ListGraphqlApis",
    "athena:ListWorkGroups",
    "autoscaling:DescribeAutoScalingGroups",
    "cloudformation:ListStackResources",
    "cloudfront:ListDistributions",
    "cloudhsm:DescribeClusters",
    "cloudsearch:DescribeDomains",
    "cloudwatch:GetMetricData",
    "cloudwatch:GetMetricStatistics",
    "cloudwatch:ListMetrics",
    "codebuild:ListProjects",
    "datasync:ListTasks",
    "dax:DescribeClusters",
    "directconnect:DescribeConnections",
    "dms:DescribeReplicationInstances",
    "dynamodb:ListTables",
    "dynamodb:ListTagsOfResource",
    "ec2:DescribeAvailabilityZones",
    "ec2:DescribeInstances",
    "ec2:DescribeNatGateways",
    "ec2:DescribeSpotFleetRequests",
    "ec2:DescribeTransitGateways",
    "ec2:DescribeVolumes",
    "ec2:DescribeVpnConnections",
    "ecs:ListClusters",
    "eks:ListClusters",
    "elasticache:DescribeCacheClusters",
    "elasticbeanstalk:DescribeEnvironmentResources",
    "elasticbeanstalk:DescribeEnvironments",
    "elasticfilesystem:DescribeFileSystems",
    "elasticloadbalancing:DescribeInstanceHealth",
    "elasticloadbalancing:DescribeListeners",
    "elasticloadbalancing:DescribeLoadBalancers",
    "elasticloadbalancing:DescribeRules",
    "elasticloadbalancing:DescribeTags",
    "elasticloadbalancing:DescribeTargetHealth",
    "elasticmapreduce:ListClusters",
    "elastictranscoder:ListPipelines",
    "es:ListDomainNames",
    "events:ListEventBuses",
    "firehose:ListDeliveryStreams",
    "fsx:DescribeFileSystems",
    "gamelift:ListFleets",
    "glue:GetJobs",
    "inspector:ListAssessmentTemplates",
    "kafka:ListClusters",
    "kinesis:ListStreams",
    "kinesisanalytics:ListApplications",
    "kinesisvideo:ListStreams",
    "lambda:ListFunctions",
    "lambda:ListTags",
    "lex:GetBots",
    "logs:DescribeLogGroups",
    "mediaconnect:ListFlows",
    "mediaconvert:DescribeEndpoints",
    "mediapackage-vod:ListPackagingConfigurations",
    "mediapackage:ListChannels",
    "mediatailor:ListPlaybackConfigurations",
    "opsworks:DescribeStacks",
    "qldb:ListLedgers",
    "rds:DescribeDBClusters",
    "rds:DescribeDBInstances",
    "rds:DescribeEvents",
    "rds:ListTagsForResource",
    "redshift:DescribeClusters",
    "robomaker:ListSimulationJobs",
    "route53:ListHostedZones",
    "route53resolver:ListResolverEndpoints",
    "s3:ListAllMyBuckets",
    "sagemaker:ListEndpoints",
    "sns:ListTopics",
    "sqs:ListQueues",
    "storagegateway:ListGateways",
    "sts:GetCallerIdentity",
    "swf:ListDomains",
    "tag:GetResources",
    "tag:GetTagKeys",
    "transfer:ListServers",
    "workmail:ListOrganizations",
    "workspaces:DescribeWorkspaces"
  ]

}

