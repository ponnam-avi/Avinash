locals {
  aws_region = "us-east-1"

  aws_account_id = {
    nrg_prod = "696972039301"
  }

  # CCoE Naming Standards
  ccoe_naming_standards = {
    site           = "awu1"
    cloud_provider = "aw"
  }

  # CCoE Mandatory Tags
  ccoe_mandatory_tags = {
    OWBusinessApplication = "nrg-ccoe"
    OWCostCenter          = "275374"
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

  # Create common name prefix that has specific project identifier instead of "core-network". Used in name of project specific resources, i.e. subnets

  # Weekly Summary Emails Project
  wse_common_name_prefix = "${local.company}-${local.brand}-retailchoice-${local.environment}"

  # Sitecore Microsites Project
  sitecore_common_name_prefix = "${local.company}-${local.brand}-sitecore-${local.environment}"

  # api Project
  api_common_name_prefix = "${local.company}-${local.brand}-api-${local.environment}"

  # AEM Project (Adobe Experience Manager) resources
  aem_common_name_prefix = "${local.company}-${local.brand}-aem-${local.environment}"
  #aem_software_folder    = "aem/software"
  aem_premium_brand_software_folder = "aem/premium-brand/software"
  aem_multi_brand_software_folder = "aem/multi-brand/software"

  company     = "nrg"
  brand       = "nrg"
  project     = "core-network"
  environment = "prod"
  account     = "nrg_prod"

  vpc_options = {
    vpc_cidr_block       = "10.116.128.0/18",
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
        cidr = "10.116.143.240/28"
      },
      us-east-1b = {
        cidr = "10.116.159.240/28"
      },
      us-east-1c = {
        cidr = "10.116.175.240/28"
      },
      us-east-1d = {
        cidr = "10.116.191.240/28"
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
        cidr = "10.116.128.0/28"
      },
      us-east-1b = {
        cidr = "10.116.144.0/28"
      },
      us-east-1c = {
        cidr = "10.116.160.0/28"
      },
      us-east-1d = {
        cidr = "10.116.176.0/28"
      }
    }
  }

  ####################
  # Sitecore Project
  ####################
  sitecore_subnets = {
    dmz = {
      us-east-1a = {
        cidr = "10.116.128.16/28"
      },
      us-east-1b = {
        cidr = "10.116.144.16/28"
      },
      us-east-1c = {
        cidr = "10.116.160.16/28"
      },
      us-east-1d = {
        cidr = "10.116.176.16/28"
      }
    },
    app = {
      us-east-1a = {
        cidr = "10.116.128.32/27"
      },
      us-east-1b = {
        cidr = "10.116.144.32/27"
      },
      us-east-1c = {
        cidr = "10.116.160.32/27"
      },
      us-east-1d = {
        cidr = "10.116.176.32/27"
      }
    },
    solr = {
      us-east-1a = {
        cidr = "10.116.128.64/28"
      },
      us-east-1b = {
        cidr = "10.116.144.64/28"
      },
      us-east-1c = {
        cidr = "10.116.160.64/28"
      },
      us-east-1d = {
        cidr = "10.116.176.64/28"
      }
    },
    db = {
      us-east-1a = {
        cidr = "10.116.128.80/28"
      },
      us-east-1b = {
        cidr = "10.116.144.80/28"
      },
      us-east-1c = {
        cidr = "10.116.160.80/28"
      },
      us-east-1d = {
        cidr = "10.116.176.80/28"
      }
    }
  }

  ####################
  # AEM Project
  ####################
  aem_subnets = {
    dmz = {
      us-east-1a = {
        cidr = "10.116.129.32/28"
      },
      us-east-1b = {
        cidr = "10.116.145.32/28"
      }
    },
    app = {
      us-east-1a = {
        cidr = "10.116.129.0/27"
      },
      us-east-1b = {
        cidr = "10.116.145.0/27"
      }
    },
    spare1 = {
      us-east-1a = {
        cidr = "10.116.128.128/25"
      },
      us-east-1b = {
        cidr = "10.116.144.128/25"
      }
    },
    spare2 = {
      us-east-1a = {
        cidr = "10.116.129.48/28"
      },
      us-east-1b = {
        cidr = "10.116.145.48/28"
      }
    }
  }

  ####################
  # AEM MB Project
  ####################
  aem_mb_subnets = {
    dmz = {
      us-east-1c = {
        cidr = "10.116.161.0/28"
      },
      us-east-1d = {
        cidr = "10.116.177.0/28"
      }
    },
    app = {
      us-east-1c = {
        cidr = "10.116.161.32/27"
      },
      us-east-1d = {
        cidr = "10.116.177.32/27"
      }
    },
    spare = {
      us-east-1c = {
        cidr = "10.116.161.64/26"
      },
      us-east-1d = {
        cidr = "10.116.177.64/26"
      }
    }
  }

    ####################
  # Digital Api Project
  ####################
  
  
  api_subnets = {
    spare ={
      us-east-1a = {
        cidr = "10.116.129.128/26"
      },
      us-east-1b = {
        cidr = "10.116.145.128/26"
      },
      us-east-1c = {
        cidr = "10.116.161.128/26"
      },
      us-east-1d = {
        cidr = "10.116.177.128/26"
      }
    },
    app = {
      us-east-1a = {
        cidr = "10.116.129.192/26"
      },
      us-east-1b = {
        cidr = "10.116.145.192/26"
      },
      us-east-1c = {
        cidr = "10.116.161.192/26"
      },
      us-east-1d = {
        cidr = "10.116.177.192/26"
      }
    },
    db = {
      us-east-1a = {
        cidr = "10.116.130.0/27"
      },
      us-east-1b = {
        cidr = "10.116.146.0/27"
      },
      us-east-1c = {
        cidr = "10.116.162.0/27"
      },
      us-east-1d = {
        cidr = "10.116.178.0/27"

      }
    },
    cache = {
      us-east-1a = {
        cidr = "10.116.130.32/27"
      },
      us-east-1b = {
        cidr = "10.116.146.32/27"
      },
      us-east-1c = {
        cidr = "10.116.162.32/27"
      },
      us-east-1d = {
        cidr = "10.116.178.32/27"
      }
    },
    lb = {
      us-east-1a = {
        cidr = "10.116.130.64/27"
      },
      us-east-1b = {
        cidr = "10.116.146.64/27"
      },
      us-east-1c = {
        cidr = "10.116.162.64/27"
      },
      us-east-1d = {
        cidr = "10.116.178.64/27"
      }
    },
    vpc_interface = {
      us-east-1a = {
        cidr = "10.116.130.96/27"
      },
      us-east-1b = {
        cidr = "10.116.146.96/27"
      },
      us-east-1c = {
        cidr = "10.116.162.96/27"
      },
      us-east-1d = {
        cidr = "10.116.178.96/27"
      }
    }
  }
  


  # Unassigned spare subnets
  # c spare 10.116.160.128/25
  # c spare 10.116.161.16/28

  # d spare 10.116.176.128/25
  # d spare 10.116.177.16/28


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
