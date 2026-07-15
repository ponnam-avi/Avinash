output "account_id" {
  description = "The identifier of an AWS account."
  value       = var.account_id
}

output "arn" {
  value = tolist(data.aws_ssoadmin_instances.ssoadmin.arns)[0]
}

output "identity_store_id" {
  value = tolist(data.aws_ssoadmin_instances.ssoadmin.identity_store_ids)[0]
}


output "group_assignments" {
  description = "List of groups who can access to the Permission Set."
  value = [
    for name, group in aws_ssoadmin_account_assignment.assignment : {
      id   = group.principal_id
      name = name
    }
  ]
}