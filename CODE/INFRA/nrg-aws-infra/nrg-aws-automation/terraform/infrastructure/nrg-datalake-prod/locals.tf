locals {

  aws_region = "us-east-1"

  aws_account_id = {
    nrg_datalake_prod = "558224281434"
  }

  # CCoE Naming Standards
  ccoe_naming_standards = {
    site = "awu1"
  }

  # Insert Terraform metadata tags to better track resources managed by Terraform.
  terraform_tags = {
    TerraformWorkspace = terraform.workspace
  }

# CCoE Mandatory Standards
  org_wide_tags = {
    OWEnvironment         = local.environment
    OWCompanyCode         = "0121"
    OWCostCenter          = "177501"
    OWBusinessApplication = ""
    OWRegion              = local.aws_region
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
  common_tags = merge(local.terraform_tags, local.project_tags, local.audit_tags)

  # Used in tagging resourcse
  common_name_prefix = "${local.company}-${local.brand}-${local.project}-${local.environment}"

  # Create common name prefix that has specific project identifier instead of "core-network". Used in name of project specific resources, i.e. subnetsf
  datalake_common_name_prefix = "${local.company}-${local.brand}-datalake-${local.environment}"

  # Data Marketplace Project
  data_mktplace_common_name_prefix = "${local.company}-${local.brand}-data-mktplace-${local.environment}"


  company     = "nrg"
  brand       = "nrg"
  project     = "core-network"
  environment = "prod"
  account     = "nrg_datalake_prod"

  vpc_options = {
    vpc_cidr_block       = "10.116.64.0/18",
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
        cidr = "10.116.79.240/28"
      },
      us-east-1b = {
        cidr = "10.116.95.240/28"
      },
      us-east-1c = {
        cidr = "10.116.111.240/28"
      },
      us-east-1d = {
        cidr = "10.116.127.240/28"
      }
    }
  }

  ####################
  # Project specific subnets
  ####################
  project_subnets = {
    app = {
      us-east-1a = {
        cidr = "10.116.64.0/21"
      },
      us-east-1b = {
        cidr = "10.116.80.0/21"
      },
      us-east-1c = {
        cidr = "10.116.96.0/21"
      },
      us-east-1d = {
        cidr = "10.116.112.0/21"
      }
    },
    databricks = {
      us-east-1a = {
        cidr = "10.116.72.0/22"
      },
      us-east-1b = {
        cidr = "10.116.88.0/22"
      },
      us-east-1c = {
        cidr = "10.116.104.0/22"
      },
      us-east-1d = {
        cidr = "10.116.120.0/22"
      }
    }
  }

  # Data Marketplace Project
  data_marketplace_subnets = {
    app = {
      us-east-1a = {
        cidr = "10.116.76.0/28"
      },
      us-east-1b = {
        cidr = "10.116.92.0/28"
      },
      us-east-1c = {
        cidr = "10.116.108.0/28"
      },
      us-east-1d = {
        cidr = "10.116.124.0/28"
      }
    },
    search = {
      us-east-1a = {
        cidr = "10.116.76.16/28"
      },
      us-east-1b = {
        cidr = "10.116.92.16/28"
      },
      us-east-1c = {
        cidr = "10.116.108.16/28"
      },
      us-east-1d = {
        cidr = "10.116.124.16/28"
      }
    }
    vpcendpoints = {
      us-east-1a = {
        cidr = "10.116.76.32/28"
      },
      us-east-1b = {
        cidr = "10.116.92.32/28"
      },
      us-east-1c = {
        cidr = "10.116.108.32/28"
      },
      us-east-1d = {
        cidr = "10.116.124.32/28"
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