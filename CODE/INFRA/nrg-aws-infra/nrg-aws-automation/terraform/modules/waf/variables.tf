variable "common_name_prefix" {
  description = "Prefix to use when naming resources"
  type        = string
  default     = null
}

variable "common_tags" {
  description = "Map of common tags to apply to resources"
  type        = map(string)
  default     = {}
}

variable "description" {
  description = "Description of the WebACL"
  type        = string
  default     = null
}

variable "scope" {
  description = "Specifies whether this is for an AWS CloudFront distribution or for a regional application"
  type        = string
  default     = null
}

variable "ip_address_version" {
  description = "Specify IPV4 or IPV6"
  type        = string
  default     = "IPV4"
}

variable "ip_addresses" {
  description = "Contains an list of strings that specify one or more IP addresses or blocks of IP addresses in Classless Inter-Domain Routing (CIDR) notation"
  type        = list(string)
  default     = []
}
