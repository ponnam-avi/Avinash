variable "instances" {
  description = "Map of instance configurations. Keys are logical instance names."
  type = map(object({
    ami                = string
    instance_type      = string
    subnet_index       = number # Index into subnet list (private or public based on is_public)
    key_name           = string
    security_group_ids = list(string)
    az                 = optional(string)
  }))
}

variable "private_subnets" {
  description = "List of private subnet IDs available for instance placement."
  type        = list(string)
}

variable "public_subnets" {
  description = "List of public subnet IDs available for instance placement."
  type        = list(string)
}

variable "is_public" {
  description = "If true, place instances in public subnets and potentially allocate EIPs (module logic dependent). If false, use private subnets."
  type        = bool
}

variable "env" {
  description = "Deployment environment name (e.g., 'dev')."
  type        = string
}

variable "orgname" {
  description = "Organization name, used in resource naming."
  type        = string
}

variable "common_tags" {
  description = "Common tags to apply to all taggable resources created by this module."
  type        = map(string)
  default     = {}
}

variable "schedule_tag_key" {
  description = "Tag key used by the scheduler."
  type        = string
  default     = "AutoStartStop"
}

variable "schedule_tag_value" {
  description = "Tag value used by the scheduler."
  type        = string
  default     = "true"
}