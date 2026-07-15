locals {

  aws_region = "us-east-1"

  aws_account_id = {
    cni_dev = "304290274547"
  }

  # CCoE Naming Standards
  ccoe_naming_standards = {
    site = "awu1"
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
  common_tags = merge(local.terraform_tags, local.project_tags, local.audit_tags)

  # Used in tagging resourcse
  common_name_prefix = "${local.company}-${local.brand}-${local.project}-${local.environment}"

  # Create common name prefix that has specific project identifier instead of "core-network". Used in name of project specific resources, i.e. subnetsf
  businessapi_common_name_prefix = "${local.company}-${local.brand}-businessapi-${local.environment}"


  company     = "nrg"
  brand       = "cni"
  project     = "core-network"
  environment = "dev"
  account     = "cni_dev"

  vpc_options = {
    vpc_cidr_block       = "10.125.176.0/21",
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
        cidr = "10.125.177.240/28"
      },
      us-east-1b = {
        cidr = "10.125.179.240/28"
      },
      us-east-1c = {
        cidr = "10.125.181.240/28"
      },
      us-east-1d = {
        cidr = "10.125.183.240/28"
      }
    }
  }

  ####################
  # Project specific subnets
  ####################
  businessapi_subnets = {
    app = {
      us-east-1a = {
        cidr = "10.125.176.0/28"
      },
      us-east-1b = {
        cidr = "10.125.178.0/28"
      }
    },
    app2 = {
      us-east-1a = {
        cidr = "10.125.176.16/28"
      },
      us-east-1b = {
        cidr = "10.125.178.16/28"
      },
      us-east-1c = {
        cidr = "10.125.180.16/28"
      },
      us-east-1d = {
        cidr = "10.125.182.16/28"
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
