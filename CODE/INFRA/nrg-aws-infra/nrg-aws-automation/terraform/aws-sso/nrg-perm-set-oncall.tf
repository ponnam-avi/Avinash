####################
# Custom policies for NRG OnCall User Role used in AWS SSO for Permission Sets
####################
resource "aws_ssoadmin_permission_set" "nrg_oncall" {
  name             = "NRG-OnCall-Role"
  description      = "NRG OnCall User Permission Set"
  instance_arn     = tolist(data.aws_ssoadmin_instances.nrgdigital_sso.arns)[0]
  session_duration = "PT4H"
}

data "aws_iam_policy_document" "nrg_oncall_policy" {
  version = "2012-10-17"
  source_policy_documents = [
    data.aws_iam_policy_document.ec2_read_base_policy.json,
    data.aws_iam_policy_document.ec2_restart_base_policy.json
  ]
}

resource "aws_ssoadmin_permission_set_inline_policy" "nrg_oncall_policy" {
  instance_arn       = aws_ssoadmin_permission_set.nrg_oncall.instance_arn
  permission_set_arn = aws_ssoadmin_permission_set.nrg_oncall.arn
  inline_policy      = data.aws_iam_policy_document.nrg_oncall_policy.json
}

resource "aws_ssoadmin_managed_policy_attachment" "nrg_oncall_policy" {
  instance_arn       = aws_ssoadmin_permission_set.nrg_oncall.instance_arn
  permission_set_arn = aws_ssoadmin_permission_set.nrg_oncall.arn
  managed_policy_arn = "arn:aws:iam::aws:policy/ReadOnlyAccess"
}
