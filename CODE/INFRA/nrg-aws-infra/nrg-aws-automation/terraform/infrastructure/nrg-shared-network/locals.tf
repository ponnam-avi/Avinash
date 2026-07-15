locals {

  aws_region = "us-east-1"

  # TODO: Add new account id in the below table.
  aws_account_id = {
    shared_network        = "957172867324"
    cni_dev               = "304290274547"
    cni_stage             = "800960598020"
    cni_prod              = "093770558507"
    ee_dev                = "516766560851"
    ee_stage              = "193192731455"
    ee_prod               = "256785994672"
    gmd_dev               = "334511024431"
    nei_dev               = "869161966180"
    nei_prod              = "668134750218"
    nei_stage             = "630148108362"
    nrg_dev               = "637526694717"
    nrg_prod              = "696972039301"
    nrg_sandbox           = "584304440172"
    nrg_stage             = "225754802699"
    nrg_datalake_dev      = "125501863445"
    nrg_datalake_prod     = "558224281434"
    nrg_datalake_stage    = "330491591159"
    nrg_datalake_sandbox  = "688747297709"
    nrg_pci_prod          = "523045131764"
    nrg_core_identity     = "516897679176"
    reliant_dev           = "238455410366"
    reliant_prelive       = "906035210033"
    reliant_prod          = "712690437286"
    reliant_sandbox       = "750089980934"
    reliant_stage         = "954395512151"
    nrg_virtualdesktop_dr = "787205648225"
    nrg_sap_finance       = "626199284241"
    ne_retail_dev         = "389410116134"
    ne_retail_stage       = "709159888633"
    ne_retail_prod        = "115460861271"
    nrg_dehq_dev          = "883240998200"
    nrg_dehq_stage        = "130766781326"
    nrg_dehq_prod         = "746885600131"
    ###
    nrg_janis_dev         = "660325884560"
    nrg_archive           = "491492812201"
    nrg_ccoe_governance   = "270022030881"
    nrg_terraform_dev     = "538706154049"
    nrg_datalake_tools_dev  = "883342541022"
    nrg_datalake_tools_prod = "680359174418 "
    homeprotection_dev    = "490244157609"
    homeprotection_stage  = "729259867350"
    homeprotection_prod   = "484809419074"
    nrg_shared_infra_prod = "883476370907"
    nrg_shared_infra_dev  = "411441956033"
    cirro_dev             = "047901002920"
    cirro_stage           = "497209482968"
    cirro_prod            = "538625742682"
    de_canada_dev         = "193241385549"
    de_canada_stage       = "988316026609"
    de_canada_prelive     = "576696469393"
    de_canada_prod        = "512713925502"
    nrg_pci_dev           = "132995725112"
    nrg_pci_stage         = "014981965549"
    nrg_pci_prelive       = "273221498527"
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

  company     = "nrg"
  brand       = "nrg"
  project     = "core-network"
  environment = "prod"
  account     = "shared_network"

  nrg_network_cidr = "10.0.0.0/8"

  nrg_vpn_device_ip_address = {
    sky-exco-fw = "158.81.200.20"
  }

  vpc_options = {
    vpc_cidr_block       = "10.125.144.0/20",
    instance_tenancy     = "default",
    enable_dns_support   = true,
    enable_dns_hostnames = true,
  }

  transit_gateway = {
    amazon_side_asn                 = "64512"
    auto_accept_shared_attachments  = "enable"
    default_route_table_association = "disable"
    default_route_table_propagation = "disable"
    description                     = "NRG Shared Network Transit Gateway"
    dns_support                     = "enable"
    vpn_ecmp_support                = "enable"
  }

  #####################
  # Prefix List Map used for Direct Connect
  #
  # Note: Add each aws account and vpc/cidr in map. Used to dynamically generate prefix list. As migrated accounts increase,
  #       we will have to revist approach to consolidate accounts into larger CIDRs. (DCX quota of 20 prefixes per TGW)
  #####################
  transit_gateway_prefix_list = {
    reliant_sandbox = {
      cidr = "10.125.192.0/21"
    },
    nrg_datalake_dev = {
      cidr = "10.125.184.0/21"
    },
    nrg_datalake_dev2 = {
      cidr = "10.125.0.0/20"
    },
    network_10_124_128_0_17 = {
      cidr = "10.124.128.0/17"
    },
    network_10_125_0_0_16 = {
      cidr = "10.125.0.0/16"
    },
    network_10_126_0_0_16 = {
      cidr = "10.126.0.0/16"
    },
    network_10_127_192_0_19 = {
      cidr = "10.127.192.0/19"
    },
    network_10_127_224_0_20 = {
      cidr = "10.127.224.0/20"
    },
    network_10_127_240_0_21 = {
      cidr = "10.127.240.0/21"
    },
    network_10_127_248_0_24 = {
      cidr = "10.127.248.0/24"
    },
    network_10_127_249_0_24 = {
      cidr = "10.127.249.0/24"
    },
    network_10_127_250_0_24 = {
      cidr = "10.127.250.0/24"
    },
    network_10_127_251_0_24 = {
      cidr = "10.127.251.0/24"
    }
    network_10_127_184_0_21 = {
      cidr = "10.127.184.0/21"
    }
    network_10_127_207_0_24 = {
      cidr = "10.127.207.0/24"
    }
    network_10_127_206_0_24 = {
      cidr = "10.127.206.0/24"
    }
    network_10_127_205_0_24 = {
      cidr = "10.127.205.0/24"
    }
  }

  ####################
  # Direct Energy Direct Connect
  ####################
  direct_energy_direct_connect = {
    dx_gateway_id = "634a3c89-fc82-4df1-a915-d5c49e3398a8"
    dx_account_id = "046794939989"
  }

  ####################
  # NRG On-premise Domains
  ####################
  on_premise_domains_map = {
    "nrgenergy"    = "nrgenergy.com"
    "reinternal"   = "reinternal.com"
    "nrg"          = "nrg.com"
    "reliant"      = "reliant.com"
    "directenergy" = "na.directenergy.corp"
  }

  aws_domain = "nrgdigitalawscloud.com"

  ####################
  # NRG AD DNS Servers
  #
  # Note: Limiting to 6 Domain servers due to AWS Service Quota
  #       Selected DNS Servers on different network segments
  ####################
  domain_controllers_map = {
    "WNTTXDS05" = "10.141.220.53"
    "WNTTXDS06" = "10.141.220.54"
    "WNTTXDS07" = "10.141.219.53"
    "WNTTXDS08" = "10.141.219.54"
    "WNTNJDS01" = "10.145.220.13"
    "WNTNJDS02" = "10.145.220.14"
  }


  ####################
  # This list is exported as a Terraform output to be referenced by all projects to create the WAF. This is the curated list of NRG IPs 
  # to set on WAF ACL Rule NRG Network Managed IP List to set as WAF Rule
  ####################
  nrg_ip_list = {
    nrg_public_ips = [
      "158.81.128.0/24",
      "158.81.150.0/24",
      "158.81.152.0/24",
      "158.81.153.0/24",
      "158.81.192.0/23",
      "158.81.200.0/23",
      "158.81.208.0/23",
      "158.81.210.0/23"
    ],
    iboss_public_ips = [
      "149.19.42.26/32",
      "149.19.49.56/32",
      "149.19.43.115/32",
      "149.19.54.112/32",
      "163.120.64.30/32",
      "163.120.64.80/32",
      "163.120.64.84/32",
      "163.120.64.98/32",
      "163.120.64.123/32",
      "163.120.80.23/32",
      "163.120.80.55/32",
      "163.120.80.78/32",
      "163.120.80.99/32",
      "163.120.80.114/32",
      "163.120.80.153/32",
      "163.120.80.174/32"
    ],
    silverline_f5_ip_ranges = [
      "107.162.0.0/21",
      "107.162.104.0/23",
      "107.162.49.0/24",
      "107.162.56.0/22",
      "107.162.60.0/24",
      "107.162.96.0/21"
    ],
    zscaler_public_ips = [
      "165.225.0.0/17",
      "165.225.192.0/18",
      "185.46.212.0/22",
      "104.129.192.0/20"
    ]
  }

  ####################
  # Core Network subnets
  ####################
  core_network_subnets = {
    app = {
      us-east-1a = {
        cidr = "10.125.147.208/28"
      },
      us-east-1b = {
        cidr = "10.125.151.208/28"
      },
      us-east-1c = {
        cidr = "10.125.155.208/28"
      },
      us-east-1d = {
        cidr = "10.125.159.208/28"
      }
    },
    dns = {
      us-east-1a = {
        cidr = "10.125.147.224/28"
      },
      us-east-1b = {
        cidr = "10.125.151.224/28"
      },
      us-east-1c = {
        cidr = "10.125.155.224/28"
      },
      us-east-1d = {
        cidr = "10.125.159.224/28"
      }
    },
    transit_gateway = {
      us-east-1a = {
        cidr = "10.125.147.240/28"
      },
      us-east-1b = {
        cidr = "10.125.151.240/28"
      },
      us-east-1c = {
        cidr = "10.125.155.240/28"
      },
      us-east-1d = {
        cidr = "10.125.159.240/28"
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
#comment
