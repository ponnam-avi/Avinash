variable "bucket_id" {
    type = string
    description = "ID of the bucket to be created"
}
variable "object_ownership" {
    type = string
    description = "Object Ownership of the bucket to be created"
    default = "BucketOwnerPreferred"
}
variable "acl" {
    type = string
    description = "ACL of the bucket to be created e.g. private, public etc."
    default = "private"
}
variable "versioning_configuration_status" {
    type = string
    description = "Versioning configuration for the bucket e.g. Suspended, Enabled etc."
    default = ""
}
variable "lifecycle_rule_id" {
    type = string
    description = "Lifecycle rule id for the bucket"
    default = ""
}
variable "lifecycle_rule_status" {
    type = string
    description = "Lifecycle rule status for the bucket"
    default = ""
}
variable "lifecycle_rule_noncurrent_version_expiration_days" {
    type = number
    description = "Lifecycle rule noncurrent version expiration days for the bucket"
    default = 30
}
variable "sse_algorithm" {
    type = string
    description = "SSE Algorithm for the bucket e.g. AES256"
    default = "AES256"
}
variable "tags" {
    type = map(string)
    description = "Bucket tags"
}
variable "website_config_index_suffix" {
    type = string
    description = "Website index filename in case of hosting a website e.g. index.html"
    default = ""
}