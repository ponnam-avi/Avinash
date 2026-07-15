locals {

  aws_region = "us-east-1"

  aws_account_id = {
    reliant_prod = "712690437286"
  }

  # CCoE Naming Standards
  ccoe_naming_standards = {
    site = "awu1"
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
  environment = "prod"
  account     = "reliant_prod"

  vpc_options = {
    vpc_cidr_block       = "10.116.0.0/18",
    instance_tenancy     = "default",
    enable_dns_support   = true,
    enable_dns_hostnames = true,
  }

  # CloudWatch Log Group Configurations
  log_group = {
    default_retention = 14
  }

  # Current Subnets
  # https://www.davidc.net/sites/default/subnets/subnets.html?network=10.116.0.0&mask=18&division=159.ff39c04555ef9460aaa2ff9460aaa2ff42305551

  ####################
  # Core Network subnets
  ####################
  core_network_subnets = {
    transit_gateway = {
      us-east-1a = {
        cidr = "10.116.15.240/28"
      },
      us-east-1b = {
        cidr = "10.116.31.240/28"
      },
      us-east-1c = {
        cidr = "10.116.47.240/28"
      },
      us-east-1d = {
        cidr = "10.116.63.240/28"
      }
    }
  }

  ####################
  # Project specific subnets
  ####################
  oe_subnets = {
    web = {
      us-east-1a = {
        cidr = "10.116.0.0/28"
      },
      us-east-1b = {
        cidr = "10.116.16.0/28"
      },
      us-east-1c = {
        cidr = "10.116.32.0/28"
      },
      us-east-1d = {
        cidr = "10.116.48.0/28"
      }
    },
    app = {
      us-east-1a = {
        cidr = "10.116.0.16/28"
      },
      us-east-1b = {
        cidr = "10.116.16.16/28"
      },
      us-east-1c = {
        cidr = "10.116.32.16/28"
      },
      us-east-1d = {
        cidr = "10.116.48.16/28"
      }
    },
    search = {
      us-east-1a = {
        cidr = "10.116.0.32/28"
      },
      us-east-1b = {
        cidr = "10.116.16.32/28"
      },
      us-east-1c = {
        cidr = "10.116.32.32/28"
      },
      us-east-1d = {
        cidr = "10.116.48.32/28"
      }
    },
    db = {
      us-east-1a = {
        cidr = "10.116.0.48/28"
      },
      us-east-1b = {
        cidr = "10.116.16.48/28"
      },
      us-east-1c = {
        cidr = "10.116.32.48/28"
      },
      us-east-1d = {
        cidr = "10.116.48.48/28"
      }
    }
  }

   app_network_subnets = {
    app = {
      us-east-1a = {
        cidr = "10.116.0.64/27"
      },
      us-east-1b = {
        cidr = "10.116.16.64/27"
      },
      us-east-1c = {
        cidr = "10.116.32.64/27"
      },
      us-east-1d = {
        cidr = "10.116.48.64/27"
      }
    },
    db = {
      us-east-1a = {
        cidr = "10.116.0.96/27"
      },
      us-east-1b = {
        cidr = "10.116.16.96/27"
      },
      us-east-1c = {
        cidr = "10.116.32.96/27"
      },
      us-east-1d = {
        cidr = "10.116.48.96/27"
      }
    },
    cache = {
      us-east-1a = {
        cidr = "10.116.0.128/27"
      },
      us-east-1b = {
        cidr = "10.116.16.128/27"
      },
      us-east-1c = {
        cidr = "10.116.32.128/27"
      },
      us-east-1d = {
        cidr = "10.116.48.128/27"
      }
    },
    vpc_endpoint = {
      us-east-1a = {
        cidr = "10.116.0.160/27"
      },
      us-east-1b = {
        cidr = "10.116.16.160/27"
      },
      us-east-1c = {
        cidr = "10.116.32.160/27"
      },
      us-east-1d = {
        cidr = "10.116.48.160/27"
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
