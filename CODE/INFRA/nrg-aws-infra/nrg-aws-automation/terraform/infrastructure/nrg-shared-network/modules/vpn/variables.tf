variable "aws_account" {
  description = "Name of the AWS Account passed into the module"
  type        = string
}

variable "vpc_id" {
  description = "ID of the VPC passed into the module"
  type        = string
}

variable "tag_environment_name" {
  description = "Name of the environment to be used in the Environment tag. Shared Services and Prod are set to Prod"
  type        = string
}

variable "customer_gateway_external_ip" {
  description = "Public IP of the Customer Gateway"
  type        = string
}

variable "office_network_cidrs" {
  description = "List of Credera office CIDRs"
  type        = list(string)
}

variable "route_table_ids" {
  description = "List of route table Ids created in shared_services/network terraform"
  type        = list(string)
}
