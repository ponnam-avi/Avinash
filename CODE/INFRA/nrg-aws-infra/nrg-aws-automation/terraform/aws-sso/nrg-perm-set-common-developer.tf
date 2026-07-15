# module "developer_perm_sets" {
#   source = "./modules/permission-sets"

#   permission_sets = [
#     {
#       name             = "NRG-Developer-Access",
#       description      = "Allow Developer access to the account",
#       relay_state      = "",
#       session_duration = "",
#       tags             = {},
#       inline_policy    = "",
#       policy_attachments = ["arn:aws:iam::aws:policy/AWSCloudFormationReadOnlyAccess",
#         "arn:aws:iam::aws:policy/AWSSupportAccess",
#       "arn:aws:iam::aws:policy/ReadOnlyAccess"]
#     }
#   ]
# }
