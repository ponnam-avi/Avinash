locals {

  aws_region = "us-east-1"

  aws_account_id = {
    nrg_sap_finance = "626199284241"
  }

  # CCoE Naming Standards
  ccoe_naming_standards = {
    site = "awu1"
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
  common_tags = merge(local.terraform_tags, local.project_tags, local.audit_tags)

  # Used in tagging resourcse
  common_name_prefix = "${local.company}-${local.project}-${local.environment}"

  # Create common name prefix that has specific project identifier instead of "core-network". Used in name of project specific resources, i.e. subnets
  sap_finance_common_name_prefix = "${local.company}-sap-finance-${local.environment}"

  company     = "nrg"
  brand       = "nrg"
  project     = "sap-finance"
  environment = "prod"
  account     = "nrg_sap_finance"

  vpc_options = {
    vpc_cidr_block       = "10.127.252.0/24",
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
        cidr = "10.127.252.112/28"
      },
      us-east-1b = {
        cidr = "10.127.252.240/28"
      }
    }
  }

  ####################
  # Project specific subnets
  ####################
  project_subnets = {
    app = {
      us-east-1a = {
        cidr = "10.127.252.0/28"
      },
      us-east-1b = {
        cidr = "10.127.252.128/28"
      }
    },
    db = {
      us-east-1a = {
        cidr = "10.127.252.16/28"
      },
      us-east-1b = {
        cidr = "10.127.252.144/28"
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
