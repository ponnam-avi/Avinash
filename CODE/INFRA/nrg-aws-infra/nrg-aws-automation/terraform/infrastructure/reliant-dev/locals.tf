locals {

  aws_region = "us-east-1"

  aws_account_id = {
    reliant_dev = "238455410366"
  }

  # CCoE Naming Standards
  ccoe_naming_standards = {
    site = "awu1"
  }

  # CCoE Mandatory Standards
  org_wide_tags = {
    OWEnvironment         = local.environment
    OWCompanyCode         = "0121"
    OWCostCenter          = ""
    OWBusinessApplication = ""
    OWRegion              = local.aws_region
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
  common_tags = merge(local.terraform_tags, local.project_tags, local.audit_tags)

  # Used in tagging resourcse
  common_name_prefix = "${local.company}-${local.brand}-${local.project}-${local.environment}"

  # Create common name prefix that has specific project identifier instead of "core-network". Used in name of project specific resources, i.e. subnetsf
  oe_common_name_prefix = "${local.company}-${local.brand}-oe-${local.environment}"

  # Create common name prefix that has specific project identifier instead of "core-network". Used in name of project specific resources, i.e. subnetsf
  app_network_common_name_prefix = "${local.company}-${local.brand}-app-${local.environment}"
 
  company     = "nrg"
  brand       = "reliant"
  project     = "core-network"
  environment = "dev"
  account     = "reliant_dev"

  vpc_options = {
    vpc_cidr_block       = "10.124.224.0/20",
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
        cidr = "10.124.227.240/28"
      },
      us-east-1b = {
        cidr = "10.124.231.240/28"
      },
      us-east-1c = {
        cidr = "10.124.235.240/28"
      },
      us-east-1d = {
        cidr = "10.124.239.240/28"
      }
    }
  }

  # Current breakdown of subnets
  # https://www.davidc.net/sites/default/subnets/subnets.html?network=10.124.224.0&mask=20&division=111.ff42455e721aa2f721aa2f390551

  ####################
  # Project specific subnets
  ####################
  oe_subnets = {
    app = {
      us-east-1a = {
        cidr = "10.124.224.0/28"
      },
      us-east-1b = {
        cidr = "10.124.228.0/28"
      },
      us-east-1c = {
        cidr = "10.124.232.0/28"
      },
      us-east-1d = {
        cidr = "10.124.236.0/28"
      }
    },
    db = {
      us-east-1a = {
        cidr = "10.124.224.16/28"
      },
      us-east-1b = {
        cidr = "10.124.228.16/28"
      },
      us-east-1c = {
        cidr = "10.124.232.16/28"
      },
      us-east-1d = {
        cidr = "10.124.236.16/28"
      }
    },
    search = {
      us-east-1a = {
        cidr = "10.124.224.32/28"
      },
      us-east-1b = {
        cidr = "10.124.228.32/28"
      },
      us-east-1c = {
        cidr = "10.124.232.32/28"
      },
      us-east-1d = {
        cidr = "10.124.236.32/28"
      }
    },
    web = {
      us-east-1a = {
        cidr = "10.124.224.48/28"
      },
      us-east-1b = {
        cidr = "10.124.228.48/28"
      },
      us-east-1c = {
        cidr = "10.124.232.48/28"
      },
      us-east-1d = {
        cidr = "10.124.236.48/28"
      }
    }
  }

   app_network_subnets = {
    app = {
      us-east-1a = {
        cidr = "10.124.224.64/27"
      },
      us-east-1b = {
        cidr = "10.124.228.64/27"
      },
      us-east-1c = {
        cidr = "10.124.232.64/27"
      },
      us-east-1d = {
        cidr = "10.124.236.64/27"
      }
    },
    db = {
      us-east-1a = {
        cidr = "10.124.224.96/27"
      },
      us-east-1b = {
        cidr = "10.124.228.96/27"
      },
      us-east-1c = {
        cidr = "10.124.232.96/27"
      },
      us-east-1d = {
        cidr = "10.124.236.96/27"
      }
    },
    cache = {
      us-east-1a = {
        cidr = "10.124.224.128/27"
      },
      us-east-1b = {
        cidr = "10.124.228.128/27"
      },
      us-east-1c = {
        cidr = "10.124.232.128/27"
      },
      us-east-1d = {
        cidr = "10.124.236.128/27"
      }
    },
    vpc_endpoint = {
      us-east-1a = {
        cidr = "10.124.224.160/27"
      },
      us-east-1b = {
        cidr = "10.124.228.160/27"
      },
      us-east-1c = {
        cidr = "10.124.232.160/27"
      },
      us-east-1d = {
        cidr = "10.124.236.160/27"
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
