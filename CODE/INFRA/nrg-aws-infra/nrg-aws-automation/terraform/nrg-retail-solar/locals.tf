locals {
  aws_account_id = {
    nrg_retail_solar_dev = "041144007849"
  }

  aws_region = "us-west-2"

  # CCoE Naming Standards
  ccoe_naming_standards = {
    site           = "awu1"
    cloud_provider = "aw"
  }

  # CCoE Mandatory Tags
  ccoe_mandatory_tags = {
    OWBusinessApplication = "Web-AWS-Solar"
    OWCostCenter          = "177501"
    OWCompanyCode         = "0121"
    OWRegion              = local.aws_region
    OWEnvironment         = local.environment
  }

  # Insert Terraform metadata tags to better track resources managed by Terraform.
  terraform_tags = {
    TerraformWorkspace = terraform.workspace
  }

  company          = "nrg"
  brand            = "solar"
  account          = "nrg_retail_solar_dev"
  environment      = "prod"

  nrg_network_cidr = ["10.0.0.0/8"]

  solar_retail_kms = {
    key_usage                = "ENCRYPT_DECRYPT"
    customer_master_key_spec = "SYMMETRIC_DEFAULT"
    deletion_window_in_days  = 30
    is_enabled               = true
    enable_key_rotation      = false
  }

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
  zone_prefix = replace(local.account, "_", "-")

  # Used in Cross-Account-Role module
  policy_type = "Service"

  greenco_vpc = "vpc-0b62206e"
  solar_vpc = "vpc-feafba9c" // assumed this for all work
  greenco_subnet = "subnet-5ed2a429" //172.31.0.0/18
  solar_sql_subnet_2a = "subnet-36744042" //assumed this for all instances 172.31.16.0/20
  solar_sql_subnet_2b = "subnet-bfb2b8dd" //172.31.32.0/20
  solar_sql_subnet_2c = "subnet-11a3f457" //172.31.0.0/20
  
  # Security Groups for information only
  greenco_sales_force_ipv4_networks_sg_id = "sg-ad1477d4"
  greenco_nrg_access_sg_id = "sg-e3f2df9d"
  solar_awsaccess_sg_id = "sg-0967977098f98f3e1"
  solar_NHSGardenOaks_sg_id = "sg-09ae171190799020d"
  solar_websvc_to_sql_sg_id = "sg-0b03e47c202b7f058"

  solar_sql_app_security_group_map = {
    icmp = {
      port        = -1
      protocol    = "icmp"
      description = "Allow ICMP traffic"
    },
    sql = {
      port     = 1433
      protocol = "tcp"
      description = "Allow Microsoft SQL Server connection"
    }
  }

    # active_directory = {
    # wsus_ad_group = "WSUS-SERVERS-AWS-SG"
    # laps_ad_group = "LAPS-servers"
  # }

  resolved_app_tier_ami_owners = compact(concat(tolist(["self", "amazon", "aws-marketplace", "microsoft"]), tolist([local.aws_account_id.nrg_retail_solar_dev])))

  solar_greenco_report_autoscale_config = {
    # ami                   = "ami-0cc8af5f442e9cf68" // Need to propagate NRG golden image
    ami                   = "ami-02aa70527c24523ed" //"ami-03d138c886cbbfad4"
    hostname              = "wntsolsqlrpt01"
    ip_az1                = "172.31.0.10"
    availability_zone     = ["us-west-2a"]
    instance_count        = 1
    max_size              = 1
    instance_type         = "m7i-flex.large"
    keypair_name          = "nrg-retail-solar-dev-win-app"
    # root_volume_size      = 150
    encrypt_ebs           = true
    detailed_monitoring   = true
    asg_health_check_type = "EC2"
  }

  solar_sql_server_autoscale_config = {
    ami                   = "ami-0400fee212445faa8" // Need to propagate NRG golden image
    hostname              = "wntsolsqlsrv01"
    ip_az1                = "172.31.16.10"
    availability_zone     = ["us-west-2a"]
    instance_count        = 1
    max_size              = 1
    instance_type         = "m5d.xlarge"
    keypair_name          = "nrg-retail-solar-dev-win-app"
    # root_volume_size      = 200
    encrypt_ebs           = true
    detailed_monitoring   = true
    asg_health_check_type = "EC2"
    delete_on_termination = false
  }

  solar_sql_additional_volumes = {
    root ={
     device_name           = "/dev/sda1"
     delete_on_termination = false
     encrypted             = true
     volume_size           = 250
     volume_type           = "gp2"
     kms_key_id            = null
    },
    xvdb ={
     device_name           = "xvdb"
     delete_on_termination = false
     encrypted             = true
     volume_size           = 600
     volume_type           = "gp2"
     kms_key_id            = null
    },
    xvdf ={
     device_name           = "xvdf"
     delete_on_termination = false
     encrypted             = true
     volume_size           = 200
     volume_type           = "gp2"
     kms_key_id            = null
    }
  }

  solar_greenco_sql_additional_volumes = {
    root ={
     device_name           = "/dev/sda1"
     delete_on_termination = false
     encrypted             = true
     volume_size           = 150
     volume_type           = "gp2"
     kms_key_id            = null
    },
    xvdb ={
     device_name           = "xvdb"
     delete_on_termination = false
     encrypted             = true
     volume_size           = 200
     volume_type           = "gp2"
     kms_key_id            = null
    }
  }

 
  # NRG Retail Solar Backup values
  # S3 bucket backup will be reviewed in the future based on requirement
  retail_solar_backup_retention_days         = 14
  # aws_s3_backup_policy_name         = "AWSBackupServiceRolePolicyForS3Backup"
  aws_backup_policy_name            = "AWSBackupServiceRolePolicyForBackup"
  # aws_s3_backup_restore_policy_name = "AWSBackupServiceRolePolicyForS3Restore"
  aws_backup_restore_policy_name    = "service-role/AWSBackupServiceRolePolicyForRestores"
  retail_solar_sql_instances_for_backup = [
    "${local.common_name_prefix}-solar-sql-instance"
  ]
  greenco_report_instances_for_backup = [
    "${local.common_name_prefix}-greenco-report-instance"
  ]
  solar_sql_server_backup_schedule                = "cron(0 8 * * ? *)"  //8am UTC, 2am CST
  greenco_report_backup_schedule                   = "cron(0 7 * * ? *)"  //7am UTC, 1am CST
  # retail_solar_s3_backup_schedule                    = "cron(0 7 * * ? *)"  //7am UTC, 1am CST
  backup_vault_events                       = ["BACKUP_JOB_COMPLETED", "S3_BACKUP_OBJECT_FAILED", "RESTORE_JOB_COMPLETED", "S3_RESTORE_OBJECT_FAILED"]
  retail_solar_backup_notifications_emails           = ["ababu@nrg.com", "NRGDigitalIT-Platform@nrg.com"]

  backup_manage_actions = [
    "backup:ListBackupPlans",
    "backup:CreateBackupSelection",
    "backup:ListBackupSelections",
    "backup:DeleteBackupSelection"
  ]

  s3_read_actions       = ["s3:Get*"]
  s3_getobject_actions  = ["s3:GetObject"]
  s3_listbucket_actions = ["s3:ListBucket"]
  s3_write_actions = [
    "s3:DeleteObject*",
    "s3:PutObject*"
  ]

  autoscalegroup_manage_actions = [
    "autoscaling:EnterStandBy",
    "autoscaling:ExitStandBy",
    "autoscaling:UpdateAutoScalingGroup"
  ]

  autoscalegroup_read_actions = [
    "autoscaling:DescribeAutoScalingGroups",
    "autoscaling:DescribeAutoScalingInstances",
    "autoscaling:DescribeScalingActivities"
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

  ec2_read_actions = [
    "ec2:Describe*",
    "ec2:ReportInstanceStatus"
  ]

  ec2_manage_actions = [
    "ec2:CreateTags",
    "ec2:CreateSnapshot",
    "ec2:CreateImage"
  ]

 iam_pass_role_actions = [
    "iam:PassRole"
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
  route53_read_actions = [
    "route53:ListHostedZones",
    "route53:ListHostedZonesByName"
  ]

  route53_manage_actions = [
    "route53:ChangeResourceRecordSets",
    "route53:GetHostedZone"
  ]

  secrets_manager_read_actions = [
    "secretsmanager:DescribeSecret",
    "secretsmanager:GetRandomPassword",
    "secretsmanager:GetSecretValue",
    "secretsmanager:ListSecrets"
  ]

  secrets_manager_write_actions = [
    "secretsmanager:CreateSecret",
    "secretsmanager:DeleteSecret",
    "secretsmanager:PutSecretValue"
  ]

  sns_topic_actions = [
    "sns:ListSubscriptionsByTopic",
    "sns:Subscribe",
    "sns:Publish"
  ]

## TODO : This is a temp list ...need to figure out a way to pull this from network core workspace:
  ####################
  # This list is exported as a Terraform output to be referenced by all projects to create the WAF. This is the curated list of NRG IPs 
  # to set on WAF ACL Rule NRG Network Managed IP List to set as WAF Rule
  ####################

waf_nrg_ip_list = concat(local.nrg_ip_list.nrg_public_ips, local.nrg_ip_list.iboss_public_ips)


  nrg_ip_list = {
    nrg_public_ips = [
      #1st gen ips
      "158.81.128.0/24",
      "158.81.150.0/24",
      "158.81.152.0/24",
      "158.81.153.0/24",
      "158.81.192.0/23",
      "158.81.200.0/23",
      "158.81.208.0/23",
      "158.81.210.0/23",
      #2nd gen, has weird overlap, so added as /32's
      "158.81.192.230/32",
      "158.81.192.231/32",
      "158.81.192.232/32",
      "158.81.192.233/32",
      "158.81.192.234/32",
      "158.81.192.235/32",
      "158.81.192.236/32",
      "158.81.192.237/32",
      "158.81.192.238/32",
      "158.81.192.239/32",
      "158.81.210.231/32",
      "158.81.210.232/32",
      "158.81.210.233/32",
      "158.81.210.234/32", 
      "158.81.210.235/32", 
      "158.81.210.236/32", 
      "158.81.210.237/32",
      "158.81.210.238/32", 
      "158.81.210.239/32"

    ],
    iboss_public_ips = [
      #1st gen Ip's 
      "149.19.42.26/32",
      "149.19.49.56/32",
      "149.19.43.115/32",
      "149.19.54.112/32",
      "163.120.64.30/32",
      "163.120.64.80/32",
      "163.120.64.84/32",
      "163.120.64.98/32",
      "163.120.64.123/32",
      "163.120.80.23/32",
      "163.120.80.55/32",
      "163.120.80.78/32",
      "163.120.80.99/32",
      "163.120.80.114/32",
      "163.120.80.153/32",
      "163.120.80.174/32",
      #2nd Gen Ips added 1/22/2023
      #commented out IP's were duplicates
      //"163.120.64.80/32", 
      //"149.19.54.112/32", 
      //"149.19.42.26/32", 
      "163.120.64.123/32", 
      //"163.120.64.30/32", 
      //"163.120.64.84/32", 
      //"163.120.64.98/32", 
      //"149.19.43.115/32", 
      //"149.19.49.56/32", 
      //"163.120.80.23/32", 
      //"163.120.80.78/32", 
      //"163.120.80.114/32", 
      //"163.120.80.99/32", 
      //"163.120.80.55/32", 
      //"163.120.80.174/32", 
      //"163.120.80.153/32", 
      "97.64.54.1/32", 
      "97.64.53.225/32", 
      "104.225.161.6/32", 
      "138.43.106.123/32", 
      "97.64.56.141/32", 
      "97.64.56.59/32", 
      "97.64.56.17/32", 
      "97.64.56.227/32"

    ]
    zscaler_public_ips = [
      "165.225.0.0/17",
      "165.225.192.0/18",
      "185.46.212.0/22",
      "104.129.192.0/20"
    ]
  }


}
