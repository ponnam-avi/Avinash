




data "aws_iam_policy_document" "nrg_monitron_datastream_pubsub_prod" {
  version = "2012-10-17"

  statement {
    sid       = "Kinesis"
    effect    = "Allow"
    actions   = local.kinesis_monitron
    resources = [
      "arn:aws:kinesis:us-east-1:558224281434:stream/monitron-generation-data-stream",
      "arn:aws:kinesis:us-east-1:558224281434:stream/monitron-generation-data-stream/consumer/monitron-pubsub-delivery-stream:1741276265"
      ]
  }
}

# module "terraform_cloud_nrg_monitron_datastream_pubsub_prod" {
#   source = "app.terraform.io/nrg-digital/cloudops-crossaccount-role/aws"
#   providers = {
#     aws = aws.nrg_datalake_prod
#   }

#   role_name        = "svc-nrg-app-monitron-datastream-pubsub-prod"
#   role_description = "Cross-account Role for monitron datastream prod"

#   trusted_arns = [aws_iam_role.svc_nrg_monitron_datastream_pubsub_prod.arn]
#   policy_type  = local.policy_type
#   inline_policies = { 
#     NRG_monitron_datastream_pubsub = data.aws_iam_policy_document.nrg_monitron_datastream_pubsub_prod.json
   
#   }
# }

resource "aws_iam_role_policy" "NRG_monitron_datastream_pubsub" {
  provider = aws.nrg_datalake_prod
  name = "NRG_monitron_datastream_pubsub"
  role = aws_iam_role.svc_nrg_monitron_datastream_pubsub_prod.id
  policy = data.aws_iam_policy_document.nrg_monitron_datastream_pubsub_prod.json
}


resource "aws_iam_role" "svc_nrg_monitron_datastream_pubsub_prod" {
  provider = aws.nrg_datalake_prod
  name               = "svc_nrg_monitron_datastream_pubsub_prod"
  assume_role_policy = jsonencode({
    Version = "2012-10-17"
    Statement = [
      {
        Effect = "Allow"
        Principal = {
          Federated = "accounts.google.com"
        }
        Action = "sts:AssumeRoleWithWebIdentity"
        Condition = {
          StringEquals = {
            "accounts.google.com:sub" = [
              "101804235627426164808",
              "100271473090954505458"
              
            ]
          }
        }
      }
    ]
  })
}