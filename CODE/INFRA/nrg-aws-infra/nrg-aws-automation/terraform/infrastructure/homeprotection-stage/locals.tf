locals {

  aws_region = "us-east-1"

  aws_account_id = {
    homeprotection_stage = "729259867350"
  }

  # CCoE Naming Standards
  ccoe_naming_standards = {
    site           = "awue1"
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
    OWCompanyCode         = ""
    OWCostCenter          = ""
    OWBusinessApplication = "homeprotection-stage"
    OWRegion              = "us-east-1"
  }

  # Merge tag maps into common_tags used on all resources
  common_tags = merge(local.terraform_tags, local.project_tags, local.audit_tags, local.org_wide_tags)

  # Used in tagging resourcse
  common_name_prefix = "${local.company}-${local.brand}-${local.project}-${local.environment}"

  # Create common name prefix that has specific project identifier instead of "core-network". Used in name of project specific resources, i.e. subnets
  homeprotection_stage_common_name_prefix = "${local.company}-${local.brand}-${local.environment}"

  company     = "nrg"
  brand       = "homeprotection"
  project     = "core-network"
  environment = "stage"
  account     = "homeprotection_stage"

  vpc_options = {
    vpc_cidr_block       = "10.126.56.0/22",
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
        cidr = "10.126.57.240/28"
      },
      us-east-1b = {
        cidr = "10.126.59.240/28"
      }
    }
  }

  ####################
  # NRG Protects HPWL project specific subnets
  ####################
  nrgp_hpwl_subnets = {
    lambda = {
      us-east-1a = {
        cidr = "10.126.56.128/26"
      },
      us-east-1b = {
        cidr = "10.126.58.128/26"
      }
    }
    cache = {
      us-east-1a = {
        cidr = "10.126.56.192/26"
      },
      us-east-1b = {
        cidr = "10.126.58.192/26"
      }
    },
    ecs = {
      us-east-1a = {
        cidr = "10.126.56.0/25"
      },
      us-east-1b = {
        cidr = "10.126.58.0/25"
      }
    },
    rds = {
      us-east-1a = {
        cidr = "10.126.57.64/27"
      },
      us-east-1b = {
        cidr = "10.126.59.64/27"
      }
    },
    privatealb = {
      us-east-1a = {
        cidr = "10.126.57.96/27"
      },
      us-east-1b = {
        cidr = "10.126.59.96/27"
      }
    },
    vpcendpoints = {
      us-east-1a = {
        cidr = "10.126.57.160/27"
      },
      us-east-1b = {
        cidr = "10.126.59.160/27"
      }
    }
  }

  ####################
  # Free subnets available for expansion
  # 10.126.57.0/26 to be used in AZ 1a
  # 10.126.57.192/27 to be used in AZ 1a
  # 10.126.57.224/28 to be used in AZ 1a
  # 10.126.59.0/26 to be used in AZ 1b
  # 10.126.59.192/27 to be used in AZ 1b
  # 10.126.59.224/28 to be used in AZ 1b
  ####################

  ####################
  # Public subnets
  ####################
  nrgp_hpwl_public_subnets = {
    us-east-1a = {
      cidr = "10.126.57.128/27"
    },
    us-east-1b = {
      cidr = "10.126.59.128/27"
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




