####################
# Used to share Sitecore AMIs with NRG AWS Accounts
#
# NOTE:
#     *** THIS IS ONLY NEEDED IN DEV. IN ALL OTHER ENVIRONMENTS THIS SHOULD NOT BE PRESET ***
#
####################
resource "aws_ami_launch_permission" "account_mappings" {
  for_each   = { for image in local.ami_mapping : "${image.ami}-${image.account}" => image }
  image_id   = each.value["ami"]
  account_id = each.value["account"]
}
