####################
# Setup Service Account for Prod Environment
####################
resource "aws_iam_user" "e2e_detx_amazon_fuse_user_prod" {
  name = "svc-e2e-detx-amazon-fuse-user-prod"
}

resource "aws_iam_user_policy" "e2e_detx_amazon_fuse_prod_user_assume_role_policy" {
  user = aws_iam_user.e2e_detx_amazon_fuse_user_prod.id
  name = "CrossAccountRoles"

  policy = <<-POLICY
    {
      "Version": "2012-10-17",
      "Statement": {
        "Effect": "Allow",
        "Action": "sts:AssumeRole",
        "Resource": [
          "arn:aws:iam::252565445656:role/fuse-directenergyus-prod-us-api-access-role",
          "arn:aws:iam::011337023230:role/svc-e2e-acct-detx-amazon-fuse-prod"
        ]
      }
    }
  POLICY
}
