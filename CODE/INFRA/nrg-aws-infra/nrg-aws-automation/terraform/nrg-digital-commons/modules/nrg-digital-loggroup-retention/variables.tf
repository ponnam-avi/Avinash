variable "common_name_prefix" {
    type = string
    description = "Project common name prefix for creating cloudwatch event rule"
}

variable "cron_expression" {
    type = string
    description = "Cron expression to schedule the cloudwatch event"
}

variable "target_id_prefix" {
    type = string
    description = "Target ID prefix to create cloudwatch event target"
}

variable "template_filename" {
    type = string
    description = "Source filename for the tempalte in nrg-digital-commons/lambdas/source folder"
}
variable "template_file_map" {
    type = map(string)
    description = "Parameter value map for the template file"
}
variable "function_name" {
    type = string
    description = "Name of the Lambda function"
}
variable "execution_role_arn" {
    type = string
    description = "Execution role arn for the Loggroup retention Lambda function"
}
variable "function_handler_name" {
    type = string
    description = "Funciton handler name"
}
variable "function_runtime" {
    type = string
    description = "Function runtime environment e.g. python3.10"
    default = "python3.10"
}

variable "regions_to_scan" {
    type = string
    description = "regions to scan environmental variable"
    default = "us-east-1"
}

variable "retention_days" {
    type = number
    description = "Retention days for lambda function"
    default = "30"
}

variable "log_group_name_patterns" {
    type = string
    description = "Log Group Name patterns for lambda function"
    default = "/aws/lambda/"
}

variable "log_group_names_to_avoid" {
    type = string
    description = "Log group names to Avoid for lambda function"
    default = "/aws/lambda/aws-controltower-NotificationForwarder"
}

variable "common_tags" {
    type = map(string)
    description = "Lambda common tags"
}

variable "function_tags" {
    type = map(string)
    description = "Lambda function tags"
}