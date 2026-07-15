variable "name" {
    description = "Name of the EC2 Instance"
    type = string
}

variable "ami_id" {
    description = "AMI ID to be used for this EC2 instance creation"
    type = string
}

variable "instance_type" {
    description = "The EC2 instance type"
    type = string
}

variable "subnet_id" {
    description = "The Subnet ID in which the EC2 instance should be lanuched"
    type = string
}

variable "vpc_security_group_ids" {
    description = "List of the names of the existing security groups"
    type = list(string)
}

variable "key_name" {
    description = "Key name for SSH access to the instance"
    type = string
}

variable "user_data" {
    description = "Key name for SSH access to the instance"
    type = string
}

variable "tags" {
    description = "Key name for SSH access to the instance"
    type = map(string)
    
}


variable "associate_public_ip_address"{
    description = "Whether to associate a public IP address. Set to true for Public subnets"
    type = bool
}
