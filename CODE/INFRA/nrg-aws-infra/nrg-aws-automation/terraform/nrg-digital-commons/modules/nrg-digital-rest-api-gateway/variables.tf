variable "api_gw_name" {
    type = string
    description = "API Gateway Name"
}
variable "endpoint_type" {
    type = string
    description = "Endpoint Type"
    default = "REGIONAL"
    validation {
        condition     = contains(["REGIONAL"], var.endpoint_type)
        error_message = "Valid values for var: REGIONAL."
    }
}
variable "api_gw_tags" {
    type = map(string)
    description = "API Gateway Tags"
}
variable "api_gw_domain_name" {
    type = string
    description = "API Gateway Domain Name"
}

variable "api_gw_external_domain_name" {
    type = string
    description = "API Gateway External Domain Name"
    default = ""
}

variable "api_gw_external_cert_arn" {
    type = string
    description = "API Gateway External Certificate ARN"
    default = ""
}

variable "security_policy" {
    type = string
    description = "Security Policy"
    default = "TLS_1_2"
}
variable "api_gw_domain_tags" {
    type = map(string)
    description = "Tags for API Gateway Domain"
}
variable "zone_id" {
    type = string
    description = "Private Zone ID from NRG Shared Network Infrastructure"
}
variable "route53_record_type" {
    type = string
    description = "Route 53 Record Type"
    default = "A"
}
variable "cert_domain_name" {
    type = string
    description = "Certificate Domain Name"
}
variable "api_gw_cert_tags" {
    type = map(string)
    description = "Tags for API Gateway Certificate"
}