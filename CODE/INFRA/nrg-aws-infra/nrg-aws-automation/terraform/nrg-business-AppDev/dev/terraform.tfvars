aws_region = "us-east-2"
env        = "dev"
orgname    = "nrg"

# --- Networking (Provided by CCOE) ---
# ACTION: Replace placeholder VPC and Subnet IDs with actual values for the 'dev' environment.
vpc_id          = "vpc-07b25158710449403"
private_subnets = ["subnet-07f9e086f8e148771", "subnet-087e0f97a59e276e2", "subnet-028f15a2593c0f877"]
public_subnets  = ["subnet-00e60f24b7b165c30", "subnet-0dae9306184d0a677"]

existing_common_ec2_role_name = "UbuntuInstanceRole" # Replace with the actual value
existing_common_ec2_profile_name = "UbuntuInstanceProfile"

# --- EC2 Instance Definitions ---
# ACTION: Replace all 'ami-*-placeholder' values with actual AMI IDs for 'us-east-1'.
# ACTION: Verify 'dev-nrg-privatesubinst' and 'dev-nrg-publicsubinst' key pairs exist in 'us-east-1'.
# NOTE: Subnet selection uses 'subnet_index'. Be aware this is sensitive to the order of subnets in the lists above.

private_servers = {
  mysql = {
    ami             = "ami-04b634b604f8bc5a2"
    instance_type   = "m5.8xlarge"
    subnet_index    = 0
    key_name        = "dev-nrg-privatesubinst"
    security_groups = ["mysql-sg", "app-monitoring-rules", "vpc-inbound-sg"]
    auto_start_stop = true 
  },
  postgresql = {
    ami             = "ami-0ad245d6af905615b"
    instance_type   = "m5.4xlarge"
    subnet_index    = 0
    key_name        = "dev-nrg-privatesubinst"
    security_groups = ["postgresql-sg", "app-monitoring-rules", "vpc-inbound-sg"] 
    auto_start_stop = true
  },
  metrics = {
    ami             = "ami-0c80f66f07c193aab"
    instance_type   = "m5.xlarge"
    subnet_index    = 0
    key_name        = "dev-nrg-privatesubinst"
    security_groups = ["metrics-sg", "app-monitoring-rules"] 
    auto_start_stop = true
  },
  ems = {
    ami             = "ami-0d59dbdfee0c12469"
    instance_type   = "m5.xlarge"
    subnet_index    = 0
    key_name        = "dev-nrg-privatesubinst"
    security_groups = ["ems-sg", "app-monitoring-rules"]
    auto_start_stop = true
  },
  regui = {
    ami             = "ami-0cc1cbdd8651d9593"
    instance_type   = "m5.xlarge"
    subnet_index    = 0
    key_name        = "dev-nrg-privatesubinst"
    security_groups = ["regui-sg", "app-monitoring-rules"]
    auto_start_stop = true
  },
  csmerge = {
    ami             = "ami-0e056a5f3c5f4928b"
    instance_type   = "m5.xlarge"
    subnet_index    = 0
    key_name        = "dev-nrg-privatesubinst"
    security_groups = ["csmerge-sg","app-monitoring-rules"] 
    auto_start_stop = true
  },
  drapi = {
    ami             = "ami-0253e0fae429e15ca"
    instance_type   = "t3.medium"
    subnet_index    = 0
    key_name        = "dev-nrg-privatesubinst"
    security_groups = ["drapi-sg"] 
    auto_start_stop = true
  }
}

public_servers = {
  regcom = {
    ami             = "ami-060e823ca833ef037"
    instance_type   = "m4.xlarge"
    subnet_index    = 1 # Index into public_subnets
    key_name        = "dev-nrg-publicsubinst"
    allocate_eip    = true
    security_groups = ["regcom-sg", "app-monitoring-rules", "vpc-inbound-sg" ] 
    auto_start_stop = true
  },
  ercot = {
    ami             = "ami-05e54ec8f4a99c671"
    instance_type   = "t3.medium"
    subnet_index    = 1 # Index into public_subnets
    key_name        = "dev-nrg-publicsubinst"
    allocate_eip    = true
    security_groups = ["ercot-sg", "app-monitoring-rules", "vpc-inbound-sg"] 
    auto_start_stop = true
  }
}

