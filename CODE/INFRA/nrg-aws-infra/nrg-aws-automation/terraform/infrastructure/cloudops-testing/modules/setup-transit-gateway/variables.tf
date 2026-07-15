# variable "aws_account_id" {
#   description = "ID of the AWS Account passed into the module"
#   type        = string
# }

# variable "aws_account" {
#   description = "Name of the AWS Account used in tagging resources"
#   type        = string
# }

# variable "environment" {
#   description = "Name of the environment to be used in the Environment tag"
#   type        = string
# }
variable "common_tags" {
  description = "Map of common tags"
  type        = map(string)
}

variable "common_name_prefix" {
  type = string
}

variable "tgw_id" {
  description = "The ID of the Transit Gateway, in this case the ID of the transit gateway in the Shared Network account which is the same as the shared tgw"
  type        = string
}

variable "vpc_id" {
  description = "ID of the VPC passed into the module"
  type        = string
}

variable "vpc_default_route_table_id" {
  description = "VPC default route table Id created in VPC"
  type        = string
}

variable "transit_gateway_subnets" {
  description = "List of transit gateway subnets"
  type        = list(string)
}

variable "egress_route_tgw" {
  description = "Route egress through TGW or not"
  type        = bool
  default     = true
}