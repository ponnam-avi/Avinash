locals {
  app_instances_with_network = {
    for key, instance in var.app_instances:
    key => merge(instance, {
      subnet_id = data.aws_subnet.selected_subnet.id
    })
  }
}

module "app_instances" {
  source = "../../modules/ec2-instance"
  for_each = local.app_instances_with_network
  name = each.value.name
  ami_id = each.value.ami_id
  instance_type = each.value.instance_type
  key_name = each.value.key_name
  subnet_id = each.value.subnet_id
  vpc_security_group_ids = each.value.vpc_security_group_ids
  associate_public_ip_address = false # set to true if the subnet is public subnet for applications REGCOMM and ERCOTALERTS
  user_data = each.value.user_data
  tags = each.value.tags
}