application_servers = {
  crm = {
    instances = {
      crm1 = {
        ami             = "ami-0abd51ed7717af7c7"
        instance_type   = "m5.xlarge"
        subnet_index    = 1 # Index into private_subnets
        key_name        = "dev-nrg-privatesubinst"
        az              = "us-east-1a"
        security_groups = ["crm-sg", "app-monitoring-rules"] 
        auto_start_stop = true
      },
      crm2 = {
        ami             = "ami-0abd51ed7717af7c7"
        instance_type   = "m5.xlarge"
        subnet_index    = 2 # Index into private_subnets
        key_name        = "dev-nrg-privatesubinst"
        az              = "us-east-1b"
        security_groups = ["crm-sg", "app-monitoring-rules"] 
        auto_start_stop = true
      }
    },
    lb = {
      name            = "dev-nrg-crm-lb"
      type            = "application"
      scheme          = "internal"
      listener_port   = 80
      security_groups = ["crm-lb-sg"] # Standardized key - OK
      # ADDED: Example Health Check configuration (adjust path etc. as needed)
      health_check = {
        path                = "/" # ACTION: Verify/Update health check path
        interval            = 30
        timeout             = 5
        healthy_threshold   = 2
        unhealthy_threshold = 2
        matcher             = "200"
      }
    }
  },
  clover = {
    instances = {
      clover1 = {
        ami             = "ami-0ee07e677a9adacca"
        instance_type   = "m5.4xlarge"
        subnet_index    = 1 # Index into private_subnets
        key_name        = "dev-nrg-privatesubinst"
        az              = "us-east-1a"
        security_groups = ["clover-sg"] # Standardized key - OK
        auto_start_stop = true
      },
      clover2 = {
        ami             = "ami-0ee07e677a9adacca"
        instance_type   = "m5.4xlarge"
        subnet_index    = 2 # Index into private_subnets
        key_name        = "dev-nrg-privatesubinst"
        az              = "us-east-1b"
        security_groups = ["clover-sg"] # Standardized key - OK
        auto_start_stop = true
      }
    },
    lb = {
      name            = "dev-nrg-clover-lb"
      type            = "application"
      scheme          = "internal"
      listener_port   = 8080
      security_groups = ["clover-lb-sg"] # Standardized key - OK
      # ADDED: Example Health Check configuration (adjust path etc. as needed)
      health_check = {
        path                = "/health" # ACTION: Verify/Update health check path
        interval            = 30
        timeout             = 5
        healthy_threshold   = 3
        unhealthy_threshold = 3
        matcher             = "200"
      }
    }
  },
  ldaphaproxy = {
    instances = {
      ldaphaproxy1 = {
        ami             = "ami-0c845c1662aa87c78"
        instance_type   = "t3.medium"
        subnet_index    = 1 # Index into private_subnets
        key_name        = "dev-nrg-privatesubinst"
        az              = "us-east-1a"
        security_groups = ["ldaphaproxy-sg", "app-monitoring-rules"] # Standardized key - OK
        auto_start_stop = true
      },
      ldaphaproxy2 = {
        ami             = "ami-0c845c1662aa87c78"
        instance_type   = "t3.medium"
        subnet_index    = 2 # Index into private_subnets
        key_name        = "dev-nrg-privatesubinst"
        az              = "us-east-1b"
        security_groups = ["ldaphaproxy-sg", "app-monitoring-rules"] # Standardized key - OK
        auto_start_stop = true
      }
    },
    lb = {
      name            = "dev-nrg-ldaphaproxy-lb"
      type            = "network" # NLB
      scheme          = "internal"
      listener_port   = 389
      # security_groups omitted correctly for NLB
      # ADDED: Example Health Check configuration (NLB uses TCP/HTTP/HTTPS checks)
      health_check = {
        protocol            = "TCP" # Or HTTP/HTTPS if applicable on a different port
        interval            = 30
        healthy_threshold   = 3
        unhealthy_threshold = 3
        # path, matcher, timeout are not used for TCP checks
      }
    }
  }
}

