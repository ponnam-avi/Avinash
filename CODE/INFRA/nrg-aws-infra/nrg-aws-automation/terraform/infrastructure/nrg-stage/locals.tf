locals {
  aws_region = "us-east-1"

  aws_account_id = {
    nrg_stage = "225754802699"
  }

  # CCoE Naming Standards
  ccoe_naming_standards = {
    site = "awu1"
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
  environment = "stage"
  account     = "nrg_stage"

  vpc_options = {
    vpc_cidr_block       = "10.119.64.0/18",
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
        cidr = "10.119.79.240/28"
      },
      us-east-1b = {
        cidr = "10.119.95.240/28"
      },
      us-east-1c = {
        cidr = "10.119.111.240/28"
      },
      us-east-1d = {
        cidr = "10.119.127.240/28"
      }
    }
  }

  ####################
  # Project specific subnets
  ####################

  # Weekly Summary Emails Project
  wse_subnets = {
    app = {
      us-east-1a = {
        cidr = "10.119.64.0/28"
      },
      us-east-1b = {
        cidr = "10.119.80.0/28"
      },
      us-east-1c = {
        cidr = "10.119.96.0/28"
      },
      us-east-1d = {
        cidr = "10.119.112.0/28"
      }
    }
  }


  ####################
  # Sitecore Project
  ####################
  sitecore_subnets = {
    dmz = {
      us-east-1a = {
        cidr = "10.119.64.16/28"
      },
      us-east-1b = {
        cidr = "10.119.80.16/28"
      },
      us-east-1c = {
        cidr = "10.119.96.16/28"
      },
      us-east-1d = {
        cidr = "10.119.112.16/28"
      }
    },
    app = {
      us-east-1a = {
        cidr = "10.119.64.32/27"
      },
      us-east-1b = {
        cidr = "10.119.80.32/27"
      },
      us-east-1c = {
        cidr = "10.119.96.32/27"
      },
      us-east-1d = {
        cidr = "10.119.112.32/27"
      }
    },
    solr = {
      us-east-1a = {
        cidr = "10.119.64.64/28"
      },
      us-east-1b = {
        cidr = "10.119.80.64/28"
      },
      us-east-1c = {
        cidr = "10.119.96.64/28"
      },
      us-east-1d = {
        cidr = "10.119.112.64/28"
      }
    },
    db = {
      us-east-1a = {
        cidr = "10.119.64.80/28"
      },
      us-east-1b = {
        cidr = "10.119.80.80/28"
      },
      us-east-1c = {
        cidr = "10.119.96.80/28"
      },
      us-east-1d = {
        cidr = "10.119.112.80/28"
      }
    }
  }

  ####################
  # AEM Project
  ####################
  aem_subnets = {
    dmz = {
      us-east-1a = {
        cidr = "10.119.65.32/28"
      },
      us-east-1b = {
        cidr = "10.119.81.32/28"
      }
    },
    app = {
      us-east-1a = {
        cidr = "10.119.65.0/27"
      },
      us-east-1b = {
        cidr = "10.119.81.0/27"
      }
    },
    spare1 = {
      us-east-1a = {
        cidr = "10.119.64.128/25"
      },
      us-east-1b = {
        cidr = "10.119.80.128/25"
      }
    },
    spare2 = {
      us-east-1a = {
        cidr = "10.119.65.48/28"
      },
      us-east-1b = {
        cidr = "10.119.81.48/28"
      }
    }
  }

  ####################
  # AEM MB Project
  ####################
  aem_mb_subnets = {
    dmz = {
      us-east-1c = {
        cidr = "10.119.97.0/28"
      },
      us-east-1d = {
        cidr = "10.119.113.0/28"
      }
    },
    app = {
      us-east-1c = {
        cidr = "10.119.97.32/27"

        
      },
      us-east-1d = {
        cidr = "10.119.113.32/27"
      }
    },
    spare = {
      us-east-1c = {
        cidr = "10.119.97.64/26"
      },
      us-east-1d = {
        cidr = "10.119.113.64/26"
      }
    }
  }

  ####################
  # Digital Api Project
  ####################
  
  
  api_subnets = {
    spare ={
      us-east-1a = {
        cidr = "10.119.65.128/26"
      },
      us-east-1b = {
        cidr = "10.119.81.128/26"
      },
      us-east-1c = {
        cidr = "10.119.97.128/26"
      },
      us-east-1d = {
        cidr = "10.119.113.128/26"
      }
    },
    app = {
      us-east-1a = {
        cidr = "10.119.65.192/26"
      },
      us-east-1b = {
        cidr = "10.119.81.192/26"
      },
      us-east-1c = {
        cidr = "10.119.97.192/26"
      },
      us-east-1d = {
        cidr = "10.119.113.192/26"
      }
    },
    db = {
      us-east-1a = {
        cidr = "10.119.66.0/27"
      },
      us-east-1b = {
        cidr = "10.119.82.0/27"
      },
      us-east-1c = {
        cidr = "10.119.98.0/27"
      },
      us-east-1d = {
        cidr = "10.119.114.0/27"

      }
    },
    cache = {
      us-east-1a = {
        cidr = "10.119.66.32/27"
      },
      us-east-1b = {
        cidr = "10.119.82.32/27"
      },
      us-east-1c = {
        cidr = "10.119.98.32/27"
      },
      us-east-1d = {
        cidr = "10.119.114.32/27"
      }
    },
    lb = {
      us-east-1a = {
        cidr = "10.119.66.64/27"
      },
      us-east-1b = {
        cidr = "10.119.82.64/27"
      },
      us-east-1c = {
        cidr = "10.119.98.64/27"
      },
      us-east-1d = {
        cidr = "10.119.114.64/27"
      }
    },
    vpc_interface = {
      us-east-1a = {
        cidr = "10.119.66.96/27"
      },
      us-east-1b = {
        cidr = "10.119.82.96/27"
      },
      us-east-1c = {
        cidr = "10.119.98.96/27"
      },
      us-east-1d = {
        cidr = "10.119.114.96/27"
      }
    }
  }

  # Unassigned spare subnets
  # c spare 10.119.96.128/25
  # c spare	10.119.97.48/28

  # d spare	10.119.112.128/25
  # d spare 10.119.113.48/28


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
