# This file contains all the local constants. Some of them need to be modified based on the AWS account being created.
# Following files also would need to be changed per AWS Account
# backend.tf

locals {

  aws_region = "us-east-1"

  aws_account_id = {
    nrg_hawkeye_prelive = "590183809256"
  }

  provider_role_arn = "arn:aws:iam::${local.aws_account_id.nrg_hawkeye_prelive}:role/TFC-${title(local.environment)}"
  
  # CCoE Naming Standards
  ccoe_naming_standards = {
    site = "awue1"
    cloud_provider = "aw"
    env = lower(substr(local.environment, 0, 1))
  }

  # CCoE Mandatory Tags 
  # CCoE will add it to workspace and use those variables
  ccoe_mandatory_tags = {
    OWBusinessApplication = "nrg-ccoe"
    OWCostCenter          = "241518"
    OWCompanyCode         = "2604"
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
  current_account_common_name_prefix = "${local.company}-${local.brand}-${local.environment}"


  company     = "nrg"
 # TODO: Following 3 variables Brand/Project/environemnt must be changed per account setup 
  brand       = "Hawkeye"
  project     = "commissions-api"
  environment = "prelive"
  account     = "nrg_hawkeye_prelive"

  session_name = "svc-terraform-cloud-${local.environment}"

  # TODO: Change VPC CIDR per Account to the supernet
  vpc_options = {
    vpc_cidr_block       = "10.126.216.0/22", 
    instance_tenancy     = "default",
    enable_dns_support   = true,
    enable_dns_hostnames = true,
  }

   # TODO: voc name as per NRG naming convention
   # TODO: h = high , l = low Risk
   vpc_name = "${local.ccoe_naming_standards.site}-vpc-${local.account}-l-001"
   subnet_base_name = "${local.ccoe_naming_standards.site}-subn-${local.environment}" 
   vpc_flowlog_name = "${local.ccoe_naming_standards.site}-flowlog-default-${local.vpc_name}-001" # awu1-flowlog-vpc1-default-001
   default_rt_name  = "${local.ccoe_naming_standards.site}-rt-${local.account}-default"
  ####################
  # Core Network subnets
  ####################
  ## TODO: these are the transit Gateways Subnets only, not the worker subnets
  ## TODO: there needs to be 1 transit gateway per worker subnet/ Availibility zone.
  ## TODO: Transit gateway CIDR needs to be last /28 in the aggregate for the worker subnets. 

  # current ip breakdown
  # https://www.davidc.net/sites/default/subnets/subnets.html?network=10.126.216.0&mask=22&division=63.f945e4a2f4a27251
  core_network_subnets = {
    transit_gateway = {
      us-east-1a = {
        cidr = "10.126.216.240/28"
      },
      us-east-1b = {
        cidr = "10.126.217.240/28"
      },
      us-east-1c = {
        cidr = "10.126.218.240/28"
      },
      us-east-1d = {
        cidr = "10.126.219.240/28"
      }
    }
  }

  ####################
  #
  # Project specific subnets
  # TODO: Update following subnets with proper names and CIDR range.
  ####################
 project_subnets = {
    web = {
      us-east-1a = {
        cidr = "10.126.216.0/27"
      },
      us-east-1b = {
        cidr = "10.126.217.0/27"
      },
      us-east-1c = {
        cidr = "10.126.218.0/27"
      },
      us-east-1d = {
        cidr = "10.126.219.0/27"
      }
    },
    app = {
      us-east-1a = {
        cidr = "10.126.216.32/27"
      },
      us-east-1b = {
        cidr = "10.126.217.32/27"
      },
      us-east-1c = {
        cidr = "10.126.218.32/27"
      },
      us-east-1d = {
        cidr = "10.126.219.32/27"
      }
    },
    db = {
      us-east-1a = {
        cidr = "10.126.216.64/27"
      },
      us-east-1b = {
        cidr = "10.126.217.64/27"
      },
      us-east-1c = {
        cidr = "10.126.218.64/27"
      },
      us-east-1d = {
        cidr = "10.126.219.64/27"
      }
    },
    vpc_endpoint = {
      us-east-1a = {
        cidr = "10.126.216.96/27"
      },
      us-east-1b = {
        cidr = "10.126.217.96/27"
      },
      us-east-1c = {
        cidr = "10.126.218.96/27"
      },
      us-east-1d = {
        cidr = "10.126.219.96/27"
      }
    },
	  spare1 = {
      us-east-1a = {
        cidr = "10.126.216.192/27"
      },
      us-east-1b = {
        cidr = "10.126.217.192/27"
      },
      us-east-1c = {
        cidr = "10.126.218.192/27"
      },
      us-east-1d = {
        cidr = "10.126.219.192/27"
      }
    },
	  spare2 = {
      us-east-1a = {
        cidr = "10.126.216.128/26"
      },
      us-east-1b = {
        cidr = "10.126.217.128/26"
      },
      us-east-1c = {
        cidr = "10.126.218.128/26"
      },
      us-east-1d = {
        cidr = "10.126.219.128/26"
      }
    },
	  spare3 = {
      us-east-1a = {
        cidr = "10.126.216.224/28"
      },
      us-east-1b = {
        cidr = "10.126.217.224/28"
      },
      us-east-1c = {
        cidr = "10.126.218.224/28"
      },
      us-east-1d = {
        cidr = "10.126.219.224/28"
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
