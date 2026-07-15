####################
# Create policy documents for Genesys PureCloud Integration
# Used in role: svc-nrg-pci-genesys-purecloud-integration-role-prod
####################
data "aws_iam_policy_document" "genesys_purecloud_assume_role_policy" {
  statement {
    effect  = "Allow"
    actions = ["sts:AssumeRole"]

    principals {
      identifiers = ["arn:aws:iam::${local.genesys_purecloud_aws_account_id}:root"]
      type        = "AWS"
    }

    condition {
      test     = "StringEquals"
      variable = "sts:ExternalId"
      values   = [local.genesys_purecloud_aws_org_id]
    }
  }
}

####################
# Create IAM Policy Document for s3 Genesys PureCloud Bucket that is applied to the S3 bucket policy
####################
data "aws_iam_policy_document" "nrg_pci_prod_s3_genesys_purecloud_policy_doc" {
  statement {
    sid = "S3GenesysXferPolicy"

    effect = "Deny"

    actions = concat(
      local.s3_list_bucket,
      local.s3_read_object_actions,
      local.s3_write_object_actions
    )

    resources = [
      "${aws_s3_bucket.nrg_pci_prod_genesys_purecloud.arn}",
      "${aws_s3_bucket.nrg_pci_prod_genesys_purecloud.arn}/*"
    ]

    principals {
      type        = "AWS"
      identifiers = [data.terraform_remote_state.aws_service_account_workspace.outputs.svc_acct_nrg_pci_prod_genesys_s3_xfer_arn]
    }

    condition {
      test     = "StringNotEquals"
      variable = "aws:sourceVpce"
      values   = ["${aws_vpc_endpoint.nrg_pci_prod_s3_interface.id}"]
    }
  }

  ###
  # REMOVING ACCESSS TO ConvergeOne
  ###
  # statement {
  #   sid = "GenesysPureCloudCrossAccountRoleAccess"

  #   effect = "Allow"

  #   actions = [
  #     "s3:GetBucketLocation",
  #     "s3:GetEncryptionConfiguration"
  #   ]

  #   resources = [aws_s3_bucket.nrg_pci_prod_genesys_purecloud.arn]

  #   principals {
  #     type = "AWS"
  #     identifiers = [aws_iam_role.genesys_purecloud_role.arn]
  #   }
  # }

  # statement {
  #   sid = "GenesysPureCloudCrossAccountRolePutAccess"

  #   effect = "Allow"

  #   actions = [
  #     "s3:GetObject",
  #     "s3:PutObjectAcl"
  #   ]

  #   resources = ["${aws_s3_bucket.nrg_pci_prod_genesys_purecloud.arn}/*"]

  #   principals {
  #     type = "AWS"
  #     identifiers = [aws_iam_role.genesys_purecloud_role.arn]
  #   }
  # }
}

####################
# Create IAM Policy Document for Genesys PureCloud Bucket IAM Role
####################
data "aws_iam_policy_document" "nrg_pci_prod_genesys_purecloud_access" {

  statement {
    sid = "GenesysPureCloudGetBucketInfo"

    effect = "Allow"

    actions = [
      "s3:GetBucketLocation",
      "s3:GetEncryptionConfiguration"
    ]

    resources = ["${aws_s3_bucket.nrg_pci_prod_genesys_purecloud.arn}"]

  }

  statement {
    sid = "GenesysPureCloudCrossAccountRoleAccessPut"

    effect = "Allow"

    actions = [
      "s3:PutObject",
      "s3:PutObjectAcl"
    ]

    resources = ["${aws_s3_bucket.nrg_pci_prod_genesys_purecloud.arn}/*"]

  }
}
