####################
# Create Project specific KMS Grant to allow  AWSServiceRoleForAutoScaling to use CMK to create ec2 instance
####################
resource "aws_kms_grant" "nrg_aem_sandbox_kms_shared_ami" {
  name              = "${local.common_name_prefix}-kms-grant"
  key_id            = data.terraform_remote_state.nrg_aem_dev_workspace.outputs.aem_kms_arn
  grantee_principal = "arn:aws:iam::${local.aws_account_id.nrg_sandbox}:role/aws-service-role/autoscaling.amazonaws.com/AWSServiceRoleForAutoScaling"
  operations        = local.kms_grants
}


####################
# Create Project specific KMS Grant to allow  AWSServiceRoleForAutoScaling to use CMK to create ec2 instance
####################
resource "aws_kms_grant" "nrg_aem_sandbox_shared_tooling_dev_kms_shared_ami" {
  name              = "${local.common_name_prefix}-shared-tooling-kms-grant"
  key_id            = data.terraform_remote_state.nrg_shared_tooling_digital_home_dev_image_builder_workspace.outputs.image_builder_kms_arn
  grantee_principal = "arn:aws:iam::${local.aws_account_id.nrg_sandbox}:role/aws-service-role/autoscaling.amazonaws.com/AWSServiceRoleForAutoScaling"
  operations        = local.kms_grants
}
