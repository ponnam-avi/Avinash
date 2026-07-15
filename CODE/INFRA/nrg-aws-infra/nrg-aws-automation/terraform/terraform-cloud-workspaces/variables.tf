variable "aws_access_key_id" {
  type        = string
  description = "AWS Access Key ID for Terraform Cloud Service User"
  default     = ""
}

variable "aws_secret_access_key" {
  type        = string
  description = "AWS Access Key Secret for Terraform Cloud Service User"
  default     = ""
}

variable "aws_access_key_id_dev" {
  type        = string
  description = "AWS Access Key ID for Terraform Dev Cloud Service User"
  default     = ""
}

variable "aws_secret_access_key_dev" {
  type        = string
  description = "AWS Access Key Secret for Terraform Dev Cloud Service User"
  default     = ""
}
variable "aws_access_key_id_stage" {
  type        = string
  description = "AWS Access Key ID for Terraform Stage Cloud Service User"
  default     = ""
}

variable "aws_secret_access_key_stage" {
  type        = string
  description = "AWS Access Key Secret for Terraform Stage Cloud Service User"
  default     = ""
}
variable "aws_access_key_id_prelive" {
  type        = string
  description = "AWS Access Key ID for Terraform prelive Cloud Service User"
  default     = ""
}

variable "aws_secret_access_key_prelive" {
  type        = string
  description = "AWS Access Key Secret for Terraform prelive Cloud Service User"
  default     = ""
}
variable "aws_access_key_id_prod" {
  type        = string
  description = "AWS Access Key ID for Terraform Prod Cloud Service User"
  default     = ""
}

variable "aws_secret_access_key_prod" {
  type        = string
  description = "AWS Access Key Secret for Terraform Prod Cloud Service User"
  default     = ""
}
####################
# Terraform base Accounts
####################
variable "nrg_terraform_dev_id" {
  type        = string
  description = "AWS account id from the variable set"
  default     = ""
}

variable "nrg_terraform_stage_id" {
  type        = string
  description = "AWS account id from the variable set"
  default     = ""
}

variable "cloudops_testing" {
  type        = string
  description = "AWS account id from the variable set"
  default     = ""
}

variable "nrg_ccoe_sandbox_id" {
  type        = string
  description = "AWS account id from the variable set"
  default     = ""
}

variable "nrg_aem_sandbox_id" {
  type        = string
  description = "AWS account id from the variable set"
  default     = ""
}