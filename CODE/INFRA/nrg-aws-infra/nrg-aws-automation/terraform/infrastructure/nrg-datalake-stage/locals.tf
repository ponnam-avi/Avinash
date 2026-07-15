locals {

  aws_region = "us-east-1"

  aws_account_id = {
    nrg_datalake_stage = "330491591159"
  }

  # Insert Terraform metadata tags to better track resources managed by Terraform.
  terraform_tags = {
    TerraformWorkspace = terraform.workspace
  }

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
  environment = "stage"
  account     = "nrg_datalake_stage"

  vpc_options = {
    vpc_cidr_block       = "10.119.0.0/18",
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
        cidr = "10.119.15.240/28"
      },
      us-east-1b = {
        cidr = "10.119.31.240/28"
      },
      us-east-1c = {
        cidr = "10.119.47.240/28"
      },
      us-east-1d = {
        cidr = "10.119.63.240/28"
      }
    }
  }

  ####################
  # Project specific subnets
  ####################
  project_subnets = {
    app = {
      us-east-1a = {
        cidr = "10.119.0.0/21"
      },
      us-east-1b = {
        cidr = "10.119.16.0/21"
      },
      us-east-1c = {
        cidr = "10.119.32.0/21"
      },
      us-east-1d = {
        cidr = "10.119.48.0/21"
      }
    },
    databricks = {
      us-east-1a = {
        cidr = "10.119.8.0/22"
      },
      us-east-1b = {
        cidr = "10.119.24.0/22"
      },
      us-east-1c = {
        cidr = "10.119.40.0/22"
      },
      us-east-1d = {
        cidr = "10.119.56.0/22"
      }
    }
  }

  # Data Marketplace Stage Project
  data_marketplace_stage_subnets = {
    app = {
      us-east-1a = {
        cidr = "10.119.12.0/28"
      },
      us-east-1b = {
        cidr = "10.119.28.0/28"
      },
      us-east-1c = {
        cidr = "10.119.44.0/28"
      },
      us-east-1d = {
        cidr = "10.119.60.0/28"
      }
    },
    search = {
      us-east-1a = {
        cidr = "10.119.12.16/28"
      },
      us-east-1b = {
        cidr = "10.119.28.16/28"
      },
      us-east-1c = {
        cidr = "10.119.44.16/28"
      },
      us-east-1d = {
        cidr = "10.119.60.16/28"
      }
    }
    vpcendpoint = {
      us-east-1a = {
        cidr = "10.119.12.32/28"
      },
      us-east-1b = {
        cidr = "10.119.28.32/28"
      },
      us-east-1c = {
        cidr = "10.119.44.32/28"
      },
      us-east-1d = {
        cidr = "10.119.60.32/28"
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
