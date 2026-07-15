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

variable "block_public_acls" {
    type = bool
    description = "aws s3 bucket block public acl flag"
    default = true
}

variable "block_public_policy" {
    type = bool
    description = "aws s3 bucket block public policy flag"
    default = true
}

variable "ignore_public_acls" {
    type = bool
    description = "aws s3 bucket ignore public acl flag"
    default = true
}

variable "restrict_public_buckets" {
    type = bool
    description = "aws s3 bucket restrict public buckets  flag"
    default = true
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

variable lifecycle_rule_filter_prefix{
    type = string
    description = "Lifecycle rule filter prefix for the bucket"
    default = ""
}

variable lifecycle_rule_glacier_transition_days {
    type = number
    description = "Lifecycle rule - Number of days to transition object of the bucket to Glacier"
    default = 180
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
