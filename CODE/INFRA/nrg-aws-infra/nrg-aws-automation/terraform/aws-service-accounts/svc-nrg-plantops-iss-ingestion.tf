# servcie account to ingest data from Amazon windfarm in california to ISS application.

data "aws_iam_policy_document" "svc_nrg_plantops_iss_s3_access" {
  version = "2012-10-17"

  statement {
    sid       = "S3ReadWriteObject"
    effect    = "Allow"
    actions   = ["s3:*"]
    resources = ["arn:aws:s3:::reo-directenergy-788952356399-us-west-2"]
  }
}

resource "aws_iam_user" "svc_nrg_plantops_iss_ingestion" {
  name = "svc-nrg-plantops-iss-ingestion"
}

resource "aws_iam_user_policy" "svc_nrg_plantops_iss_ingestion_policy" {
  name   = "svc-nrg-plantops-iss-ingestion-policy"
  user   = aws_iam_user.svc_nrg_plantops_iss_ingestion.name
  policy = data.aws_iam_policy_document.svc_nrg_plantops_iss_s3_access.json
}