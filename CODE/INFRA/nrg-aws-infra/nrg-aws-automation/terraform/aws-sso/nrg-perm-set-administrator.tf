####################
# Custom policies for NRG Administrator role used in AWS SSO for Permission Sets
####################
resource "aws_ssoadmin_permission_set" "nrg_administrator" {
  name             = "NRG-Administrator-Role"
  description      = "NRG Administrator Permission Set"
  instance_arn     = tolist(data.aws_ssoadmin_instances.nrgdigital_sso.arns)[0]
  session_duration = "PT4H"
}

resource "aws_ssoadmin_managed_policy_attachment" "nrg_administrator_policy" {
  instance_arn       = aws_ssoadmin_permission_set.nrg_administrator.instance_arn
  permission_set_arn = aws_ssoadmin_permission_set.nrg_administrator.arn
  managed_policy_arn = "arn:aws:iam::aws:policy/AdministratorAccess"
}
