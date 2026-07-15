locals {

  aws_region = "us-east-1"

  aws_account_id = {
    nrg_archive = "491492812201"
  }

  # CCoE Naming Standards
  ccoe_naming_standards = {
    site           = "awu1"
    cloud_provider = "aw"
  }

  # Insert Terraform metadata tags to better track resources managed by Terraform.
  terraform_tags = {
    TerraformWorkspace = "${terraform.workspace}"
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
  org_wide_tags = {
    OWEnvironment         = local.environment
    OWCompanyCode         = "0006"
    OWCostCenter          = "000000"
    OWBusinessApplication = "nrg-archive"
    OWRegion              = "us-east-1"
  }


  # Merge tag maps into common_tags used on all resources
  common_tags = merge(local.terraform_tags, local.project_tags, local.audit_tags, local.org_wide_tags)

  # Used in tagging resourcse
  common_name_prefix = "${local.company}-${local.brand}-${local.project}-${local.environment}"

  # Create common name prefix that has specific project identifier instead of "core-network". Used in name of project specific resources, i.e. subnets
  nrg_archive_common_name_prefix = "${local.company}-${local.brand}-${local.environment}"

  company     = "nrg"
  brand       = "archive"
  project     = "core-network"
  environment = "prod"
  account     = "nrg_archive"

  vpc_options = {
    vpc_cidr_block       = "10.127.249.0/24",
    instance_tenancy     = "default",
    enable_dns_support   = true,
    enable_dns_hostnames = true,
  }

  ####################
  # Core Network subnets
  ####################
  core_network_subnets = {
    transit_gateway = {
      us-east-1a = {
        cidr = "10.127.249.112/28"
      },
      us-east-1b = {
        cidr = "10.127.249.240/28"
      }
    }
  }

  ####################
  # Project specific subnets
  ####################
  project_subnets = {
    db = {
      us-east-1a = {
        cidr = "10.127.249.0/26"
      },
      us-east-1b = {
        cidr = "10.127.249.128/26"
      }
    }
  }

  ####################
  # Public subnets
  ####################
  public_subnets = {
    us-east-1a = {
      cidr = "10.127.249.96/28"
    },
    us-east-1b = {
      cidr = "10.127.249.224/28"
    }
  }

  # The type of principal passed into the module cross-account-role
  policy_type = "Service"

  # Policy Actions for writing CloudWatch log events
  cloudwatch_log_write_actions = [
    "logs:CreateLogGroup",
    "logs:CreateLogStream",
    "logs:PutLogEvents",
    "logs:DescribeLogGroups",
    "logs:DescribeLogStreams"
  ]
  
  nrg_network_cidr = "10.0.0.0/8"

  fs_cidr_1 = "10.141.3.229/32"
  fs_cidr_2 = "10.141.222.188/32"
  fs_cidr_3 = "10.157.13.222/32"
  fs_cidr_4 = "10.157.13.223/32"

  coh_cidr_1 = "10.140.115.246/32"
  coh_cidr_2 = "10.140.115.247/32"
  coh_cidr_3 = "10.141.222.188/32"
  coh_cidr_4 = "10.142.95.21/32"
  coh_cidr_5 = "10.145.115.246/32"
  coh_cidr_6 = "10.145.115.247/32"
  coh_cidr_7 = "10.157.26.121/32"
  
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
    },
    mssql = {
      port        = 1433
      protocol    = "tcp"
      description = "Allow MSSQL traffic"
    },
  }

  sg_fs_rules_map = {
    nbt = {
      port        = 139
      protocol    = "tcp"
      description = "Allow NBT traffic"
    },
    smb = {
      port        = 445
      protocol    = "tcp"
      description = "Allow SMB traffic"
    }
  }

  sg_coh_rules_map = {
    bctp = {
      port        = 10107
      protocol    = "tcp"
      description = "Allow Veritas/BCTP traffic"
    }
  }

  sg_oem_rules_map = {
    oem = {
      port        = 3872
      protocol    = "tcp"
      description = "Allow OEM Agent traffic"
    }
  }

}
