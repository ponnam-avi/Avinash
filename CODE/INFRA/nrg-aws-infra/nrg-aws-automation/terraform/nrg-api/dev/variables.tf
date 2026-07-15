variable "vpc_name" {
    description = "The VPC name that need to be used for resource creation"
    type = string 
}

variable "existing_subnet_id" {
    description = "The Subnet tag for filteration purpose"
    type = string 
}


variable "app_instances" {
    description = "Configuration for web Servers"
    type = map(object({
      name = string
      ami_id = string
      instance_type = string
      key_name = string
      user_data = string
      vpc_security_group_ids = list(string)
      tags = map(string)
    }))
}