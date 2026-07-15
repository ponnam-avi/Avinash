variable "company_name" {
    type = string
    description = "Company name"
}
variable "brand_name" {
    type = string
    description = "Brand name"
}
variable "zone_prefix" {
    type = string
    description = "Zone Prefix (Account name on AWS Console with -)"
}
variable "aws_account_id" {
    type = string
    description = "Account ID on AWS Console"
}
variable "environment" {
    type = string
    description = "Project environment e.g. dev, stage, prelive, prod etc."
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
variable "root_domain" {
    type = string
    description = "Root domain in AWS"
    default = "nrgdigitalawscloud.com"
}
variable "aws_region" {
    type = string
    description = "AWS Region where resources will be created"
}
variable "cross_acct_role_policy_type" {
    type = string
    description = "Policy type to be used in cross account role module"
    default = "Service"
}
variable "app_display_name" {
    type = string
    description = "Application display name to be used in comment/description e.g. Reliant, GME etc."
}
variable "private_zone_id" {
    type = string
    description = "Private Zone ID from Shared Network Infrastructure workspace"
}
variable "create_sam_artifacts_bucket" {
    type = bool
    description = "Determines whether to create SAM Artifacts bucket. If any of the sam bucket folders is to be created, this flag will be overridden and bucket will be created"
    default = "true"
}

variable "create_lambda_at_edge_execution_role" {
    type = bool
    description = "Determines whether to create Lambda@Edge execution role."
    default = "true"
}

variable "create_common_creds" {
    type = bool
    description = "Determines whether to create Secrets Manager secrets/kv/app/common-creds"
    default = "true"
}

variable "create_jwt_creds" {
    type = bool
    description = "Determines whether to create Secrets Manager secrets/kv/app/jwt-creds"
    default = "true"
}

variable "lambda_at_edge_execution_role_arn" {
    type = string
    description = "Lambda@Edge execution role. This needs to be passed if create_lambda_at_edge_execution_role is false"    
    default = ""
}
variable "sam_bucket_folder_paths" {
    type = set(string)
    description = "Set of folder paths to be created under SAM Artifacts bucket"
    default = []
}
variable "create_logs_bucket" {
    type = bool
    description = "Determines whether to create logs bucket. If any of the cloudfront is to be created, this flag will be overridden and bucket will be created"
    default = "true"
}
variable "create_oe_artifacts_bucket" {
    type = bool
    description = "Determines whether to create OE Artifacts bucket"
    default = "true"
}
variable "create_api_gateways" {
    type = set(string)
    description = "Will create set of API Gateways"
    default = []
}

variable "create_sns_topics" {
    type = set(string)
    description = "Will create set of SNS topics"
    default = []
}
variable "create_sqs_queues" {
    type = list(object({
        sqs_name   = string
        queue_delay_seconds = optional(number, 120)
        max_message_size = optional(number, 262144)
        message_retention_seconds = optional(number, 604800)
        visibility_timeout_seconds = optional(number, 43200)
        sqs_managed_sse_enabled = optional(bool, true)
        receive_wait_time_seconds = optional(number, 0)
        create_dlq = optional(bool, true)
        dlq_delay_seconds = optional(number, 0)
        dlq_message_retention_seconds = optional(number, 604800)
        dlq_receive_wait_time_seconds = optional(number, 0)
        dlq_sqs_managed_sse_enabled = optional(bool, true)
        dlq_visibility_timeout_seconds = optional(number, 30)
        redrive_policy_max_receive_count = optional(number, 3)
    }))
    description = "Will create a SQS queues"
    default = []
}

variable "create_static_assets_cloudfronts" {
    type = list(object({
        cloudfront_app_name   = string // e.g. shop, signup, myaccount
        site_domain_name   = string
        external_acm_cert_arn = optional(string, "")
        s3_ops_config_folder = string
        s3_static_assets_bucket_name = optional(string, "")
        website_config_index_suffix = string
        cf_s3_origin_default_cache_policy_id = optional(string, "")
        cf_s3_origin_robots_cache_policy_id = optional(string, "")
        cf_s3_origin_favicon_cache_policy_id = optional(string, "")
        cf_custom_error_response = any
        lae_maintenance_and_redirects_function_name = optional(string,"") 
        lae_add_security_headers_function_name = optional(string,"")      
        lae_index_rewrite_function_name = optional(string,"")             
        additional_origins_map = optional(any, {}) //"Additional origins to add to the origins provided by the module"
        additional_ordered_cache_behaviors = optional(any, []) //"Ordered cache behaviors to add to the behaviors provided by the module"
    }))
    description = "Will create set of Static Assets Cloudfronts"
    default = []
}
variable "create_api_gw_external_custom_domains" {
    type = map(object({
        api_gw_external_domain_name   = string 
        api_gw_external_cert_arn      = string
    }))
    description = "Will create additional custom domains (External) for api gateway"
    default = null
}
variable "create_gateway_vpc_endpoints" {
    type = object({
        vpc_id   = string
        route_table_ids = list(string)
        service_names = set(string) // e.g. s3, dynamodb
    })
    description = "Will create set of Gateway Endpoints e.g. s3, dynamodb"
    default = null
    validation {
        condition     = var.create_gateway_vpc_endpoints == null ? true : alltrue([
            for e in var.create_gateway_vpc_endpoints.service_names : contains(["s3", "dynamodb"], e)
        ])
        error_message = "The allowed values for service names are s3 and dynamodb only."
    }
}
variable "create_interface_vpc_endpoints" {
    type = object({
        vpc_id   = string
        private_dns_enabled = optional(string, true)
        security_group_ids = optional(list(string))
        subnet_ids = list(string)
        service_names = set(string) //e.g. ssm, secretsmanager, logs
    })
    description = "Will create set of Interface Endpoints"
    default = null
    validation {
        condition     = var.create_interface_vpc_endpoints == null ? true : alltrue([
            for e in var.create_interface_vpc_endpoints.service_names : !contains(["s3", "dynamodb"], e)
        ])
        error_message = "The values \"s3\" or \"dynamodb\" are not allowed for service names. Please use create_gateway_vpc_endpoints for s3 and dynamodb"
    }
}
variable "resources_for_parameter_store_access_policy" {
    type = set(string)
    description = "List of resources for Parameter Store Access Policy doc"
    default = []
}
variable "resources_for_secrets_manager_access_policy" {
    type = set(string)
    description = "List of resources for Secrets Manager Access Policy doc"
    default = []
}
variable "app_lambda_deploy_role_inline_policies_additional" {
    type = map(string)
    description = "List of additional inline policies to be added to Lambda Deploy Role"
    default = {}
}
variable "app_lambda_execution_role_inline_policies_additional" {
    type = map(string)
    description = "List of additional inline policies to be added to Lambda Execution Role"
    default = {}
}

variable "app_lambda_at_edge_execution_role_inline_policies_additional" {
    type = map(string)
    description = "List of additional inline policies to be added to Lambda at Edge Execution Role"
    default = {}
}
variable "create_cognito_pools" {
  type = list(object({    
    app_module               = string
    auto_verified_attributes = optional(any, [])
    email_sending_account    = optional(string, null)
    source_email_arn         = string
    from_email_address       = string
    reply_to_email_address   = string
    email_subject            = optional(string, "Your Verification Code")
    email_message            = optional(string, "Your verification code is {####}.")
    invitation_email_subject = optional(string, "Your new account.")
    invitation_email_message = optional(string, "Your username is {username} and your temporary password is '{####}'.")
    invitation_sms_message   = optional(string, "Your username is {username} and your temporary password is '{####}'.")
    lambda_config            = optional(any, {})
    string_schemas           = optional(any, [])
    recovery_mechanisms      = optional(any, [])    
  }))
  description = "This will create set of Cognito Pools"
  default     = []
}

variable cf_waf_acl_arn {
  type        = string
  description = "(Optional)The ARN of the CLOUDFRONT WAF ACL to be used for all the cloudfronts created in this module"
  default     = ""
}


variable additional_waf_nrg_ip_list {
  type        = list(string)
  description = "(Optional)Additional IP addresses to be added to the WAF ACL"
  default     = []
}