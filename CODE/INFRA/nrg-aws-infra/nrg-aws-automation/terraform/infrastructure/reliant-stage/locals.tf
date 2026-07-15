locals {

  aws_region = "us-east-1"

  aws_account_id = {
    reliant_stage = "954395512151"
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
    Compliance = ""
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
  environment = "stage"
  account     = "reliant_stage"

  vpc_options = {
    vpc_cidr_block       = "10.118.192.0/18",
    instance_tenancy     = "default",
    enable_dns_support   = true,
    enable_dns_hostnames = true,
  }

  # Current subnets
  # https://www.davidc.net/sites/default/subnets/subnets.html?network=10.118.192.0&mask=18&division=159.ff39c04555ef9460aaa2ff9460aaa2ff42305551

  ####################
  # Core Network subnets
  ####################
  core_network_subnets = {
    transit_gateway = {
      us-east-1a = {
        cidr = "10.118.207.240/28"
      },
      us-east-1b = {
        cidr = "10.118.223.240/28"
      },
      us-east-1c = {
        cidr = "10.118.239.240/28"
      },
      us-east-1d = {
        cidr = "10.118.255.240/28"
      }
    }
  }

  ####################
  # Project specific subnets
  ####################
  oe_subnets = {
    web = {
      us-east-1a = {
        cidr = "10.118.192.0/28"
      },
      us-east-1b = {
        cidr = "10.118.208.0/28"
      },
      us-east-1c = {
        cidr = "10.118.224.0/28"
      },
      us-east-1d = {
        cidr = "10.118.240.0/28"
      }
    },
    app = {
      us-east-1a = {
        cidr = "10.118.192.16/28"
      },
      us-east-1b = {
        cidr = "10.118.208.16/28"
      },
      us-east-1c = {
        cidr = "10.118.224.16/28"
      },
      us-east-1d = {
        cidr = "10.118.240.16/28"
      }
    },
    search = {
      us-east-1a = {
        cidr = "10.118.192.32/28"
      },
      us-east-1b = {
        cidr = "10.118.208.32/28"
      },
      us-east-1c = {
        cidr = "10.118.224.32/28"
      },
      us-east-1d = {
        cidr = "10.118.240.32/28"
      }
    },
    db = {
      us-east-1a = {
        cidr = "10.118.192.48/28"
      },
      us-east-1b = {
        cidr = "10.118.208.48/28"
      },
      us-east-1c = {
        cidr = "10.118.224.48/28"
      },
      us-east-1d = {
        cidr = "10.118.240.48/28"
      }
    }
  }

   app_network_subnets = {
    app = {
      us-east-1a = {
        cidr = "10.118.192.64/27"
      },
      us-east-1b = {
        cidr = "10.118.208.64/27"
      },
      us-east-1c = {
        cidr = "10.118.224.64/27"
      },
      us-east-1d = {
        cidr = "10.118.240.64/27"
      }
    },
    db = {
      us-east-1a = {
        cidr = "10.118.192.96/27"
      },
      us-east-1b = {
        cidr = "10.118.208.96/27"
      },
      us-east-1c = {
        cidr = "10.118.224.96/27"
      },
      us-east-1d = {
        cidr = "10.118.240.96/27"
      }
    },
    cache = {
      us-east-1a = {
        cidr = "10.118.192.128/27"
      },
      us-east-1b = {
        cidr = "10.118.208.128/27"
      },
      us-east-1c = {
        cidr = "10.118.224.128/27"
      },
      us-east-1d = {
        cidr = "10.118.240.128/27"
      }
    },
    vpc_endpoint = {
      us-east-1a = {
        cidr = "10.118.192.160/27"
      },
      us-east-1b = {
        cidr = "10.118.208.160/27"
      },
      us-east-1c = {
        cidr = "10.118.224.160/27"
      },
      us-east-1d = {
        cidr = "10.118.240.160/27"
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
