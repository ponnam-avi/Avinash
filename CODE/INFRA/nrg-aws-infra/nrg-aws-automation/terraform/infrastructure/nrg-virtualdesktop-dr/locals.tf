locals {

  aws_region = "us-east-1"

  aws_account_id = {
    nrg-virtualdesktop-dr = "787205648225"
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

  # subnet breakdown https://www.davidc.net/sites/default/subnets/subnets.html?network=10.126.64.0&mask=18&division=31.3355d231

  # Create common name prefix that has specific project identifier instead of "core-network". Used in name of project specific resources, i.e. subnets
  nrg_virtualdesktop_dr_common_name_prefix = "${local.company}-nrg_virtualdesktop_dr-${local.environment}"

  company     = "nrg"
  brand       = "nrg"
  project     = "vdi-dr"
  environment = "prod"
  account     = "nrg-virtualdesktop-dr"

  vpc_options = {
    vpc_cidr_block       = "10.126.64.0/18",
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
        cidr = "10.126.127.240/28"
      }
    }
  }

  ####################
  # Project specific subnets
  ####################
  project_subnets = {
    vivint = {
      us-east-1a = {
        cidr = "10.126.80.0/20"
      }
    },
    corp = {
      us-east-1a = {
        cidr = "10.126.96.0/21"
      }
    },
    pci = {
      us-east-1a = {
        cidr = "10.126.104.0/21"
      }
    },
    mgmt = {
      us-east-1a = {
        cidr = "10.126.125.0/24"
      }
    },
    mgmt2 = {
      us-east-1a = {
        cidr = "10.126.126.0/24"
      }
    },
    dmz = {
      us-east-1a = {
        cidr = "10.126.127.192/28"
      }
    },
    nutanix = {
      us-east-1a = {
        cidr = "10.126.127.208/28"
      }
    },
    citrixvad = {
      us-east-1a = {
        cidr = "10.126.127.224/28"
      }
    },
    firewall = {
      us-east-1a = {
        cidr = "10.126.127.176/28"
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
  
  ####################
  # Project specific firewall rules
  ####################
  project_firewall_rules = {
      rules = {
        https = {
          priority = 5
          port = 443
        },
        dns = {
          priority = 6          
          port = 53
        },
        port_3009 = {
          priority = 7          
          port = 3009
        }                 
      }
  }
}
