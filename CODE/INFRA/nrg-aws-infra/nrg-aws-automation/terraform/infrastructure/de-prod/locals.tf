# This file contains all the local constants. Some of them need to be modified based on the AWS account being created.
# Following files also would need to be changed per AWS Account
# backend.tf

locals {

  aws_region = "us-east-1"
  provider_role_arn = "arn:aws:iam::${var.aws_account_id}:role/TFC-${title(local.environment)}"

  # CCoE Naming Standards
  ccoe_naming_standards = {
    site = "awue1"
    cloud_provider = "aw"
    env = lower(substr(local.environment, 0, 1))
  }

  # CCoE Mandatory Tags 
  # CCoE will add it to workspace and use those variables
  ccoe_mandatory_tags = {
    OWBusinessApplication = "de-prod"
    OWCostCenter          = "177501"
    OWCompanyCode         = "0315"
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
  brand       = "de"
  project     = "de-prod"
  environment = "prod"
  account     = basename(abspath(path.module))
  linux_ami   = "ami-090fa75af13c156b4"

  session_name = "svc-terraform-cloud-${local.environment}"

  # TODO: Change VPC CIDR per Account to the supernet
  vpc_options = {
    vpc_cidr_block       = "10.127.28.0/22", 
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
  core_network_subnets = {
    transit_gateway = {
      us-east-1a = {
        cidr = "10.127.28.240/28"
      },
      us-east-1b = {
        cidr = "10.127.29.240/28"
      },
      us-east-1c = {
        cidr = "10.127.30.240/28"
      },
      us-east-1d = {
        cidr = "10.127.31.240/28"
      }
    }
  }

  ####################
  # Project specific subnets
  ####################
  project_subnets = {
    spare2 = {
      us-east-1a = {
        cidr = "10.127.28.0/26"
      },
      us-east-1b = {
        cidr = "10.127.29.0/26"
      },
      us-east-1c = {
        cidr = "10.127.30.0/26"
      },
      us-east-1d = {
        cidr = "10.127.31.0/26"
      }
    },
	
	spare1 = {
      us-east-1a = {
        cidr = "10.127.28.64/27"
      },
      us-east-1b = {
        cidr = "10.127.29.64/27"
      },
      us-east-1c = {
        cidr = "10.127.30.64/27"
      },
      us-east-1d = {
        cidr = "10.127.31.64/27"
      }
    },
	
	app = {
      us-east-1a = {
        cidr = "10.127.28.96/27"
      },
      us-east-1b = {
        cidr = "10.127.29.96/27"
      },
      us-east-1c = {
        cidr = "10.127.30.96/27"
      },
      us-east-1d = {
        cidr = "10.127.31.96/27"
      }
    },
	
	cache = {
      us-east-1a = {
        cidr = "10.127.28.128/27"
      },
      us-east-1b = {
        cidr = "10.127.29.128/27"
      },
      us-east-1c = {
        cidr = "10.127.30.128/27"
      },
      us-east-1d = {
        cidr = "10.127.31.128/27"
      }
    },
	
	db = {
      us-east-1a = {
        cidr = "10.127.28.160/27"
      },
      us-east-1b = {
        cidr = "10.127.29.160/27"
      },
      us-east-1c = {
        cidr = "10.127.30.160/27"
      },
      us-east-1d = {
        cidr = "10.127.31.160/27"
      }
    },
	
	vpc_endpoint = {
      us-east-1a = {
        cidr = "10.127.28.192/27"
      },
      us-east-1b = {
        cidr = "10.127.29.192/27"
      },
      us-east-1c = {
        cidr = "10.127.30.192/27"
      },
      us-east-1d = {
        cidr = "10.127.31.192/27"
      }
    },
	
	unassigned = {
      us-east-1a = {
        cidr = "10.127.28.224/28"
      },
      us-east-1b = {
        cidr = "10.127.29.224/28"
      },
      us-east-1c = {
        cidr = "10.127.30.224/28"
      },
      us-east-1d = {
        cidr = "10.127.31.224/28"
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
