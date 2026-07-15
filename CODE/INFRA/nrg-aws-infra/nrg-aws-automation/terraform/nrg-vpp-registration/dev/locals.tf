locals {

  aws_region  = "us-east-1"
  company     = "nrg"
  brand       = "vpp"
  project     = "registration"
  environment = "dev"
  account     = "nrg-vpp-registration-dev"
  outputs     = data.terraform_remote_state.nrg_dev_infrastructure_workspace.outputs
  nrg_network_cidr = "10.0.0.0/8"
  
  # Used as common identifier
  common_name_prefix = "${local.company}-${local.brand}-${local.project}-${local.environment}"

  aws_account_id = {
    nrg-vpp-registration-dev = "533267072225"
  }

  # CCoE Naming Standards
  ccoe_naming_standards = {
    site           = "awue1"
    cloud_provider = "aw"
    env            = lower(substr(local.environment, 0, 1))
  }

  ####################### EC2 Instance ##############################################################

  vpp-reg-dev-webserver = {
    instance_ami   = "ami-0fe630eb857a6ec83"
    instance_type  = "t2.xlarge"
    app_subnet_1a  = element(values(local.outputs.app_subnets), 0)
    key_name       = "reg_cred"
  }

  ####################### ECS Cluster ###############################################################

  vpp-reg-dev-ecs = {
    name                = "vpp-registration-dev-ecs-cluster"
    memory              = 1024
    capacity_providers  = ["FARGATE"]
    container_definition_params = jsonencode([{
      name              = "vpp-registration-dev-container",
      image             = data.aws_ecr_image.ecr_latest_image.image_uri,
      portMappings      = [
        {
          containerPort = 80
          hostPort      = 80
        },
        {
          containerPort = 443
          hostPort      = 443
        },
        {
          containerPort = 1521
          hostPort      = 1521
        }
      ],
      restartPolicy     = false
      # ],
      # environmentFiles  = [
      #   {
      #     type  = "s3"
      #     value = "environment.env"
      #   }
      # ]
    }])
  }

  ############################## DB Instance AWS RDS MySQL ##########################################

  vpp_reg_dev_rdsinstance = {
    // Required
    allocated_storage     = 100
    engine                = "oracle-se2"
    instance_class        = "db.t3.small"

    // Required for Oracle
    license_model         = "license-included"

    // Optional
    identifier            = "${local.common_name_prefix}-dbinstance"
    engine_version        = "19.0.0.0.ru-2024-10.rur-2024-10.r1"
    storage_type          = "gp3"
    max_storage_size      = 100
    backup_retention      = 7
    backup_window         = "08:00-09:59"
    maintenance_window    = "Sun:10:00-Sun:11:59"
    multi_az              = false
    db_subnet_1a          = element(values(local.outputs.db_subnets), 0) // "subnet-0ee590cf06d13b362"
    db_subnet_1b          = element(values(local.outputs.db_subnets), 1) // "subnet-061b2bf8d4d27e5c7"
    availability_zone     = "us-east-1a"
    port                  = 1521
  }
}


 