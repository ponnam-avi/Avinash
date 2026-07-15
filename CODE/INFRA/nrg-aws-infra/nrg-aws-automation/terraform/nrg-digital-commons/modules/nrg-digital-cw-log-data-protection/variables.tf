variable "account" {
    type = string
    description = "AWS account name"
}
variable "ccoe_naming_standards" {
    type = map(string)
    description = "CCoE naming standards"
}
variable "common_tags" {
    type = map(string)
    description = "Common tags for all the resources"
}
variable "common_name_prefix" {
    type = string
    description = "Common name prefix for resource naming"
}