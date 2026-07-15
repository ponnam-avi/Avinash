output "id" {
  value = aws_api_gateway_rest_api.api_gw.id
  description = "API Gateway ID"
}
output "domain_name" {
  //value = length(aws_api_gateway_domain_name.api_gw_domain.length) > 0 ? aws_api_gateway_domain_name.api_gw_domain[0].domain_name : ""
  value = one(aws_api_gateway_domain_name.api_gw_domain[*].domain_name)
  description = "API Gateway Domain Name"
}
output "execution_arn" {
  value = aws_api_gateway_rest_api.api_gw.execution_arn
  description = "Execute ARN"
}