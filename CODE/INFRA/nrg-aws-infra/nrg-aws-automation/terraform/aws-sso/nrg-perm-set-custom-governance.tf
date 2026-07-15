# module "datalake_perm_sets" {
#   source = "./modules/permission-sets"

#   permission_sets = [
#     {
#       name               = "NRG-Governance-ITAdmin",
#       description        = "Allow support Access to the account",
#       relay_state        = "",
#       session_duration   = "",
#       tags               = {},
#       inline_policy      = data.aws_iam_policy_document.nrg_governance_itsupport_ec2_access.json,
#       policy_attachments = []
#     }
#   ]
# }



# data "aws_iam_policy_document" "nrg_governance_itsupport_ec2_access" {
#   version = "2012-10-17"

#   statement {
#     sid    = "EC2ReadAccess"
#     effect = "Allow"
#     actions = [
#       "ec2:Describe*"
#     ]
#     resources = [
#       "*"
#     ]
#   }
#   statement {
#     sid     = "EC2WriteAccess"
#     effect  = "Allow"
#     actions = local.ec2_manage_access
#     resources = [
#       "*"
#     ]
#   }
# }
