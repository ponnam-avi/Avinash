locals {

  aws_region = "us-east-1"

  aws_account_id = {
    de_canada_stage = "988316026609"
  }

  # CCoE Naming Standards
  ccoe_naming_standards = {
    site = "awue1"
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
  de_canada_stage_common_name_prefix = "${local.company}-${local.brand}-${local.environment}"

  company     = "nrg"
  brand       = "de-canada"
  project     = "core-network"
  environment = "stage"
  account     = "de_canada_stage"

  vpc_options = {
    vpc_cidr_block       = "10.127.52.0/22",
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
        cidr = "10.127.52.240/28"
      },
      us-east-1b = {
        cidr = "10.127.53.240/28"
      },
      us-east-1c = {
        cidr = "10.127.54.240/28"
      },
       us-east-1d = {
        cidr = "10.127.55.240/28"
      }
    }
  }

  ####################
  #
  # Project specific subnets
  ####################
  project_subnets = {
    lambda = {
      us-east-1a = {
        cidr = "10.127.52.128/27"
      },
      us-east-1b = {
        cidr = "10.127.53.128/27"
      },
      us-east-1c = {
        cidr = "10.127.54.128/27"
      },
      us-east-1d = {
        cidr = "10.127.55.128/27"
      }
    },
    ecs = {
      us-east-1a = {
        cidr = "10.127.52.0/26"
      },
      us-east-1b = {
        cidr = "10.127.53.0/26"
      },
        us-east-1c = {
        cidr = "10.127.54.0/26"
      },
        us-east-1d = {
        cidr = "10.127.55.0/26"
      }
    },
    cache = {
      us-east-1a = {
        cidr = "10.127.52.64/27"
      },
      us-east-1b = {
        cidr = "10.127.53.64/27"
      },
        us-east-1c = {
        cidr = "10.127.54.64/27"
      },
        us-east-1d = {
        cidr = "10.127.55.64/27"
      }
    },
    spare = {
      us-east-1a = {
        cidr = "10.127.52.96/27"
      },
      us-east-1b = {
        cidr = "10.127.53.96/27"
      },
        us-east-1c = {
        cidr = "10.127.54.96/27"
      },
        us-east-1d = {
        cidr = "10.127.55.96/27"
      }
    },
    rds = {
      us-east-1a = {
        cidr = "10.127.52.160/27"
      },
      us-east-1b = {
        cidr = "10.127.53.160/27"
      },
        us-east-1c = {
        cidr = "10.127.54.160/27"
      },
        us-east-1d = {
        cidr = "10.127.55.160/27"
      }
    },
    vpcendpoints = {
      us-east-1a = {
        cidr = "10.127.52.192/27"
      },
      us-east-1b = {
        cidr = "10.127.53.192/27"
      },
      us-east-1c = {
        cidr = "10.127.54.192/27"
      },
      us-east-1d = {
        cidr = "10.127.55.192/27"
      }
    },
    privatealb = {
      us-east-1a = {
        cidr = "10.127.52.224/28"
      },
      us-east-1b = {
        cidr = "10.127.53.224/28"
      },
        us-east-1c = {
        cidr = "10.127.54.224/28"
      },
      us-east-1d = {
        cidr = "10.127.55.224/28"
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