####################
# Create Project specific KMS Grant to allow  AWSServiceRoleForAutoScaling to use CMK to create ec2 instance
####################
resource "aws_kms_grant" "nrg_aem_stage_kms_shared_ami" {
  name              = "${local.common_name_prefix}-kms-grant"
  key_id            = data.terraform_remote_state.nrg_aem_dev_workspace.outputs.aem_kms_arn
  grantee_principal = "arn:aws:iam::${local.aws_account_id.nrg_stage}:role/aws-service-role/autoscaling.amazonaws.com/AWSServiceRoleForAutoScaling"
  operations        = local.kms_grants
}

####################
# Create Project specific KMS Grant to allow  AWSServiceRoleForAutoScaling to use CMK to create ec2 instance
####################
resource "aws_kms_grant" "nrg_aem_stage_shared_tooling_prod_kms_shared_ami" {
  name              = "${local.common_name_prefix}-shared-tooling-kms-grant"
  key_id            = data.terraform_remote_state.nrg_shared_tooling_digital_home_prod_image_builder_workspace.outputs.image_builder_kms_arn
  grantee_principal = "arn:aws:iam::${local.aws_account_id.nrg_stage}:role/aws-service-role/autoscaling.amazonaws.com/AWSServiceRoleForAutoScaling"
  operations        = local.kms_grants
}
