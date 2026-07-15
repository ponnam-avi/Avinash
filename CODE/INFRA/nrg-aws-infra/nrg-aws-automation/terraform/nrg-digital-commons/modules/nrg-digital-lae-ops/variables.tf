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
variable "lae_execution_role_arn" {
    type = string
    description = "Execution role arn for the Lambda @Edge function"
}
variable "function_handler_name" {
    type = string
    description = "Funciton handler name"
}
variable "function_runtime" {
    type = string
    description = "Function runtime environment e.g. nodejs22.x"
    default = "nodejs22.x"
}
variable "function_tags" {
    type = map(string)
    description = "Lambda function tags"
}