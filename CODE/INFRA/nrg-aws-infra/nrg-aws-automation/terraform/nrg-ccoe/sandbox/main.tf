module "ec2-rds-scheduler" {
  source  = "app.terraform.io/nrg-digital/ec2_rds-scheduler/aws"
  version = "1.0.0"
  
  ec2_start_stop_schedules = var.ec2_start_stop_schedules
  rds_start_stop_schedules = var.rds_start_stop_schedules
}

