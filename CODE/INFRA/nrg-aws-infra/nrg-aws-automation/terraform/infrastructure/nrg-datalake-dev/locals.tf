locals {
  aws_account_id = {
    nrg_datalake_dev = "125501863445"
  }

  aws_region = "us-east-1"

  # CCoE Naming Standards
  ccoe_naming_standards = {
    site           = "awu1"
    cloud_provider = "aw"
  }

  # CCoE Mandatory Tags
  ccoe_mandatory_tags = {
    OWBusinessApplication = "TBD"
    OWCostCenter          = "177501"
    OWCompanyCode         = "121"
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

  # Create common name prefix that has specific project identifier instead of "core-network". Used in name of project specific resources, i.e. subnetsf
  datalake_common_name_prefix = "${local.company}-${local.brand}-datalake-${local.environment}"

  # Data Marketplace Project
  data_mktplace_common_name_prefix = "${local.company}-${local.brand}-data-mktplace-${local.environment}"

  company     = "nrg"
  brand       = "nrg"
  project     = "core-network"
  environment = "dev"
  account     = "nrg_datalake_dev"

  


  ####################
  #
  # Settings for new VPC - Datalake team migrating to new VPC w/ larger CIDR 
  #
  ####################

  new_vpc_options = {
    vpc_cidr_block       = "10.125.0.0/20",
    instance_tenancy     = "default",
    enable_dns_support   = true,
    enable_dns_hostnames = true,
  }

  ####################
  # Core Network subnets for new VPC
  ####################
  new_core_network_subnets = {
    transit_gateway = {
      us-east-1a = {
        cidr = "10.125.3.240/28"
      },
      us-east-1b = {
        cidr = "10.125.7.240/28"
      },
      us-east-1c = {
        cidr = "10.125.11.240/28"
      },
      us-east-1d = {
        cidr = "10.125.15.240/28"
      }
    }
  }

  ####################
  # Project specific subnets for new VPC
  ####################
  datalake_subnets = {
    app = {
      us-east-1a = {
        cidr = "10.125.0.0/23"
      },
      us-east-1b = {
        cidr = "10.125.4.0/23"
      },
      us-east-1c = {
        cidr = "10.125.8.0/23"
      },
      us-east-1d = {
        cidr = "10.125.12.0/23"
      }
    }
  }

  # Data Marketplace DEV Project
  data_marketplace_dev_subnets = {
    app = {
      us-east-1a = {
        cidr = "10.125.2.0/28"
      },
      us-east-1b = {
        cidr = "10.125.6.0/28"
      }
    },
    search = {
      us-east-1a = {
        cidr = "10.125.2.16/28"
      },
      us-east-1b = {
        cidr = "10.125.6.16/28"
      }
    },
    vpcendpoints = {
      us-east-1a = {
        cidr = "10.125.3.224/28"
      },
      us-east-1b = {
        cidr = "10.125.7.224/28"
      },
      us-east-1c = {
        cidr = "10.125.11.224/28"
      },
      us-east-1d = {
        cidr = "10.125.15.224/28"
      }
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

}