# --- EFS Definition ---
efs = {
  name = "dev-nrg-efs"
  mount_targets = [
    { az = "us-east-1a", subnet_index = 0 },
    { az = "us-east-1b", subnet_index = 1 },
    { az = "us-east-1c", subnet_index = 2 }
  ]
}

# --- RDS Definition ---
rds_config = {
  name           = "dev-nrg-rds-db"
  instance_class = "db.t3.medium"
  engine         = "mysql"
  storage        = 450
  # ACTION: Add optional RDS configurations if needed (e.g., engine_version, multi_az=false)
  engine_version = "8.0.40"
  multi_az       = true
  auto_start_stop = true
}

db_username = "admin"
# ACTION: CRITICAL - Replace placeholder with a secure method (Secrets Manager data source or TF_VAR env var).
db_password = "dev-db-password-needs-changing"

rds_security_groups = ["rds-access-sg"] 

# --- Security Group Definitions ---
security_groups = {

  # --- Instance SGs ---
  "app-monitoring-rules" = {
    name        = "dev-nrg-app-monitoring-rules"
    description = "SG for REGUI instances"
    ingress = [{ from_port = 9000, to_port = 9003, protocol = "tcp", cidr_blocks = ["10.127.253.0/24"] },
               {from_port = 9000, to_port = 9000, protocol = "tcp", cidr_blocks = ["10.127.253.0/24"]}
    ] 
    egress = [{ description = "Allow all outbound", from_port = 0, to_port = 0, protocol = "-1", cidr_blocks = ["0.0.0.0/0"] }]
  },
  "vpc-inbound-sg" = {
    name        = "dev-nrg-vpc-inbound-sg"
    description = "SG for Metrics instances"
    ingress = [{ from_port = 80, to_port = 80, protocol = "tcp", cidr_blocks = ["10.127.253.0/24"] },
               {from_port = 443, to_port = 443, protocol = "tcp", cidr_blocks = ["10.127.253.0/24"]},
               {from_port = -1, to_port = -1, protocol = "icmp", cidr_blocks = ["10.127.253.0/24"]},
               {from_port = 22, to_port = 22, protocol = "tcp", cidr_blocks = ["10.127.253.0/24"]},
               {from_port = 10050, to_port = 10050, protocol = "tcp", cidr_blocks = ["10.127.254.53/32"]},
               {from_port = 8080, to_port = 8080, protocol = "tcp", cidr_blocks = ["10.127.253.0/24"]},
               {from_port = 22, to_port = 22, protocol = "tcp", cidr_blocks = ["10.127.253.0/24"]}
    ] 
    egress      = [{ description = "Allow all outbound", from_port = 0, to_port = 0, protocol = "-1", cidr_blocks = ["0.0.0.0/0"] }]
  },
  "mysql-sg" = {
    name        = "dev-nrg-mysql-sg"
    description = "Allow MySQL traffic from specific app tiers"
    ingress     = [{ description = "Allow Instances to connect to MySQL", from_port = 3306, to_port = 3306, protocol = "tcp", cidr_blocks = ["10.127.253.0/24"] }] 
    egress      = [{ description = "Allow all outbound", from_port = 0, to_port = 0, protocol = "-1", cidr_blocks = ["0.0.0.0/0"] }]
  },
  "postgresql-sg" = {
    name        = "dev-nrg-postgresql-sg"
    description = "Allow PostgreSQL traffic from specific app tiers"
    ingress     = [{ from_port = 5432, to_port = 5432, protocol = "tcp", cidr_blocks = ["10.127.253.0/24"] }] 
    egress      = [{ description = "Allow all outbound", from_port = 0, to_port = 0, protocol = "-1", cidr_blocks = ["0.0.0.0/0"] }]
  },
  "metrics-sg" = {
    name        = "dev-nrg-metrics-sg"
    description = "SG for Metrics instances"
    ingress = [{ from_port = 80, to_port = 80, protocol = "tcp", cidr_blocks = ["10.127.253.0/24"] },
               {from_port = 443, to_port = 443, protocol = "tcp", cidr_blocks = ["10.127.253.0/24"]},
               {from_port = -1, to_port = -1, protocol = "icmp", cidr_blocks = ["10.127.253.0/24"]},
               {from_port = 22, to_port = 22, protocol = "tcp", cidr_blocks = ["10.127.253.0/24"]},
               {from_port = 10050, to_port = 10050, protocol = "tcp", cidr_blocks = ["10.127.254.53/32"]},
               {from_port = 8080, to_port = 8080, protocol = "tcp", cidr_blocks = ["10.127.253.0/24"]},
               {from_port = 22, to_port = 22, protocol = "tcp", cidr_blocks = ["10.127.253.0/24"]}
    ] 
    egress      = [{ description = "Allow all outbound", from_port = 0, to_port = 0, protocol = "-1", cidr_blocks = ["0.0.0.0/0"] }]
  },
  "ems-sg" = {
    name        = "dev-nrg-ems-sg"
    description = "SG for EMS instances"
    ingress = [{ from_port = 80, to_port = 80, protocol = "tcp", cidr_blocks = ["10.127.253.0/24"] },
               {from_port = 443, to_port = 443, protocol = "tcp", cidr_blocks = ["10.127.253.0/24"]},
               {from_port = -1, to_port = -1, protocol = "icmp", cidr_blocks = ["10.127.253.0/24"]},
               {from_port = 22, to_port = 22, protocol = "tcp", cidr_blocks = ["10.127.253.0/24"]},
               {from_port = 10050, to_port = 10050, protocol = "tcp", cidr_blocks = ["10.127.254.53/32"]},
               {from_port = 8080, to_port = 8080, protocol = "tcp", cidr_blocks = ["10.127.253.0/24"]},
               {from_port = 22, to_port = 22, protocol = "tcp", cidr_blocks = ["10.127.253.0/24"]}
    ] 
    egress      = [{ description = "Allow all outbound", from_port = 0, to_port = 0, protocol = "-1", cidr_blocks = ["0.0.0.0/0"] }]
  },
  "regui-sg" = {
    name        = "dev-nrg-regui-sg"
    description = "SG for REGUI instances"
    ingress = [{ from_port = 80, to_port = 80, protocol = "tcp", cidr_blocks = ["10.127.253.0/24"] },
               {from_port = 443, to_port = 443, protocol = "tcp", cidr_blocks = ["10.127.253.0/24"]},
               {from_port = -1, to_port = -1, protocol = "icmp", cidr_blocks = ["10.127.253.0/24"]},
               {from_port = 22, to_port = 22, protocol = "tcp", cidr_blocks = ["10.127.253.0/24"]},
               {from_port = 10050, to_port = 10050, protocol = "tcp", cidr_blocks = ["10.127.254.53/32"]},
               {from_port = 8080, to_port = 8080, protocol = "tcp", cidr_blocks = ["10.127.253.0/24"]},
               {from_port = 22, to_port = 22, protocol = "tcp", cidr_blocks = ["10.127.253.0/24"]}
    ] 
    egress      = [{ description = "Allow all outbound", from_port = 0, to_port = 0, protocol = "-1", cidr_blocks = ["0.0.0.0/0"] }]
  },
  "csmerge-sg" = {
    name        = "dev-nrg-csmerge-sg"
    description = "SG for CSMerge instances"
    ingress = [{ from_port = 80, to_port = 80, protocol = "tcp", cidr_blocks = ["10.127.253.0/24"] },
               {from_port = 443, to_port = 443, protocol = "tcp", cidr_blocks = ["10.127.253.0/24"]},
               {from_port = -1, to_port = -1, protocol = "icmp", cidr_blocks = ["10.127.253.0/24"]},
               {from_port = 22, to_port = 22, protocol = "tcp", cidr_blocks = ["10.127.253.0/24"]},
               {from_port = 10050, to_port = 10050, protocol = "tcp", cidr_blocks = ["10.127.254.53/32"]},
               {from_port = 8080, to_port = 8080, protocol = "tcp", cidr_blocks = ["10.127.253.0/24"]},
               {from_port = 22, to_port = 22, protocol = "tcp", cidr_blocks = ["10.127.253.0/24"]}
    ]
    egress      = [{ description = "Allow all outbound", from_port = 0, to_port = 0, protocol = "-1", cidr_blocks = ["0.0.0.0/0"] }]
  },
  "drapi-sg" = {
    name        = "dev-nrg-drapi-sg"
    description = "SG for DrApi instances"
    ingress = [{ from_port = 80, to_port = 80, protocol = "tcp", cidr_blocks = ["10.127.253.0/24"] },
               {from_port = 443, to_port = 443, protocol = "tcp", cidr_blocks = ["10.127.255.0/24"]},
               {from_port = -1, to_port = -1, protocol = "icmp", cidr_blocks = ["10.127.253.0/24"]},
               {from_port = 22, to_port = 22, protocol = "tcp", cidr_blocks = ["10.127.253.0/24"]},
               {from_port = 10050, to_port = 10050, protocol = "tcp", cidr_blocks = ["10.127.254.53/32"]},
               {from_port = 8080, to_port = 8080, protocol = "tcp", cidr_blocks = ["10.127.253.0/24"]},
               {from_port = 22, to_port = 22, protocol = "tcp", cidr_blocks = ["10.127.253.0/24"]},
               {from_port = 22, to_port = 22, protocol = "tcp", cidr_blocks = ["10.127.255.0/24"]},
               {from_port = 80, to_port = 80, protocol = "tcp", security_group_keys = ["csmerge-sg"] }
    ]
    egress      = [{ description = "Allow all outbound", from_port = 0, to_port = 0, protocol = "-1", cidr_blocks = ["0.0.0.0/0"] }]
  },
  "regcom-sg" = {
    name        = "dev-nrg-regcom-sg"
    description = "SG for REGCOM public instances"
    ingress = [{ from_port = 80, to_port = 80, protocol = "tcp", cidr_blocks = ["0.0.0.0/0"] },
               {from_port = 443, to_port = 443, protocol = "tcp", cidr_blocks = ["0.0.0.0/0"]},
               {from_port = 80, to_port = 80, protocol = "tcp", ipv6_cidr_blocks = ["::/0"]},
               {from_port = 443, to_port = 443, protocol = "tcp", ipv6_cidr_blocks = ["::/0"]}
    ]
    egress      = [{ description = "Allow all outbound", from_port = 0, to_port = 0, protocol = "-1", cidr_blocks = ["0.0.0.0/0"] }]
  },
  "ercot-sg" = {
    name        = "dev-nrg-ercot-sg"
    description = "SG for ERCOT public instances"
    ingress = [{ from_port = 80, to_port = 80, protocol = "tcp", cidr_blocks = ["104.40.16.232/32"] },
               {from_port = 443, to_port = 443, protocol = "tcp", cidr_blocks = ["158.81.192.224/27"]},
               {from_port = 443, to_port = 443, protocol = "tcp", cidr_blocks = ["158.81.210.224/27"]},
               {from_port = 443, to_port = 443, protocol = "tcp", cidr_blocks = ["40.125.66.203/32"]},
               {from_port = 443, to_port = 443, protocol = "tcp", cidr_blocks = ["104.40.26.218/32"]},
               {from_port = 80, to_port = 80, protocol = "tcp", cidr_blocks = ["158.81.210.224/27"]}
    ]
    egress      = [{ description = "Allow all outbound", from_port = 0, to_port = 0, protocol = "-1", cidr_blocks = ["0.0.0.0/0"] }]
  },

  # --- Application Tier SGs ---
  "crm-sg" = {
    name        = "dev-nrg-crm-sg"
    description = "Allow traffic to CRM instances only from CRM LB"
    ingress = [{ from_port = 80, to_port = 80, protocol = "tcp", cidr_blocks = ["10.127.253.0/24"] },
               {from_port = 443, to_port = 443, protocol = "tcp", cidr_blocks = ["10.127.253.0/24"]},
               {from_port = -1, to_port = -1, protocol = "icmp", cidr_blocks = ["10.127.253.0/24"]},
               {from_port = 22, to_port = 22, protocol = "tcp", cidr_blocks = ["10.127.253.0/24"]},
               {from_port = 10050, to_port = 10050, protocol = "tcp", cidr_blocks = ["10.127.254.53/32"]},
               {from_port = 8080, to_port = 8080, protocol = "tcp", cidr_blocks = ["10.127.253.0/24"]},
               {from_port = 22, to_port = 22, protocol = "tcp", cidr_blocks = ["10.127.253.0/24"]}
    ]
    egress      = [{ description = "Allow all outbound", from_port = 0, to_port = 0, protocol = "-1", cidr_blocks = ["0.0.0.0/0"] }]
  },
  "clover-sg" = {
    name        = "dev-nrg-clover-sg"
    description = "Allow traffic to Clover instances only from Clover LB"
    ingress = [{ from_port = 7800, to_port = 7800, protocol = "tcp", cidr_blocks = ["10.127.253.0/24"] },
               {from_port = 10501, to_port = 10501, protocol = "tcp", cidr_blocks = ["10.127.253.0/24"]}
    ]
    egress      = [{ description = "Allow all outbound", from_port = 0, to_port = 0, protocol = "-1", cidr_blocks = ["0.0.0.0/0"] }]
  },
  "ldaphaproxy-sg" = {
    name        = "dev-nrg-ldaphaproxy-sg"
    description = "Allow LDAP traffic to LDAP/HAProxy instances from clients/NLB"
    ingress = [{ from_port = 80, to_port = 80, protocol = "tcp", cidr_blocks = ["10.127.253.0/24"] },
               {from_port = 443, to_port = 443, protocol = "tcp", cidr_blocks = ["10.127.253.0/24"]},
               {from_port = -1, to_port = -1, protocol = "icmp", cidr_blocks = ["10.127.253.0/24"]},
               {from_port = 22, to_port = 22, protocol = "tcp", cidr_blocks = ["10.127.253.0/24"]},
               {from_port = 10050, to_port = 10050, protocol = "tcp", cidr_blocks = ["10.127.254.53/32"]},
               {from_port = 8080, to_port = 8080, protocol = "tcp", cidr_blocks = ["10.127.253.0/24"]},
               {from_port = 22, to_port = 22, protocol = "tcp", cidr_blocks = ["10.127.253.0/24"]},
               {from_port = 389, to_port = 389, protocol = "tcp", cidr_blocks = ["10.127.253.0/24"]}
    ]
    egress      = [{ description = "Allow all outbound", from_port = 0, to_port = 0, protocol = "-1", cidr_blocks = ["0.0.0.0/0"] }]
  },

  # --- Load Balancer SGs (Only for ALBs) ---
  "crm-lb-sg" = {
    name        = "dev-nrg-crm-lb-sg"
    description = "Allow HTTP traffic to CRM ALB from internal clients"
    ingress     = [{ description = "Allow HTTP from internal clients", from_port = 80, to_port = 80, protocol = "tcp", cidr_blocks = ["10.127.253.0/24"] }] # TODO: Refine CIDR or use specific source SGs
    egress      = [{ description = "Allow all outbound", from_port = 0, to_port = 0, protocol = "-1", cidr_blocks = ["0.0.0.0/0"] }]
  },
  "clover-lb-sg" = {
    name        = "dev-nrg-clover-lb-sg"
    description = "Allow App traffic to Clover ALB from internal clients"
    ingress     = [{ description = "Allow App traffic from internal clients", from_port = 8080, to_port = 8080, protocol = "tcp", cidr_blocks = ["10.127.253.0/24"] }] # TODO: Refine CIDR or use specific source SGs
    egress      = [{ description = "Allow all outbound", from_port = 0, to_port = 0, protocol = "-1", cidr_blocks = ["0.0.0.0/0"] }]
  },

  # --- Service SGs ---
  "efs-sg" = {
    name        = "dev-nrg-efs-sg"
    description = "Allow NFS traffic to EFS from specific EC2 instances"
    ingress     = [{ description = "Allow NFS from App/Data tiers", from_port = 2049, to_port = 2049, protocol = "tcp", security_group_keys = ["crm-sg", "clover-sg"  /* add others */ ] }] # TODO: List ALL SG keys that need EFS access
    egress      = [{ description = "Allow all outbound", from_port = 0, to_port = 0, protocol = "-1", cidr_blocks = ["0.0.0.0/0"] }]
  },
  "rds-access-sg" = {
    name        = "dev-nrg-rds-access-sg"
    description = "Allow DB traffic to RDS from specific EC2 instances"
    ingress = [{ from_port = 3306, to_port = 3306, protocol = "tcp", cidr_blocks = ["76.31.108.133/32"] },
               {from_port = 3306, to_port = 3306, protocol = "tcp", cidr_blocks = ["10.127.253.0/24"]},
               {from_port = 3306, to_port = 3306, protocol = "tcp", cidr_blocks = ["10.127.255.0/24"]}
    ]
    egress      = [{ description = "Allow all outbound", from_port = 0, to_port = 0, protocol = "-1", cidr_blocks = ["0.0.0.0/0"] }]
  }
}

