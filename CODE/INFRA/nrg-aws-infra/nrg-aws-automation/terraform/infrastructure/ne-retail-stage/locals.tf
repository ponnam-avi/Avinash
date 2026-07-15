# This file contains all the local constants. Some of them need to be modified based on the AWS account being created.
# Following files also would need to be changed per AWS Account
# backend.tf
locals {

  aws_region = "us-east-1"

  aws_account_id = {
    ne_retail_stage = "709159888633"
  }

  # CCoE Naming Standards
  ccoe_naming_standards = {
    site           = "awu1"
    site           = "awue1"
    cloud_provider = "aw"
    env            = lower(substr(local.environment, 0, 1))
  }

  # CCoE Mandatory Tags 
  # CCoE will add it to workspace and use those variables
  ccoe_mandatory_tags = {
    OWBusinessApplication = "ne-retail-stage"
    OWCostCenter          = "000000"
    OWCompanyCode         = "7003"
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
  ne_retail_common_name_prefix = "${local.company}-${local.brand}-${local.environment}"

  company     = "nrg"
  brand       = "ne-retail"
  project     = "core-network"
  environment = "stage"
  account     = "ne_retail_stage"

  vpc_options = {
    vpc_cidr_block       = "10.127.196.0/22",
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
        cidr = "10.127.197.240/28"
      },
      us-east-1b = {
        cidr = "10.127.199.240/28"
      }
    }
  }

  ####################
  # Project specific subnets
  ####################
  project_subnets = {
    public_app = {
      us-east-1a = {
        cidr = "10.127.196.0/25"
      },
      us-east-1b = {
        cidr = "10.127.198.0/25"
      }
    },
    private_app = {
      us-east-1a = {
        cidr = "10.127.197.0/25"
      },
      us-east-1b = {
        cidr = "10.127.199.0/25"
      }
    },
    private_db = {
      us-east-1a = {
        cidr = "10.127.197.192/27"
      },
      us-east-1b = {
        cidr = "10.127.199.192/27"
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
