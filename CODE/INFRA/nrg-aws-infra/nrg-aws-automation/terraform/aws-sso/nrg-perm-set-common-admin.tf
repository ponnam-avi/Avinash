# module "admin_perm_sets" {
#   source = "./modules/permission-sets"

#   permission_sets = [
#     {
#       name               = "NRG-Admin-Access",
#       description        = "Allow Full Access to the account",
#       relay_state        = "",
#       session_duration   = "",
#       tags               = {},
#       inline_policy      = data.aws_iam_policy_document.S3FullAccess.json,
#       policy_attachments = ["arn:aws:iam::aws:policy/AdministratorAccess"]
#     }
#   ]
# }

# ####################
# # IAM Policies to be attached as Inline
# ####################
# data "aws_iam_policy_document" "S3FullAccess" {
#   statement {
#     sid = "1"

#     actions = ["*"]

#     resources = [
#       "arn:aws:s3:::*",
#     ]
#   }
# }
