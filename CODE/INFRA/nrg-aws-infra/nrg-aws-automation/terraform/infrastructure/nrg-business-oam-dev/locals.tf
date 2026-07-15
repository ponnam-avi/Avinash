locals {

  aws_region = "us-east-1"

  aws_account_id = {
    nrg_business_oam_dev = "533267187124"
  }

  # CCoE Naming Standards
  ccoe_naming_standards = {
    site = "awue1"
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
    OWCompanyCode         = "2604"
    OWCostCenter          = "204255"
    OWBusinessApplication = "oam"
    OWRegion              = "us-east-1"
  }

  # Merge tag maps into common_tags used on all resources
  common_tags = merge(local.terraform_tags, local.project_tags, local.audit_tags, local.org_wide_tags)

  # Used in tagging resourcse
  common_name_prefix = "${local.company}-${local.brand}-${local.project}-${local.environment}"

  # Create common name prefix that has specific project identifier instead of "core-network". Used in name of project specific resources, i.e. subnets
  nrg_business_oam_common_name_prefix = "${local.company}-${local.brand}-${local.environment}"

  company     = "nrg"
  brand       = "oam"
  project     = "core-network"
  environment = "dev"
  account     = "nrg_business_oam_dev"

  nrg_network_cidr = "10.0.0.0/8"

  vpc_options = {
    vpc_cidr_block       = "10.125.32.0/20",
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
        cidr = "10.125.47.224/28"
      },
      us-east-1b = {
        cidr = "10.125.47.240/28"
      }
    }
  }

  ####################
  # Project specific subnets
  ####################
  project_subnets = {
    app = {
      us-east-1a = {
        cidr = "10.125.47.192/27"
      },
      us-east-1b = {
        cidr = "10.125.47.160/27"
      }
    },
    alb = {
      us-east-1a = {
        cidr = "10.125.47.128/27"
      },
      us-east-1b = {
        cidr = "10.125.47.96/27"
      }
    },
    db = {
      us-east-1a = {
        cidr = "10.125.47.64/27"
      },
      us-east-1b = {
        cidr = "10.125.47.32/27"
      }
    },
    lambda = {
      us-east-1a = {
        cidr = "10.125.47.0/27"
      },
      us-east-1b = {
        cidr = "10.125.46.224/27"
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
