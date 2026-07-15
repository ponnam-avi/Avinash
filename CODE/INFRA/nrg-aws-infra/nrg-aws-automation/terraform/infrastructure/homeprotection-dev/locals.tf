locals {

  aws_region = "us-east-1"

  aws_account_id = {
    homeprotection_dev = "490244157609"
  }

  # CCoE Naming Standards
  ccoe_naming_standards = {
    site           = "awue1"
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

  # Merge tag maps into common_tags used on all resources
  common_tags = merge(local.terraform_tags, local.project_tags, local.audit_tags, local.ccoe_mandatory_tags)

  # Used in tagging resourcse
  common_name_prefix = "${local.company}-${local.brand}-${local.project}-${local.environment}"

  # Create common name prefix that has specific project identifier instead of "core-network". Used in name of project specific resources, i.e. subnets
  homeprotection_dev_common_name_prefix = "${local.company}-${local.brand}-${local.environment}"

  company     = "nrg"
  brand       = "homeprotection"
  project     = "core-network"
  environment = "dev"
  account     = "homeprotection_dev"

  vpc_options = {
    vpc_cidr_block       = "10.126.48.0/21",
    instance_tenancy     = "default",
    enable_dns_support   = true,
    enable_dns_hostnames = true,
  }

  ####################
  # Core Network subnets
  ####################
  ## these are the transit Gateways Subnets only, not the worker subnets
  core_network_subnets = {
    transit_gateway = {
      us-east-1a = {
        cidr = "10.126.51.240/28"
      },
      us-east-1b = {
        cidr = "10.126.55.240/28"
      }
    }
  }

  ####################
  # NRG Protects HPWL project specific subnets
  ####################
  nrgp_hpwl_subnets = {
    lambda = {
      us-east-1a = {
        cidr = "10.126.49.0/25"
      },
      us-east-1b = {
        cidr = "10.126.53.0/25"
      }
    },
    cache = {
      us-east-1a = {
        cidr = "10.126.49.128/25"
      },
      us-east-1b = {
        cidr = "10.126.53.128/25"
      }
    },
    ecs = {
      us-east-1a = {
        cidr = "10.126.48.0/24"
      },
      us-east-1b = {
        cidr = "10.126.52.0/24"
      }
    },
    rds = {
      us-east-1a = {
        cidr = "10.126.51.0/26"
      },
      us-east-1b = {
        cidr = "10.126.55.0/26"
      }
    },
    privatealb = {
      us-east-1a = {
        cidr = "10.126.51.64/26"
      },
      us-east-1b = {
        cidr = "10.126.55.64/26"
      }
    },
    vpcendpoints = {
      us-east-1a = {
        cidr = "10.126.51.192/27"
      },
      us-east-1b = {
        cidr = "10.126.55.192/27"
      }
    }
  }

  ####################
  # Public subnets
  ####################
  nrgp_hpwl_public_subnets = {
    us-east-1a = {
      cidr = "10.126.51.128/26"
    },
    us-east-1b = {
      cidr = "10.126.55.128/26"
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