# --- Common Tags ---
# ACTION: Consider making OWEnvironment/OWRegion dynamic using var.env/var.aws_region in main.tf/locals.tf if desired.
common_tags = {
  OWEnvironment       = "DEV"
  OWCompanyCode       = "2614"
  OWCostCenter        = "204256"
  OWResourceName      = "AWS" # Consider making more specific
  OWBusinesnrgplication = "Demand-Response"
  OWRegion            = "us-east-2"
  Terraform           = "true"
}

# --- Backup Policy ---
# Values here are appropriate for 'dev' (where backup module won't run)
backup_policy = {
  retention_days      = 7
  resource_tag_filter = "dev-backup"
  resource_tag_key    = "Backup"
  schedule            = "cron(0 5 * * ? *)"
}

# --- SSM Parameters ---
# Defines parameters to create; values populated dynamically by main.tf/locals.tf
ssm_parameters = {
  "db_mysql_ip"    = { description = "Private IP of MySQL instance", type = "String" }
  "db_postgres_ip" = { description = "Private IP of PostgreSQL instance", type = "String" }
  "rds_endpoint"   = { description = "RDS Database Endpoint", type = "String" }
  "crm_lb_dns"     = { description = "DNS Name for CRM Load Balancer", type = "String" }
  "clover_lb_dns"  = { description = "DNS Name for Clover Load Balancer", type = "String" }
  "ldaphaproxy_lb_dns" = { description = "DNS Name for LDAPHAPROXY Load Balancer", type = "String" }
  # Add other keys corresponding to values in locals.tf/dynamic_infra_values if needed
}

###-----------Scheduler ---------
notification_email = "tirumalarao.kopparaju@nrg.com"
schedule_tag_key = "AutoStartStop"
schedule_tag_value = "true"
schedule_start_cron = "cron(12 0 * * ? *)" #Default UTC
schedule_stop_cron = "cron(22 0 * * ? *)" #Default UTC
lambda_timeout_seconds = 300 # Default
log_retention_days = 14 # Default