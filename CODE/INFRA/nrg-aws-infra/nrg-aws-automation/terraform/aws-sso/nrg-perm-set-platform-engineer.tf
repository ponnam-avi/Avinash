####################
# Custom policies for NRG Platform Engineer role used in AWS SSO for Permission Sets
####################
resource "aws_ssoadmin_permission_set" "nrg_platform_eng" {
  name             = "NRG-Platform-Engineer-Role"
  description      = "NRG Platform Engineer Permission Set"
  instance_arn     = tolist(data.aws_ssoadmin_instances.nrgdigital_sso.arns)[0]
  session_duration = "PT4H"
}

data "aws_iam_policy_document" "nrg_platform_eng_policy" {
  version     = "2012-10-17"
  source_json = data.aws_iam_policy_document.s3_base_policy.json
}

resource "aws_ssoadmin_permission_set_inline_policy" "nrg_platform_eng_policy" {
  instance_arn       = aws_ssoadmin_permission_set.nrg_platform_eng.instance_arn
  permission_set_arn = aws_ssoadmin_permission_set.nrg_platform_eng.arn
  inline_policy      = data.aws_iam_policy_document.nrg_platform_eng_policy.json
}

resource "aws_ssoadmin_managed_policy_attachment" "nrg_platform_eng_power_user_policy" {
  instance_arn       = aws_ssoadmin_permission_set.nrg_platform_eng.instance_arn
  permission_set_arn = aws_ssoadmin_permission_set.nrg_platform_eng.arn
  managed_policy_arn = "arn:aws:iam::aws:policy/PowerUserAccess"
}
