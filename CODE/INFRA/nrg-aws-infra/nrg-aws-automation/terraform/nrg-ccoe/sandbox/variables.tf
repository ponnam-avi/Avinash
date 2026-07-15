variable "aws_account_id" {
  type        = string
  description = "AWS Account id connected to current workspace (Environment variable)"

  default = "672768401590"
}

variable "ec2_start_stop_schedules" {
  description = "Schedules and tags to turn off and turn on ec2 instances"
  type        = map(map(string))
  default     = {}
}


variable "rds_start_stop_schedules" {
  description = "Schedules and tags to turn off and turn on RDS instances"
  type        = map(map(string))
  default     = {}
}