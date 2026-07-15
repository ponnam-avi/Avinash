####################
# Output VPC Info
####################
output "vpc_id" {
  description = "The ID of the VPC created for the Shared VPC in Shared Services Account"
  value       = aws_vpc.cloudops_testing_vpc.id
}