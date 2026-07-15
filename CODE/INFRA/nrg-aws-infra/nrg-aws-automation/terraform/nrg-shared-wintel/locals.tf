locals {
  aws_account_id = {
    nrg_dev                 = "637526694717"
    nrg_prod                = "696972039301"
    nrg_sandbox             = "584304440172"
    nrg_stage               = "225754802699"
    nrg_virtualdesktop_dr   = "787205648225"
    shared_network          = "957172867324"
    nrg_ccoe_govenance      = "270022030881"
    nrg_shared_tooling_dev  = "683617076577"
    nrg_shared_tooling_prod = "093085101558"
  }

  aws_region = "us-east-1"

  # CCoE Naming Standards
  ccoe_naming_standards = {
    site           = "awu1"
    cloud_provider = "aw"
  }

  # CCoE Mandatory Tags
  ccoe_mandatory_tags = {
    OWBusinessApplication = "nrg-ccoe"
    OWCostCenter          = "275374"
    OWCompanyCode         = "6"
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

  root_domain = "nrgdigitalawscloud.com"
  zone_prefix = replace(local.account, "_", "-")
  environment = "prod"

  company = "nrg"
  brand   = "nrg"
  project = "wintel"
  account = "shared_network"

  nrg_network_cidr = "10.0.0.0/8"

  # App security group ingress map used to dynamically build security group rules
  app_security_group_map = {
    ssh = {
      port        = 22
      protocol    = "tcp"
      description = "Allow SSH traffic"
    },
    rdp = {
      port        = 3389
      protocol    = "tcp"
      description = "Allow RDP traffic"
    },
    icmp = {
      port        = -1
      protocol    = "icmp"
      description = "Allow ICMP traffic"
    }
  }

  ####################
  #
  # AMI Permissions Map to share ami's with accouts.
  #
  # Note: For each AMI, add the ami_id and list of accounts to an entry in the shared_ami_map
  ####################
  shared_ami_map = {
    # Windows 2019 AMI w/ NRG Security Tooling
    "win_2019" = {
      ami = "ami-0f2270c0be6d526ce"
      account_ids = [
        local.aws_account_id.nrg_dev,
        local.aws_account_id.nrg_prod,
        local.aws_account_id.nrg_sandbox,
        local.aws_account_id.nrg_stage,
        local.aws_account_id.nrg_virtualdesktop_dr,
        local.aws_account_id.nrg_ccoe_govenance
      ]
    }
  }

  # For the APIs we need a 1-1 mapping of AMI to account to assign permissions, flatten the map to use in Terraform resource
  ami_mapping = flatten([
    for images in local.shared_ami_map : [
      for account_id in images.account_ids : {
        ami     = images.ami
        account = account_id
      }
    ]
  ])

  # Config values for NRG Shared Wintel KMS Key
  nrg_wintel_kms = {
    key_usage                = "ENCRYPT_DECRYPT"
    customer_master_key_spec = "SYMMETRIC_DEFAULT"
    deletion_window_in_days  = 30
    is_enabled               = true
    enable_key_rotation      = false
  }

  # CloudWatch Log Group Configurations
  log_group = {
    default_retention = 14
  }

  # NRG Active Directory Info for Domain Joining and FSx
  active_directory = {
    domain_name                            = "nrgenergy.com"
    domain_shortname                       = "nrg"
    organizational_unit_distinguished_name = "OU=AWS,OU=Servers,DC=nrgenergy,DC=com"
    file_system_administrators_group       = "AWSFSxAdmins"
    laps_ad_group                          = "LAPS-servers"
    wsus_ad_group                          = "WSUS-SERVERS-AWS-SG"
  }

  # Settings for WSUS auto-scale group & launch template
  wsus = {
    ami                     = "ami-0f2270c0be6d526ce"
    hostname                = "wntawwsusp01"
    availability_zone_count = 1
    instance_count          = 1
    max_size                = 1
    instance_type           = "m5.large"
    keypair_name            = "nrg-shared-network-app"
    root_volume_size        = 750
    encrypt_ebs             = true
    detailed_monitoring     = true
    asg_health_check_type   = "EC2"
  }

  resolved_app_tier_ami_owners = compact(concat(tolist(["self", "amazon", "aws-marketplace", "microsoft"]), tolist([local.aws_account_id.shared_network])))

  # Settings for FSx File Share volume
  fsx_file_share = {
    automatic_backup_retention_days   = 7
    copy_tags_to_backups              = true
    daily_automatic_backup_start_time = "08:00"
    deployment_type                   = "MULTI_AZ_1"
    storage_capacity                  = 32
    storage_type                      = "SSD"
    throughput_capacity               = 1024
    weekly_maintenance_start_time     = "7:08:00"
  }

  # This is the inital AWS AD Service Account for domain joinging username/password added to Secrets Manager. Password is managed outside to enable control of AD password rotation and is initiall set via AWS console
  aws_ad_service_account_credentials = {
    "username" : "svc-aws-wintel"
    "password" : "replace-with-password"
  }

  # Get AWS AD Service Account username/password from Secrets Manager to reference in FSx Shared Filesystem setup
  secret_manager_aws_ad_service_account_credentials = jsondecode(
    data.aws_secretsmanager_secret_version.aws_ad_svc_acct_secret_version.secret_string
  )

  # This is the inital AWS FSX AD Service Account for mounting FSx volumes username/password added to Secrets Manager. Password is managed outside to enable control of AD password rotation and is initiall set via AWS console
  aws_ad_fsx_service_account_credentials = {
    "username" : "svc-aws-fsx"
    "password" : "replace-with-password"
  }

  # This is the inital AWS AD Service Account for configuring SSSD (Bind DN) with read only user for LDAP integration to provide
  # Single Sign-On for Linux hosts. username/password/ldap_authtok added to Secrets Manager. 
  # Password is managed outside to enable control of AD password rotation and is initiall set via AWS console.
  # ldap_authtok is generated by sss_obfuscate provided by the package sssd-tools
  aws_ad_ldap_service_account_credentials = {
    "username" : "svc-aws-ldap-ro"
    "password" : "replace-with-password"
    "ldap_authtok" : "replace-with-sss-obfuscated-token"
  }

  # Settings used to define custom IAM policies for application specific service accounts

  # Used in Cross-Account-Role module
  policy_type = "Service"

  cloudwatch_log_write_actions = [
    "logs:CreateLogGroup",
    "logs:CreateLogStream",
    "logs:PutLogEvents",
    "logs:DescribeLogGroups",
    "logs:DescribeLogStreams",
    "logs:PutRetentionPolicy"
  ]

  ec2_read_actions = [
    "ec2:Describe*"
  ]

  kms_full_access = [
    "kms:*"
  ]

  kms_actions = [
    "kms:Describe*",
    "kms:GenerateDataKey",
    "kms:Decrypt"
  ]
}
