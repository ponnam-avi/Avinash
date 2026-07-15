locals {

  aws_region = "us-east-1"

  aws_account_id = {
    nrg_dehq_dev = "883240998200"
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
    OWCompanyCode         = ""
    OWCostCenter          = ""
    OWBusinessApplication = "nrg-dehq"
    OWRegion              = "us-east-1"
  }

  # Merge tag maps into common_tags used on all resources
  common_tags = merge(local.terraform_tags, local.project_tags, local.audit_tags, local.org_wide_tags)

  # Used in tagging resourcse
  common_name_prefix = "${local.company}-${local.brand}-${local.project}-${local.environment}"

  # Create common name prefix that has specific project identifier instead of "core-network". Used in name of project specific resources, i.e. subnets
  nrg_dehq_common_name_prefix = "${local.company}-${local.brand}-${local.environment}"

  company     = "nrg"
  brand       = "dehq"
  project     = "core-network"
  environment = "dev"
  account     = "nrg_dehq_dev"

  nrg_network_cidr = "10.0.0.0/8"

  vpc_options = {
    vpc_cidr_block       = "10.127.224.0/22",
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
        cidr = "10.127.227.160/28"
      },
      us-east-1b = {
        cidr = "10.127.227.176/28"
      },
      us-east-1c = {
        cidr = "10.127.227.192/28"
      },
      us-east-1d = {
        cidr = "10.127.227.208/28"
      },
      us-east-1e = {
        cidr = "10.127.227.224/28"
      },
      us-east-1f = {
        cidr = "10.127.227.240/28"
      }

    }
  }

  ####################
  # Project specific subnets
  ####################
  project_subnets = {
    lambda = {
      us-east-1a = {
        cidr = "10.127.224.0/28"
      },
      us-east-1b = {
        cidr = "10.127.224.16/28"
      },
      us-east-1c = {
        cidr = "10.127.224.32/28"
      },
      us-east-1d = {
        cidr = "10.127.224.48/28"
      },
      us-east-1e = {
        cidr = "10.127.224.64/28"
      },
      us-east-1f = {
        cidr = "10.127.224.80/28"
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
