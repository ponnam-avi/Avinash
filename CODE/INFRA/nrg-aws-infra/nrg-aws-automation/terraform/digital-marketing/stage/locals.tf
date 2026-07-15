locals {
  aws_account_id = {
    digital_marketing = "863429051581"
  }

  aws_region = "us-east-1"

  # CCoE Naming Standards
  ccoe_naming_standards = {
    site           = "awu1"
    cloud_provider = "aw"
  }

  # CCoE Mandatory Tags
  ccoe_mandatory_tags = {
    "nrg:BusinessApp"  = "Web-AWS-Reliant"
    "nrg:CostCenter"   = "177501"
    "nrg:CompanyCode"  = "00006"
    "nrg:Region"       = local.aws_region
    "nrg:Environment"  = local.environment
    "nrg:DataPriority" = "private"
  }

  # Insert Terraform metadata tags to better track resources managed by Terraform.
  terraform_tags = {
    "nrg:TerraformWorkspace" = terraform.workspace
  }


  company     = "nrg"
  brand       = "nrg"
  account     = "digital_marketing_stage"
  project     = "marketing"
  environment = "stage"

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

  # Used in tagging resource
  common_name_prefix   = "${local.company}-${local.brand}-${local.project}-${local.environment}"
  root_domain          = "nrgdigitalawscloud.com"
  zone_prefix          = replace(local.account, "_", "-")
  nrg_network_cidr     = "10.0.0.0/8"


  # Map of external SSL certificates used to import into ACM to create certs. These certs are stored in the nrg-shared-network AWS account.
  external_ssl_certs = {
    stg_wheelock_nrg_com_cert= {
      certificate_body  = nonsensitive(data.aws_secretsmanager_secret_version.stg_wheelock_nrg_com_cert_body.secret_string)
      certificate_chain = nonsensitive(data.aws_secretsmanager_secret_version.stg_wheelock_nrg_com_cert_chain.secret_string)
      private_key       = nonsensitive(data.aws_secretsmanager_secret_version.stg_wheelock_nrg_com_cert_private_key.secret_string)
    },
    stg_leads_nrg_com_cert = {
      certificate_body  = nonsensitive(data.aws_secretsmanager_secret_version.stg_leads_nrg_com_cert_body.secret_string)
      certificate_chain = nonsensitive(data.aws_secretsmanager_secret_version.stg_leads_nrg_com_cert_chain.secret_string)
      private_key       = nonsensitive(data.aws_secretsmanager_secret_version.stg_leads_nrg_com_cert_private_key.secret_string)
    }
  }

 # CloudFront domain/alias lists 
 
  wheelock_external_domains = [
    "stg-wheelock.nrg.com"
  ]

  marketing_microsites_external_domains = [
    "stg-leads.nrg.com",
    "stg2-trackingcodes.myreliant.com",
    "stg-static.myreliant.com",
    "stg-billcredit.myreliant.com",
    "stg-google.myreliant.com",
    "stg-cmp.myreliant.com",
    "stg-google.greenmountainenergy.com",
    "stg-www.reliantcep.com",
    "stg-scholarship.myreliantenergy.com",
    "stg-www.reliantrealtorreferral.com",
    "stg-backend.reliantcep.com",
    "stg-backend-cmp.myreliant.com"
  ]


  # marketing_microsites_external_domain = "marketing.${local.zone_prefix}.${local.external_leads_root_domain}"
  # wheelock_external_domain             = "wheelock.${local.zone_prefix}.${local.external_wheelock_root_domain}"



  digital_marketing_svc = {

    autoscale_config = {
      availability_zone_count = 4
      min_capacity            = 1
      max_capacity            = 2
      web_port_http           = 80
      web_port_https          = 443
      target_type             = "ip"
      health_check_interval   = "30"
      health_check_path       = "/"
      healthy_threshold       = "3"
      unhealthy_threshold     = "2"
      ssl_policy              = "ELBSecurityPolicy-FS-1-2-Res-2020-10"
    }
  }

  digital_marketing_alb_security_group_map = {
    
    /* http = {
      port        = 80
      protocol    = "tcp"
      description = "Allow HTTP traffic"
    },  */
    https = {
      port        = 443
      protocol    = "tcp"
      description = "Allow HTTPS traffic"
    }
  }
  
  # Maps ECS services to ALB target group settings, Used for security groups, target groups, and ALB routing.

  target_group_config = {
    # Wheelock
    /*     "stg-wheelock.nrg.com" = {
      tg_name     = "wheelock-nrg-tg"
      port        = 3738
      protocol    = "HTTP"
      target_type = "ip"
      health_check = {
        healthy_threshold   = 2
        unhealthy_threshold = 2
        interval            = 60
        timeout             = 30
        port                = 3738
        path                = "/"
        protocol            = "HTTP"
        matcher             = "200"
      }
    } */

    # Marketing Microsites
     /* "stg-leads.nrg.com" = {
      tg_name     = "leads-nrg-tg"
      port        = 3740
      protocol    = "HTTP"
      target_type = "ip"
      health_check = {
        healthy_threshold   = 2
        unhealthy_threshold = 2
        interval            = 60
        timeout             = 30
        port                = 3740
        path                = "/"
        protocol            = "HTTP"
        matcher             = "200"
      }
    } */

    "stg2-trackingcodes.myreliant.com" = {
      priority    = 104
      tg_name     = "trackingcodes-myreliant-tg-v2"
      port        = 3744
      protocol    = "HTTP"
      target_type = "ip"
      health_check = {
        healthy_threshold   = 2
        unhealthy_threshold = 2
        interval            = 60
        timeout             = 30
        port                = 3744
        path                = "/"
        protocol            = "HTTP"
        matcher             = "200"
      }
    }

    /* "stg-static.myreliant.com" = {
      tg_name     = "static-myreliant-tg"
      port        = 3746
      protocol    = "HTTP"
      target_type = "ip"
      health_check = {
        healthy_threshold   = 2
        unhealthy_threshold = 2
        interval            = 60
        timeout             = 30
        port                = 3746
        path                = "/"
        protocol            = "HTTP"
        matcher             = "200"
      }
    }

    "stg-billcredit.myreliant.com" = {
      tg_name     = "billcredit-myreliant-tg"
      port        = 3748
      protocol    = "HTTP"
      target_type = "ip"
      health_check = {
        healthy_threshold   = 2
        unhealthy_threshold = 2
        interval            = 60
        timeout             = 30
        port                = 3748
        path                = "/"
        protocol            = "HTTP"
        matcher             = "200"
      }
    }

    "stg-google.myreliant.com" = {
      tg_name     = "google-myreliant-tg"
      port        = 3750
      protocol    = "HTTP"
      target_type = "ip"
      health_check = {
        healthy_threshold   = 2
        unhealthy_threshold = 2
        interval            = 60
        timeout             = 30
        port                = 3750
        path                = "/"
        protocol            = "HTTP"
        matcher             = "200"
      }
    } */

    "stg-cmp.myreliant.com" = {
      priority    = 102
      tg_name     = "cmp-myreliant-tg"
      port        = 3754
      protocol    = "HTTP"
      target_type = "ip"
      health_check = {
        healthy_threshold   = 2
        unhealthy_threshold = 2
        interval            = 60
        timeout             = 30
        port                = 3754
        path                = "/"
        protocol            = "HTTP"
        matcher             = "200"
      }
    }

    /*"stg-google.greenmountainenergy.com" = {
      tg_name     = "google-gme-tg"
      port        = 3756
      protocol    = "HTTP"
      target_type = "ip"
      health_check = {
        healthy_threshold   = 2
        unhealthy_threshold = 2
        interval            = 60
        timeout             = 30
        port                = 3756
        path                = "/"
        protocol            = "HTTP"
        matcher             = "200"
      }
    } */

    "stg-www.reliantcep.com" = {
      priority    = 103
      tg_name     = "reliantcep-tg"
      port        = 3758
      protocol    = "HTTP"
      target_type = "ip"
      health_check = {
        healthy_threshold   = 2
        unhealthy_threshold = 2
        interval            = 60
        timeout             = 30
        port                = 3758
        path                = "/"
        protocol            = "HTTP"
        matcher             = "200"
      }
    }

    /* "stg-scholarship.myreliantenergy.com" = {
      tg_name     = "scholarship-myreliant-tg"
      port        = 3760
      protocol    = "HTTP"
      target_type = "ip"
      health_check = {
        healthy_threshold   = 2
        unhealthy_threshold = 2
        interval            = 60
        timeout             = 30
        port                = 3760
        path                = "/"
        protocol            = "HTTP"
        matcher             = "200"
      }
    }

    "stg-www.reliantrealtorreferral.com" = {
      tg_name     = "reliantrealtoreferral-tg"
      port        = 3762
      protocol    = "HTTP"
      target_type = "ip"
      health_check = {
        healthy_threshold   = 2
        unhealthy_threshold = 2
        interval            = 60
        timeout             = 30
        port                = 3762
        path                = "/"
        protocol            = "HTTP"
        matcher             = "200"
      }
    }  */

    "stg-backend.reliantcep.com" = {
      priority    = 100
      tg_name     = "backend-reliantcep-tg"
      port        = 3770
      protocol    = "HTTP"
      target_type = "ip"
      health_check = {
        healthy_threshold   = 2
        unhealthy_threshold = 2
        interval            = 60
        timeout             = 30
        port                = 3770
        path                = "/health"
        protocol            = "HTTP"
        matcher             = "200"
      }
    }

    "stg-backend-cmp.myreliant.com" = {
      priority    = 101
      tg_name     = "backend-cmp-myreliant-tg"
      port        = 3772
      protocol    = "HTTP"
      target_type = "ip"
      health_check = {
        healthy_threshold   = 2
        unhealthy_threshold = 2
        interval            = 60
        timeout             = 30
        port                = 3772
        path                = "/"
        protocol            = "HTTP"
        matcher             = "200"
      }
    } 
  }

  # List of applications used to generate secrets, SAM artifacts, and static asset folders in S3

  digital_marketing_apps = toset([
    # "wheelock",
    # "leads",
    "trackingcodes",
    # "static",
    # "billcredit",
    # "google",
    "cmp",
    # "gme",
    "cep",
    # "scholarship",
    # "reliantrealtoreferral",
    "backend-cep",
    "backend-cmp",
  ])

  ops_bucket_name                                       = "${local.ccoe_naming_standards.site}-s3-${local.environment}-${local.brand}-digital-marketing-ops-assets"
  s3_marketing_microsites_ops_config_folder             = "marketing_microsites/stage"
  s3_wheelock_ops_config_folder                         = "wheelock/stage"
  sam_bucket_wheelock_folder_path                       = "wheelock"
  sam_bucket_marketing_microsites_folder_path           = "marketing_microsites"
  marketing_microsites_static_assets_s3_folder_path     = "marketing_microsites"
  Wheelock_static_assets_s3_folder_path                 = "wheelock"

  additional_lae_map = {
    wheelock = {
      OpsBucketName = local.ops_bucket_name,
      OpsBucketPath = "${local.s3_wheelock_ops_config_folder}"
    },

    marketing = {
      OpsBucketName = local.ops_bucket_name,
      OpsBucketPath = "${local.s3_marketing_microsites_ops_config_folder}"
    },
  }

  ecs_cluster_capacity_providers = {
    available_providers = ["FARGATE", "FARGATE_SPOT"]
    default_provider    = "FARGATE_SPOT"
    default_base        = 1
    default_weight      = 4
  }

  # Used in Cross-Account-Role module
  policy_type = "Service"

  s3_read_actions       = ["s3:Get*"]
  s3_getobject_actions  = ["s3:GetObject"]
  s3_listbucket_actions = ["s3:ListBucket"]
  s3_write_actions = [
    "s3:DeleteObject*",
    "s3:PutObject*",
    "s3:AbortMultipartUpload",
    "s3:putObjectAcl"
  ]

  lb_actions = [
    "elasticloadbalancing:CreateTargetGroup",
    "elasticloadbalancing:RegisterTargets",
    "elasticloadbalancing:SetIpAddressType"
  ]

  route53_read_actions = [
    "route53:ListHostedZones",
    "route53:ListHostedZonesByName"
  ]

  route53_manage_actions = [
    "route53:ChangeResourceRecordSets",
    "route53:GetHostedZone"
  ]

  autoscalegroup_lifecycle_actions = [
    "autoscaling:CompleteLifecycleAction"
  ]

  autoscalegroup_manage_actions = [
    "autoscaling:EnterStandBy",
    "autoscaling:ExitStandBy",
    "autoscaling:UpdateAutoScalingGroup"
  ]

  autoscalegroup_read_actions = [
    "autoscaling:DescribeAutoScalingGroups"
  ]

  iam_pass_role_actions = [
    "iam:PassRole"
  ]

  environment_account_managed_policies = [
    "service-role/AWSLambdaBasicExecutionRole",
    "service-role/AWSLambdaVPCAccessExecutionRole",
    "AWSXRayDaemonWriteAccess"
  ]

  cloudwatch_log_write_actions = [
    "logs:CreateLogGroup",
    "logs:CreateLogStream",
    "logs:PutLogEvents",
    "logs:DescribeLogStreams"
  ]

  lambda_actions = [
    "lambda:DeleteFunction",
    "lambda:InvokeFunction",
    "lambda:ListVersionsByFunction"
  ]

  elastic_container_registry_read_actions = [
    "ecr:GetAuthorizationToken",
    "ecr:BatchCheckLayerAvailability",
    "ecr:GetDownloadUrlForLayer",
    "ecr:BatchGetImage"
  ]
  secrets_manager_read_actions = [
    "secretsmanager:DescribeSecret",
    "secretsmanager:GetRandomPassword",
    "secretsmanager:GetSecretValue",
    "secretsmanager:ListSecrets"
  ]

  ssm_read_actions = [
    "ssm:GetParameter",
    "ssm:GetParameters",
    "ssm:GetParametersByPath",
    "ssm:DescribeParameters"
  ]
  
  secrets_manager_write_actions = [
    "secretsmanager:CreateSecret",
    "secretsmanager:DeleteSecret",
    "secretsmanager:PutSecretValue"
  ]

  rds_digital_marketing_cluster = {
    engine                  = "aurora-mysql"
    engine_mode             = "provisioned"
    engine_version          = "8.0.mysql_aurora.3.09.0"
    backup_retention_period = 7
    preferred_backup_window = "15:30-17:29"
    family                  = "aurora-mysql8.0"
    instance_class          = "db.serverless"
    instance_count          = 2
    availability_zone_count = 3
    skip_final_snapshot     = true
    storage_encrypted       = true
    logs_to_send_cloudwatch = ["audit", "error", "general"]
    ca_cert_identifier      = "rds-ca-rsa4096-g1"
    apply_immediately       = true

    scaling_config = {
      min_capacity = 2  # Minimum number of Aurora capacity units (ACUs)
      max_capacity = 16 # Maximum number of Aurora capacity units (ACUs)
    }
  }

  rds_proxy = {
    debug_logging       = false
    engine_family       = "MYSQL"
    idle_client_timeout = 1800
    require_tls         = true
    connection_pool_config = {
      connection_borrow_timeout    = 120
      init_query                   = ""
      max_connections_percent      = 100
      max_idle_connections_percent = 100
      session_pinning_filters      = []
    }
  }
  

  rds_cluster_cep_db_credentials = {
    "username" : "cep_user"
    "password" : random_password.digital_marketing_cep_password.result
  }

  rds_cluster_tcg_db_credentials = {
    "username" : "tcg_user"
    "password" : random_password.digital_marketing_tcg_password.result
  }

  rds_cluster_cmp_db_credentials = {
    "username" : "cmp_user"
    "password" : random_password.digital_marketing_cmp_password.result
  }


  
  digital_marketing_admin_secrets = {
    "rds_master_username" : "digital_marketing_master"
    "rds_master_password" : random_password.master_db_password.result
    "rds_dba_username" : "digital_marketing_app_dba"
    "rds_dba_password" : random_password.digital_marketing_dba_password.result
  }

  
  # Placeholder to set global DB cluster parameters
  rds_cluster_parameters = [
    {
      name         = "server_audit_logging",
      value        = 1,
      apply_method = "immediate"
    }
  ]

  rds_db_parameters = [
    {
      name         = "max_connections",
      value        = "100",
      apply_method = "immediate"
    },
    {
      name         = "general_log",
      value        = 1,
      apply_method = "immediate"
    }
  ]
}
