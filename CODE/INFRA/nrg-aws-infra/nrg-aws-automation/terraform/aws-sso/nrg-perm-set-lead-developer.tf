####################
# Custom policies for NRG Lead Developers role used in AWS SSO for Permission Sets
####################
resource "aws_ssoadmin_permission_set" "nrg_lead_developers" {
  name             = "NRG-Lead-Developer-Role"
  description      = "NRG Lead Developer Permission Set"
  instance_arn     = tolist(data.aws_ssoadmin_instances.nrgdigital_sso.arns)[0]
  session_duration = "PT4H"
}

data "aws_iam_policy_document" "nrg_lead_developers_policy" {
  version     = "2012-10-17"
  source_json = data.aws_iam_policy_document.s3_base_policy.json
  source_policy_documents = [
    data.aws_iam_policy_document.ec2_manage_base_policy.json,
    data.aws_iam_policy_document.apigateway_execute_base_policy.json,
    data.aws_iam_policy_document.dynamodb_developer_base_policy.json,
    data.aws_iam_policy_document.lambda_developer_base_policy.json,
    data.aws_iam_policy_document.rds_manage_base_policy.json,
    data.aws_iam_policy_document.rds_read_base_policy.json,
    data.aws_iam_policy_document.ssm_developer_base_policy.json,
    data.aws_iam_policy_document.sns_developer_policy.json,
    data.aws_iam_policy_document.secrets_manager_developer_base_policy.json,
    data.aws_iam_policy_document.sqs_developer_base_policy.json
  ]
}

resource "aws_ssoadmin_permission_set_inline_policy" "nrg_lead_developer_policy" {
  instance_arn       = aws_ssoadmin_permission_set.nrg_lead_developers.instance_arn
  permission_set_arn = aws_ssoadmin_permission_set.nrg_lead_developers.arn
  inline_policy      = data.aws_iam_policy_document.nrg_lead_developers_policy.json
}

resource "aws_ssoadmin_managed_policy_attachment" "nrg_lead_developer_read_only_policy" {
  instance_arn       = aws_ssoadmin_permission_set.nrg_lead_developers.instance_arn
  permission_set_arn = aws_ssoadmin_permission_set.nrg_lead_developers.arn
  managed_policy_arn = "arn:aws:iam::aws:policy/ReadOnlyAccess"
}

resource "aws_ssoadmin_managed_policy_attachment" "nrg_lead_developer_rds_console_policy" {
  instance_arn       = aws_ssoadmin_permission_set.nrg_lead_developers.instance_arn
  permission_set_arn = aws_ssoadmin_permission_set.nrg_lead_developers.arn
  managed_policy_arn = "arn:aws:iam::aws:policy/AmazonRDSReadOnlyAccess"
}
