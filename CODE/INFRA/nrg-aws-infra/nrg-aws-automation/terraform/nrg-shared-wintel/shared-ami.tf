####################
# Used to manage launch permissions for accounts of approved NRG AMIs
####################
resource "aws_ami_launch_permission" "account_mappings" {
  for_each   = { for image in local.ami_mapping : "${image.ami}-${image.account}" => image }
  image_id   = each.value["ami"]
  account_id = each.value["account"]
}
