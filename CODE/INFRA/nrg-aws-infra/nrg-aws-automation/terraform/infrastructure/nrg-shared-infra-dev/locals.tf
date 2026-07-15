locals {

  aws_region = "us-east-1"

  aws_account_id = {
    nrg_shared_infra_dev = "411441956033"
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
  nrg_shared_infra_dev_common_name_prefix = "${local.company}-${local.brand}-${local.environment}"

  company     = "nrg"
  brand       = "nrg-shared-infra"
  project     = "core-network"
  environment = "dev"
  account     = "nrg-shared-infra-dev"

  vpc_options = {
    vpc_cidr_block       = "10.127.188.0/22",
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
        cidr = "10.127.189.240/28"
      },
      us-east-1b = {
        cidr = "10.127.191.240/28"
      },
    }
  }

  ####################
  #
  # Project specific subnets
  ####################
  project_subnets = {
    DevStaticServers1 = {
      us-east-1a = {
         cidr = "10.127.188.0/24"
      },
      us-east-1b = {
        cidr = "10.127.190.0/24"
      }
    }
  DevStaticServers2 = {
      us-east-1a = {
        cidr = "10.127.189.0/25"
      },
      us-east-1b = {
        cidr = "10.127.191.0/25"
      }
    },
   DevStaticServers3= {
      us-east-1a = {
        cidr = "10.127.189.128/26"
      },
      us-east-1b = {
        cidr = "10.127.191.128/26"
      }
    },
    DevStaticServers4= {
      us-east-1a = {
        cidr = "10.127.189.192/27"
      },
      us-east-1b = {
        cidr = "10.127.191.192/27"
     }
    },
   StaticServers1= {
      us-east-1a = {
        cidr = "10.127.189.224/28"
      },
      us-east-1b = {
        cidr = "10.127.191.224/28"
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
