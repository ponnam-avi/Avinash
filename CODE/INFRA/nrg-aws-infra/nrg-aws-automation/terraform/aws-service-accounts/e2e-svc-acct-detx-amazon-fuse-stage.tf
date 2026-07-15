####################
# Setup Service Account for Stage Environment
####################
resource "aws_iam_user" "e2e_detx_amazon_fuse_user_stage" {
  name = "svc-e2e-detx-amazon-fuse-user-stage"
}

resource "aws_iam_user_policy" "e2e_detx_amazon_fuse_stage_user_assume_role_policy" {
  user = aws_iam_user.e2e_detx_amazon_fuse_user_stage.id
  name = "CrossAccountRoles"

  policy = <<-POLICY
    {
      "Version": "2012-10-17",
      "Statement": {
        "Effect": "Allow",
        "Action": "sts:AssumeRole",
        "Resource": [
          "arn:aws:iam::252565445656:role/fuse-directenergyus-prod-na-api-access-role",
          "arn:aws:iam::478349164252:role/svc-e2e-acct-detx-amazon-fuse-stage"
        ]
      }
    }
  POLICY
}
