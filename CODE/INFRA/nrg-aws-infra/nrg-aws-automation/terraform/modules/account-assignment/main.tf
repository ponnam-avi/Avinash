data "aws_ssoadmin_instances" "ssoadmin" {}

data "aws_ssoadmin_permission_set" "permission_set" {
  for_each = var.groups_permissions
  instance_arn = tolist(data.aws_ssoadmin_instances.ssoadmin.arns)[0]
  name         = each.value
}

data "aws_identitystore_group" "group" {
  for_each = var.groups_permissions
  identity_store_id = tolist(data.aws_ssoadmin_instances.ssoadmin.identity_store_ids)[0]

  filter {
    attribute_path  = "DisplayName"
    attribute_value = each.key
  }
}

resource "aws_ssoadmin_account_assignment" "assignment" {
  for_each = var.groups_permissions
  instance_arn       = tolist(data.aws_ssoadmin_instances.ssoadmin.arns)[0]
  permission_set_arn = data.aws_ssoadmin_permission_set.permission_set[each.key].arn

  principal_id   = data.aws_identitystore_group.group[each.key].group_id
  principal_type = "GROUP"

  target_id   = var.account_id
  target_type = "AWS_ACCOUNT"
}