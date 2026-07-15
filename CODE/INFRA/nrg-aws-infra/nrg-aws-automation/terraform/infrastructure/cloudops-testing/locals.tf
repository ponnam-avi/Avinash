locals {
      
  aws_region = "us-east-1"

  aws_account_id = {
    cloudops_testing    = "048010989249"
    cloudops_testing_spoke = "428915472314"
  }

  # CCoE Naming Standards
  ccoe_naming_standards = {
    site = "awue1"
    cloud_provider = "aw"
    env = lower(substr(local.environment, 0, 1))
  }

  # CCoE Mandatory Tags
  ccoe_mandatory_tags = {
    OWBusinessApplication = "nrg-infra"
    OWCostCenter          = "168864"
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

  company     = "nrg"
  brand       = "nrg"
  project     = "cloudops"
  environment = "stage"
  account     = "cloudops-testing"
  linux_ami   = "ami-0b5eea76982371e91"

  nrg_network_cidr = "10.0.0.0/8"

  nrg_vpn_device_ip_address = {
    sky-exco-fw = "158.81.200.20"
  }

  vpc_options = {
    vpc_cidr_block       = "172.25.16.128/25",
    instance_tenancy     = "default",
    enable_dns_support   = true,
    enable_dns_hostnames = true
  }

  transit_gateway = {
    amazon_side_asn                 = "64512"
    auto_accept_shared_attachments  = "enable"
    default_route_table_association = "disable"
    default_route_table_propagation = "disable"
    description                     = "NRG CloudOps Testing Transit Gateway"
    dns_support                     = "enable"
    vpn_ecmp_support                = "enable"
  }

  ####################
  # Core Network subnets
  ####################
  core_network_subnets = {
    az1a = {
      us-east-1a = {
        cidr = "172.25.16.128/26"
      }
    },
    az1b = {
      us-east-1b = {
        cidr = "172.25.16.192/27"
      }
    },
    spare = {
      us-east-1a = {
        cidr = "172.25.16.224/28"
      }
    },
    transit_gateway = {
      us-east-1a = {
        cidr = "172.25.16.240/28"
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