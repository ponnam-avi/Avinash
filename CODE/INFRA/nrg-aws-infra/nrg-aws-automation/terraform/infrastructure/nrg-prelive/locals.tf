locals {
  aws_region = "us-east-1"

  aws_account_id = {
    nrg_prelive = "388794519493"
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
  environment = "prelive"
  account     = "nrg_prelive"

  vpc_options = {
    vpc_cidr_block       = "10.122.0.0/18",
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
        cidr = "10.122.15.240/28"
      },
      us-east-1b = {
        cidr = "10.122.31.240/28"
      },
      us-east-1c = {
        cidr = "10.122.47.240/28"
      },
      us-east-1d = {
        cidr = "10.122.63.240/28"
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
        cidr = "10.122.0.0/28"
      },
      us-east-1b = {
        cidr = "10.122.16.0/28"
      },
      us-east-1c = {
        cidr = "10.122.32.0/28"
      },
      us-east-1d = {
        cidr = "10.122.48.0/28"
      }
    }
  }

  ####################
  # Sitecore Project
  ####################
  sitecore_subnets = {
    dmz = {
      us-east-1a = {
        cidr = "10.122.0.16/28"
      },
      us-east-1b = {
        cidr = "10.122.16.16/28"
      },
      us-east-1c = {
        cidr = "10.122.32.16/28"
      },
      us-east-1d = {
        cidr = "10.122.48.16/28"
      }
    },
    app = {
      us-east-1a = {
        cidr = "10.122.0.32/27"
      },
      us-east-1b = {
        cidr = "10.122.16.32/27"
      },
      us-east-1c = {
        cidr = "10.122.32.32/27"
      },
      us-east-1d = {
        cidr = "10.122.48.32/27"
      }
    },
    solr = {
      us-east-1a = {
        cidr = "10.122.0.64/28"
      },
      us-east-1b = {
        cidr = "10.122.16.64/28"
      },
      us-east-1c = {
        cidr = "10.122.32.64/28"
      },
      us-east-1d = {
        cidr = "10.122.48.64/28"
      }
    },
    db = {
      us-east-1a = {
        cidr = "10.122.0.80/28"
      },
      us-east-1b = {
        cidr = "10.122.16.80/28"
      },
      us-east-1c = {
        cidr = "10.122.32.80/28"
      },
      us-east-1d = {
        cidr = "10.122.48.80/28"
      }
    }
  }

  ####################
  # AEM Project
  ####################
  aem_subnets = {
    app = {
      us-east-1a = {
        cidr = "10.122.1.0/27"
      },
      us-east-1b = {
        cidr = "10.122.17.0/27"
      }
    },
    dmz = {
      us-east-1a = {
        cidr = "10.122.1.32/28"
      },
      us-east-1b = {
        cidr = "10.122.17.32/28"
      }
    }
  }

  ####################
  # AEM MB Project
  ####################
  aem_mb_subnets = {
    dmz = {
      us-east-1c = {
        cidr = "10.122.33.0/28"
      },
      us-east-1d = {
        cidr = "10.122.49.0/28"
      }
    },
    app = {
      us-east-1c = {
        cidr = "10.122.33.32/27"
      },
      us-east-1d = {
        cidr = "10.122.49.32/27"
      }
    }
  }
  
  ####################
  # Digital Api Project
  ####################
  
  
  api_subnets = {
    spare ={
      us-east-1a = {
        cidr = "10.122.1.128/26"
      },
      us-east-1b = {
        cidr = "10.122.17.128/26"
      },
      us-east-1c = {
        cidr = "10.122.33.128/26"
      },
      us-east-1d = {
        cidr = "10.122.49.128/26"
      }
    },
    app = {
      us-east-1a = {
        cidr = "10.122.1.192/26"
      },
      us-east-1b = {
        cidr = "10.122.17.192/26"
      },
      us-east-1c = {
        cidr = "10.122.33.192/26"
      },
      us-east-1d = {
        cidr = "10.122.49.192/26"
      }
    },
    db = {
      us-east-1a = {
        cidr = "10.122.2.0/27"
      },
      us-east-1b = {
        cidr = "10.122.18.0/27"
      },
      us-east-1c = {
        cidr = "10.122.34.0/27"
      },
      us-east-1d = {
        cidr = "10.122.50.0/27"

      }
    },
    cache = {
      us-east-1a = {
        cidr = "10.122.2.32/27"
      },
      us-east-1b = {
        cidr = "10.122.18.32/27"
      },
      us-east-1c = {
        cidr = "10.122.34.32/27"
      },
      us-east-1d = {
        cidr = "10.122.50.32/27"
      }
    },
    lb = {
      us-east-1a = {
        cidr = "10.122.2.64/27"
      },
      us-east-1b = {
        cidr = "10.122.18.64/27"
      },
      us-east-1c = {
        cidr = "10.122.34.64/27"
      },
      us-east-1d = {
        cidr = "10.122.50.64/27"
      }
    },
    vpc_interface = {
      us-east-1a = {
        cidr = "10.122.2.96/27"
      },
      us-east-1b = {
        cidr = "10.122.18.96/27"
      },
      us-east-1c = {
        cidr = "10.122.34.96/27"
      },
      us-east-1d = {
        cidr = "10.122.50.96/27"
      }
    }
  }
  

  # Unassigned spare subnets
  # a spare 10.124.240.160/27
  # a spare 10.124.240.192/28
  # b spare 10.124.244.160/27
  # b spare 10.124.244.192/28

  #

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
  interface_vpc_endpoints = toset(["logs", "sqs", "sns", "xray", "rds", "ecr.api", "ecr.dkr", "secretsmanager"])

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
