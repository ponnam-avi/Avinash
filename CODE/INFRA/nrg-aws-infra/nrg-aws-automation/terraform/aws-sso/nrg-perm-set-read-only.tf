####################
# Custom policies for NRG Read Only role used in AWS SSO for Permission Sets
####################
resource "aws_ssoadmin_permission_set" "nrg_read_only" {
  name             = "NRG-Read-Only-Role"
  description      = "NRG Read Only Permission Set"
  instance_arn     = tolist(data.aws_ssoadmin_instances.nrgdigital_sso.arns)[0]
  session_duration = "PT4H"
}

resource "aws_ssoadmin_managed_policy_attachment" "nrg_read_only_policy" {
  instance_arn       = aws_ssoadmin_permission_set.nrg_read_only.instance_arn
  permission_set_arn = aws_ssoadmin_permission_set.nrg_read_only.arn
  managed_policy_arn = "arn:aws:iam::aws:policy/ReadOnlyAccess"
}
