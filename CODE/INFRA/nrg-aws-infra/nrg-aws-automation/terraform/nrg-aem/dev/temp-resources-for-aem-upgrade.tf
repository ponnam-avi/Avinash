
data "aws_iam_policy_document" "s3_static_assets_policy_doc_temp_wip" {
  statement {
    sid = "s3StaticAssetsReadAccess"

    actions = local.s3_read_actions

    resources = ["${module.static_assests_s3_temp_wip.arn}/*"]  

    principals {
      type        = "*"
      identifiers = ["*"]
    }

    condition {
      test     = "StringEquals"
      variable = "aws:sourceVpce"
      values   = [data.terraform_remote_state.nrg_dev_infrastructure_workspace.outputs.s3_vpc_endpoint]
    }
  }
}

####################
# Create s3 Bucket
####################
module "static_assests_s3_temp_wip" {
  source = "app.terraform.io/nrg-digital/digital-create-private-bucket/aws"

  bucket_id                       = "aem-upgrade-static-assets-temp-wip"
  versioning_configuration_status = "Enabled"
  tags = merge(
    local.common_tags,
    {
      Name           = "aem-upgrade-static-assets-temp-wip"
      OWResourceName = "aem-upgrade-static-assets-temp-wip"
  })
}

####################
# Create s3 Bucket Policy
####################
resource "aws_s3_bucket_policy" "static_assests_s3_temp_wip" {
  bucket = module.static_assests_s3_temp_wip.bucket_id
  policy = data.aws_iam_policy_document.s3_static_assets_policy_doc_temp_wip.json
}