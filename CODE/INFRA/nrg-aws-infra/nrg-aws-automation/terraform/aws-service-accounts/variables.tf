variable "aws_access_key_id_dev" {
  type        = string
  description = "AWS Access Key ID for Terraform Dev Cloud Service User"
}
variable "aws_secret_access_key_dev" {
  type        = string
  description = "AWS Access Key Secret for Terraform Dev Cloud Service User"
}

variable "aws_access_key_id_stage" {
  type        = string
  description = "AWS Access Key ID for Terraform Stage Cloud Service User"
}
variable "aws_secret_access_key_stage" {
  type        = string
  description = "AWS Access Key Secret for Terraform Stage Cloud Service User"
}

variable "aws_access_key_id_prelive" {
  type        = string
  description = "AWS Access Key ID for Terraform Prelive Cloud Service User"
}
variable "aws_secret_access_key_prelive" {
  type        = string
  description = "AWS Access Key Secret for Terraform Prelive Cloud Service User"
}

variable "aws_access_key_id_prod" {
  type        = string
  description = "AWS Access Key ID for Terraform Prod Cloud Service User"
}
variable "aws_secret_access_key_prod" {
  type        = string
  description = "AWS Access Key Secret for Terraform Prod Cloud Service User"
}
