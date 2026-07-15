####################
# Custom policies for NRG Power User Role used in AWS SSO for Permission Sets
####################
resource "aws_ssoadmin_permission_set" "nrg_power_user" {
  name             = "NRG-Power-User-Role"
  description      = "NRG Power User Permission Set"
  instance_arn     = tolist(data.aws_ssoadmin_instances.nrgdigital_sso.arns)[0]
  session_duration = "PT4H"
}

resource "aws_ssoadmin_managed_policy_attachment" "nrg_power_user_policy" {
  instance_arn       = aws_ssoadmin_permission_set.nrg_power_user.instance_arn
  permission_set_arn = aws_ssoadmin_permission_set.nrg_power_user.arn
  managed_policy_arn = "arn:aws:iam::aws:policy/PowerUserAccess"
}
