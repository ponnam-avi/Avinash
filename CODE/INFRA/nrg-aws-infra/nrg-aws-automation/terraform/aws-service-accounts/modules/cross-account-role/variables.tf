variable "inline_policies" {
  type        = map(string)
  description = "Inline policies to create on the role. Expects a map with the policy name as the key and the policy document as the value (maximum total policy length: 10,240 characters)."
  default     = {}
}

variable "managed_policy_names" {
  type        = list(string)
  description = "List of AWS Managed Policies to attach to the role (max: 10)."
  default     = []
}

variable "max_session_duration" {
  type        = number
  description = "Maximum session duration (in seconds) that you want to set for the specified role."
  default     = 3600
}

variable "policy_type" {
  type        = string
  description = "The type of principal. For AWS ARNs this is \"AWS\". For AWS services (e.g. Lambda), this is \"Service\". For Federated access the type is \"Federated\"."
  default     = ""
}

variable "role_description" {
  type        = string
  description = "Description of the IAM role to be created."
  default     = ""
}

variable "role_name" {
  type        = string
  description = "Name of the role to be created."
}

variable "role_path" {
  type        = string
  description = "Custom path to the role, if desired."
  default     = "/"
}

variable "role_tags" {
  type        = map(string)
  description = "Key-value pairs of IAM Role tags, if desired."
  default     = null
}

variable "trusted_arns" {
  type        = list(string)
  description = "ARN of AWS Principals (e.g. IAM users or roles) trusted to assume the role."
}
