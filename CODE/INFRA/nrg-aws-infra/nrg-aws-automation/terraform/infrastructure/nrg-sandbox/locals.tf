locals {
  aws_region = "us-east-1"

  aws_account_id = {
    nrg_sandbox = "584304440172"
  }

  # CCoE Naming Standards
  ccoe_naming_standards = {
    site = "awu1"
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
  common_tags = merge(local.terraform_tags, local.project_tags, local.audit_tags, local.ccoe_mandatory_tags)

  # Used in tagging resourcse
  common_name_prefix = "${local.company}-${local.brand}-${local.project}-${local.environment}"

  # Create common name prefix that has specific project identifier instead of "core-network". Used in name of project specific resources, i.e. subnets

  # AEM Project (Adobe Experience Manager) resources
  aem_common_name_prefix = "${local.company}-${local.brand}-aem-${local.environment}"
  aem_mb_common_name_prefix = "${local.company}-${local.brand}-aem-${local.environment}"

  company     = "nrg"
  brand       = "nrg"
  project     = "core-network"
  environment = "sandbox"
  account     = "nrg_sandbox"

  vpc_options = {
    vpc_cidr_block       = "10.125.216.0/21",
    instance_tenancy     = "default",
    enable_dns_support   = true,
    enable_dns_hostnames = true,
  }

  # CloudWatch Log Group Configurations
  log_group = {
    default_retention = 14
  }

   
  ## Subnets https://www.davidc.net/sites/default/subnets/subnets.html?network=10.125.216.0&mask=21&division=47.755aa2ba2551

  ####################
  # Core Network subnets
  ####################
  core_network_subnets = {
    transit_gateway = {
      us-east-1a = {
        cidr = "10.125.217.240/28"
      },
      us-east-1b = {
        cidr = "10.125.219.240/28"
      },
      us-east-1c = {
        cidr = "10.125.221.240/28"
      },
      us-east-1d = {
        cidr = "10.125.223.240/28"
      }
    }
  }

  ####################
  # Project specific subnets
  # AEM MB Project
  ####################
  aem_subnets = {
    app = {
      us-east-1a = {
        cidr = "10.125.217.192/27"
      },
      us-east-1b = {
        cidr = "10.125.219.192/27"
      }
    },
    dmz = {
      us-east-1a = {
        cidr = "10.125.217.224/28"
      },
      us-east-1b = {
        cidr = "10.125.219.224/28"
      }
    }        
  }

    aem_mb_subnets = {
    app = {
      us-east-1c = {
        cidr = "10.125.221.192/27"
      },
      us-east-1d = {
        cidr = "10.125.223.192/27"
      }
    },
    dmz = {
      us-east-1c = {
        cidr = "10.125.221.224/28"
      },
      us-east-1d = {
        cidr = "10.125.223.224/28"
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
