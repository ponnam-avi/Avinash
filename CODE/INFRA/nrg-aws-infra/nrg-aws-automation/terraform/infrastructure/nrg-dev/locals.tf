locals {
  aws_region = "us-east-1"

  aws_account_id = {
    nrg_dev = "637526694717"
  }

  # CCoE Naming Standards
  ccoe_naming_standards = {
    site           = "awu1"
    cloud_provider = "aw"
  }

  # CCoE Mandatory Tags
  ccoe_mandatory_tags = {
    OWBusinessApplication = "TBD"
    OWCostCenter          = "177501"
    OWCompanyCode         = "121"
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

  # Weekly Summary Emails Project
  wse_common_name_prefix = "${local.company}-${local.brand}-retailchoice-${local.environment}"

  # Sitecore Microsites Project
  sitecore_common_name_prefix = "${local.company}-${local.brand}-sitecore-${local.environment}"

  # api Project
  api_common_name_prefix = "${local.company}-${local.brand}-api-${local.environment}"

  # AEM Project (Adobe Experience Manager)
  aem_common_name_prefix            = "${local.company}-${local.brand}-aem-${local.environment}"
  aem_premium_brand_software_folder = "aem/premium-brand/software"
  aem_multi_brand_software_folder = "aem/multi-brand/software"

  company     = "nrg"
  brand       = "nrg"
  project     = "core-network"
  environment = "dev"
  account     = "nrg_dev"

  vpc_options = {
    vpc_cidr_block       = "10.124.240.0/20",
    instance_tenancy     = "default",
    enable_dns_support   = true,
    enable_dns_hostnames = true,
  }

  # CloudWatch Log Group Configurations
  log_group = {
    default_retention = 14
  }

  ####################
  # Core Network subnets
  ####################
  core_network_subnets = {
    transit_gateway = {
      us-east-1a = {
        cidr = "10.124.243.240/28"
      },
      us-east-1b = {
        cidr = "10.124.247.240/28"
      },
      us-east-1c = {
        cidr = "10.124.251.240/28"
      },
      us-east-1d = {
        cidr = "10.124.255.240/28"
      }
    }
  }

  ####################
  # Project specific subnets
  ####################

  ####################
  # Weekly Summary Emails Project
  ####################
  wse_subnets = {
    app = {
      us-east-1a = {
        cidr = "10.124.240.0/28"
      },
      us-east-1b = {
        cidr = "10.124.244.0/28"
      },
      us-east-1c = {
        cidr = "10.124.248.0/28"
      },
      us-east-1d = {
        cidr = "10.124.252.0/28"
      }
    }
  }

  ####################
  # Sitecore Project
  ####################
  sitecore_subnets = {
    dmz = {
      us-east-1a = {
        cidr = "10.124.240.16/28"
      },
      us-east-1b = {
        cidr = "10.124.244.16/28"
      },
      us-east-1c = {
        cidr = "10.124.248.16/28"
      },
      us-east-1d = {
        cidr = "10.124.252.16/28"
      }
    },
    app = {
      us-east-1a = {
        cidr = "10.124.240.32/27"
      },
      us-east-1b = {
        cidr = "10.124.244.32/27"
      },
      us-east-1c = {
        cidr = "10.124.248.32/27"
      },
      us-east-1d = {
        cidr = "10.124.252.32/27"
      }
    },
    solr = {
      us-east-1a = {
        cidr = "10.124.240.64/28"
      },
      us-east-1b = {
        cidr = "10.124.244.64/28"
      },
      us-east-1c = {
        cidr = "10.124.248.64/28"
      },
      us-east-1d = {
        cidr = "10.124.252.64/28"
      }
    },
    db = {
      us-east-1a = {
        cidr = "10.124.240.80/28"
      },
      us-east-1b = {
        cidr = "10.124.244.80/28"
      },
      us-east-1c = {
        cidr = "10.124.248.80/28"
      },
      us-east-1d = {
        cidr = "10.124.252.80/28"
      }
    }
  }

  ####################
  # AEM Project
  ####################
  aem_subnets = {
    app = {
      us-east-1a = {
        cidr = "10.124.240.96/27"
      },
      us-east-1b = {
        cidr = "10.124.244.96/27"
      }
    },
    dmz = {
      us-east-1a = {
        cidr = "10.124.240.128/28"
      },
      us-east-1b = {
        cidr = "10.124.244.128/28"
      }
    }
  }

  ####################
  # AEM MB Project
  ####################
  aem_mb_subnets = {
    dmz = {
      us-east-1c = {
        cidr = "10.124.248.192/28"
      },
      us-east-1d = {
        cidr = "10.124.252.192/28"
      }
    },
    app = {
      us-east-1c = {
        cidr = "10.124.248.160/27"
      },
      us-east-1d = {
        cidr = "10.124.252.160/27"
      }
    }
  }
  
  ####################
  # Digital Api Project
  ####################
  
  
  api_subnets = {
    spare ={
      us-east-1a = {
        cidr = "10.124.242.0/26"
      },
      us-east-1b = {
        cidr = "10.124.246.0/26"
      },
      us-east-1c = {
        cidr = "10.124.250.0/26"
      },
      us-east-1d = {
        cidr = "10.124.254.0/26"
      }
    },
    app = {
      us-east-1a = {
        cidr = "10.124.242.64/26"
      },
      us-east-1b = {
        cidr = "10.124.246.64/26"
      },
      us-east-1c = {
        cidr = "10.124.250.64/26"
      },
      us-east-1d = {
        cidr = "10.124.254.64/26"
      }
    },
    db = {
      us-east-1a = {
        cidr = "10.124.242.128/27"
      },
      us-east-1b = {
        cidr = "10.124.246.128/27"
      },
      us-east-1c = {
        cidr = "10.124.250.128/27"
      },
      us-east-1d = {
        cidr = "10.124.254.128/27"

      }
    },
    cache = {
      us-east-1a = {
        cidr = "10.124.242.160/27"
      },
      us-east-1b = {
        cidr = "10.124.246.160/27"
      },
      us-east-1c = {
        cidr = "10.124.250.160/27"
      },
      us-east-1d = {
        cidr = "10.124.254.160/27"
      }
    },
    lb = {
      us-east-1a = {
        cidr = "10.124.242.192/27"
      },
      us-east-1b = {
        cidr = "10.124.246.192/27"
      },
      us-east-1c = {
        cidr = "10.124.250.192/27"
      },
      us-east-1d = {
        cidr = "10.124.254.192/27"
      }
    },
    vpc_interface = {
      us-east-1a = {
        cidr = "10.124.242.224/27"
      },
      us-east-1b = {
        cidr = "10.124.246.224/27"
      },
      us-east-1c = {
        cidr = "10.124.250.224/27"
      },
      us-east-1d = {
        cidr = "10.124.254.224/27"
      }
    }
  }
  

  # Unassigned spare subnets
  # a spare 10.124.240.160/27
  # a spare 10.124.240.192/28
  # b spare 10.124.244.160/27
  # b spare 10.124.244.192/28

  ## adding a comment here, as ADO is acting up and won't take the commit.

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

  gateway_vpc_endpoints = toset(["dynamodb"])
  interface_vpc_endpoints = toset(["logs", "sqs", "sns", "xray", "rds", "ecr.api", "ecr.dkr" ])

  # Security Group Map for SGs
  app_security_group_map = {
    http = {
      port        = 80
      protocol    = "tcp"
      description = "Allow HTTP traffic"
    },
    https = {
      port        = 443
      protocol    = "tcp"
      description = "Allow HTTPS traffic"
    }
  }

  nrg_network_cidr = "10.0.0.0/8"
}
