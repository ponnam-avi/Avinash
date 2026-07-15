locals {

  aws_region = "us-east-1"
  #provider_role_arn = "arn:aws:iam::${var.aws_account_id}:role/TFC-${title(local.environment)}"
  provider_role_arn = "arn:aws:iam::${var.aws_account_id}:role/TFC"

  # CCoE Naming Standards
  ccoe_naming_standards = {
    site = "awue1"
    cloud_provider = "aw"
    env = lower(substr(local.environment, 0, 1))
  }

  # CCoE Mandatory Tags 
  # CCoE will add it to workspace and use those variables
  ccoe_mandatory_tags = {
    OWBusinessApplication = "nrg-aem"
    OWCostCenter          = "275057"
    OWCompanyCode         = "1315"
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
  brand       = "aem"
  project     = "core-network"
  environment = "dev"
  account     = basename(abspath(path.module))
  linux_ami   = "ami-090fa75af13c156b4"

  session_name = "svc-terraform-cloud-${local.environment}"

  vpc_options = {
    vpc_cidr_block       = "10.127.251.0/24", 
    instance_tenancy     = "default",
    enable_dns_support   = true,
    enable_dns_hostnames = true,
  }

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
        cidr = "10.127.251.240/28"
      }
    }
  }

  ####################
  #
  # Project specific subnets
  # TODO: Update following subnets with proper names and CIDR range.
  ####################
  project_subnets = {
    servers = {
      us-east-1a = {
        cidr = "10.127.251.224/28"
      }  
    }
    Loadbalancer = {
      us-east-1a = {
        cidr = "10.127.251.192/27"
      } 
    }
    LB = {
      us-east-1b = {
        cidr = "10.127.251.160/27"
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
