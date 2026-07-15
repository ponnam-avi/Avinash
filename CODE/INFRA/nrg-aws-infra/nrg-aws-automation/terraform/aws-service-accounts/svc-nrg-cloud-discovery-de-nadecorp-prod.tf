

resource "aws_iam_user" "svc_nrg_cloud_discovery_de_nadecorp_prod" {
  name = "svc-nrg-cloud-discovery-de-nadecorp-prod"
}

module "nrg_cloud_discovery_de_nadecorp_role_prod" {
  source = "./modules/cross-account-role"
  providers = {
    aws = aws.de_nadecorp_prod
  }

  role_name        = "nrg_cloud_discovery_de_nadecorp_prod"
  role_description = "Cross-account Role for devops for NRG de nadecorp prod read access"

  trusted_arns = [aws_iam_user.svc_nrg_cloud_discovery_de_nadecorp_prod.arn]
  policy_type  = local.policy_type
  inline_policies = {

  }
  managed_policy_names = [
    "ReadOnlyAccess"
  ]
}

resource "aws_iam_user_policy" "nrg_cloud_discovery_de_nadecorp_prod_assume_role_policy" {
  user = aws_iam_user.svc_nrg_cloud_discovery_de_nadecorp_prod.id
  name = "CrossAccountRoles"

  policy = <<-POLICY
    {
      "Version": "2012-10-17",
      "Statement": {
        "Effect": "Allow",
        "Action": "sts:AssumeRole",
        "Resource": [
          "${module.nrg_cloud_discovery_de_nadecorp_role_prod.role_arn}"
        ]
      }
    }
  POLICY
}