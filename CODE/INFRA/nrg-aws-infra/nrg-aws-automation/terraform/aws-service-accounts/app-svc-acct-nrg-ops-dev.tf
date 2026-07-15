####################
# Get Terraform State from nrg-aem-dev Workspace
####################
data "terraform_remote_state" "nrg_dev_aem_pb" {
  backend = "remote"
  config = {
    organization = "nrg-digital"
    workspaces = {
      name = "nrg-aem-dev"
    }
  }
}

####################
# Get Terraform State from nrg-mb-aem-dev Workspace
####################
data "terraform_remote_state" "nrg_dev_aem_mb" {
  backend = "remote"
  config = {
    organization = "nrg-digital"
    workspaces = {
      name = "nrg-mb-aem-dev"
    }
  }
}

####################
# Get Terraform State from de-canada-dev Workspace
####################
data "terraform_remote_state" "de-canada-dev" {
  backend = "remote"
  config = {
    organization = "nrg-digital"
    workspaces = {
      name = "de-canada-dev"
    }
  }
}

####################
# Get Terraform State from de-dev Workspace
####################
data "terraform_remote_state" "de_dev" {
  backend = "remote"
  config = {
    organization = "nrg-digital"
    workspaces = {
      name = "de-dev"
    }
  }
}

####################
# Get Terraform State from gme-dev Workspace
####################
data "terraform_remote_state" "gme_dev" {
  backend = "remote"
  config = {
    organization = "nrg-digital"
    workspaces = {
      name = "gme-dev"
    }
  }
}

####################
# Create Project specific IAM Policy for Ops s3 buckets 
####################
data "aws_iam_policy_document" "nrg_dev_ops_s3_read_write_bucket_policy" {
  version = "2012-10-17"

  statement {
    sid     = "ListObjectsInBucket"
    effect  = "Allow"
    actions = ["s3:ListBucket"]
    resources = [
      "arn:aws:s3:::${data.terraform_remote_state.nrg_dev_aem_pb.outputs.s3_nrg_dev_digital_ops_assets_bucket_id}",
      "arn:aws:s3:::${data.terraform_remote_state.nrg_dev_aem_mb.outputs.s3_nrg_dev_digital_ops_assets_bucket_id}"
    ]
    condition {
      test     = "StringLike"
      variable = "s3:prefix"
      values = [
        "*/dev/*"
      ]
    }
  }

  statement {
    sid     = "S3WriteAccess"
    effect  = "Allow"
    actions = ["s3:*Object"]
    resources = [
      "arn:aws:s3:::${data.terraform_remote_state.nrg_dev_aem_pb.outputs.s3_nrg_dev_digital_ops_assets_bucket_id}/*/dev/*",
      "arn:aws:s3:::${data.terraform_remote_state.nrg_dev_aem_mb.outputs.s3_nrg_dev_digital_ops_assets_bucket_id}/*/dev/*"
    ]
  }

}

####################
# Create Project specific IAM Policy for Ops s3 buckets 
####################
data "aws_iam_policy_document" "de_canada_dev_ops_s3_read_write_bucket_policy" {
  version = "2012-10-17"

  statement {
    sid     = "ListObjectsInBucket"
    effect  = "Allow"
    actions = ["s3:ListBucket"]
    resources = [
      "arn:aws:s3:::${data.terraform_remote_state.de-canada-dev.outputs.s3_de_canada_dev_digital_ops_assets_bucket_id}" 
    ]
    condition {
      test     = "StringLike"
      variable = "s3:prefix"
      values = [
        "*/dev/*"
      ]
    }
  }

  statement {
    sid     = "S3WriteAccess"
    effect  = "Allow"
    actions = ["s3:*Object"]
    resources = [
      "arn:aws:s3:::${data.terraform_remote_state.de-canada-dev.outputs.s3_de_canada_dev_digital_ops_assets_bucket_id}/*/dev/*"
    ]
  }
}


####################
# Create Project specific IAM Policy for Ops s3 buckets for de-dev account
####################
data "aws_iam_policy_document" "de_dev_ops_s3_read_write_bucket_policy" {
  version = "2012-10-17"

  statement {
    sid     = "ListObjectsInBucket"
    effect  = "Allow"
    actions = ["s3:ListBucket"]
    resources = [
      "arn:aws:s3:::${data.terraform_remote_state.de_dev.outputs.s3_ops_bucket_id}" 
    ]
    condition {
      test     = "StringLike"
      variable = "s3:prefix"
      values = [
        "*/dev/*"
      ]
    }
  }

  statement {
    sid     = "S3WriteAccess"
    effect  = "Allow"
    actions = ["s3:*Object"]
    resources = [
      "arn:aws:s3:::${data.terraform_remote_state.de_dev.outputs.s3_ops_bucket_id}/*/dev/*"
    ]
  }
}


####################
# Create Project specific IAM Policy for Ops s3 buckets for gme-dev account
####################
data "aws_iam_policy_document" "gme_dev_ops_s3_read_write_bucket_policy" {
  version = "2012-10-17"

  statement {
    sid     = "ListObjectsInBucket"
    effect  = "Allow"
    actions = ["s3:ListBucket"]
    resources = [
      "arn:aws:s3:::${data.terraform_remote_state.gme_dev.outputs.s3_ops_bucket_id}" 
    ]
    condition {
      test     = "StringLike"
      variable = "s3:prefix"
      values = [
        "*/dev/*"
      ]
    }
  }

  statement {
    sid     = "S3WriteAccess"
    effect  = "Allow"
    actions = ["s3:*Object"]
    resources = [
      "arn:aws:s3:::${data.terraform_remote_state.gme_dev.outputs.s3_ops_bucket_id}/*/dev/*"
    ]
  }
}

####################
# Setup App Service Account for allowing uploads/updates to file on Ops s3 bucket
####################
resource "aws_iam_user" "app_svc_acct_nrg_ops_dev_user" {
  name = "svc-app-acct-nrg-ops-dev"
}

module "terraform_cloud_app_svc_acct_nrg_ops_dev" {
  source = "app.terraform.io/nrg-digital/cloudops-crossaccount-role/aws"
  providers = {
    aws = aws.nrg_dev
  }

  role_name            = "svc-app-acct-nrg-ops-dev"
  role_description     = "Cross-account Role for Access to Ops s3 Bucket for NRG DEV account"
  max_session_duration = 43200

  trusted_arns         = [aws_iam_user.app_svc_acct_nrg_ops_dev_user.arn]
  policy_type          = local.policy_type
  managed_policy_names = []
  inline_policies = {
    NRG_Dev_OPS_S3_Access = data.aws_iam_policy_document.nrg_dev_ops_s3_read_write_bucket_policy.json
  }
}

####################
# Setup DE CA cross account role  to allow uploads/updates to file on Ops s3 bucket
####################
module "terraform_cloud_app_svc_acct_de_canada_ops_dev" {
  source = "app.terraform.io/nrg-digital/cloudops-crossaccount-role/aws"
  providers = {
    aws = aws.de_canada_dev
  }

  role_name            = "svc-app-acct-de-canada-ops-dev"
  role_description     = "Cross-account Role for Access to Ops s3 Bucket for DE Canada DEV account"
  max_session_duration = 43200

  trusted_arns         = [aws_iam_user.app_svc_acct_nrg_ops_dev_user.arn]
  policy_type          = local.policy_type
  managed_policy_names = []
  inline_policies = {
    DE_CA_Dev_OPS_S3_Access = data.aws_iam_policy_document.de_canada_dev_ops_s3_read_write_bucket_policy.json
  }
}

####################
# Setup DE DEV cross account role  to allow uploads/updates to file on Ops s3 bucket
####################
module "terraform_cloud_app_svc_acct_de_ops_dev" {
  source = "app.terraform.io/nrg-digital/cloudops-crossaccount-role/aws"
  providers = {
    aws = aws.de_dev
  }

  role_name            = "svc-app-acct-de-ops-dev"
  role_description     = "Cross-account Role for Access to Ops s3 Bucket for DE DEV account"
  max_session_duration = 43200

  trusted_arns         = [aws_iam_user.app_svc_acct_nrg_ops_dev_user.arn]
  policy_type          = local.policy_type
  managed_policy_names = []
  inline_policies = {
    DE_Dev_OPS_S3_Access = data.aws_iam_policy_document.de_dev_ops_s3_read_write_bucket_policy.json
  }
}

####################
# Setup GME DEV cross account role  to allow uploads/updates to file on Ops s3 bucket
####################
module "terraform_cloud_app_svc_acct_gme_ops_dev" {
  source = "app.terraform.io/nrg-digital/cloudops-crossaccount-role/aws"
  providers = {
    aws = aws.gme_dev
  }

  role_name            = "svc-app-acct-gme-ops-dev"
  role_description     = "Cross-account Role for Access to Ops s3 Bucket for GME DEV account"
  max_session_duration = 43200

  trusted_arns         = [aws_iam_user.app_svc_acct_nrg_ops_dev_user.arn]
  policy_type          = local.policy_type
  managed_policy_names = []
  inline_policies = {
    GME_Dev_OPS_S3_Access = data.aws_iam_policy_document.gme_dev_ops_s3_read_write_bucket_policy.json
  }
}

resource "aws_iam_user_policy" "app_svc_acct_nrg_ops_dev_user_assume_role_policy" {
  user = aws_iam_user.app_svc_acct_nrg_ops_dev_user.id
  name = "CrossAccountRoles"

  policy = <<-POLICY
    {
      "Version": "2012-10-17",
      "Statement": {
        "Effect": "Allow",
        "Action": "sts:AssumeRole",
        "Resource": [
          "${module.terraform_cloud_app_svc_acct_nrg_ops_dev.role_arn}",
          "${module.terraform_cloud_app_svc_acct_de_canada_ops_dev.role_arn}",
          "${module.terraform_cloud_app_svc_acct_de_ops_dev.role_arn}",
          "${module.terraform_cloud_app_svc_acct_gme_ops_dev.role_arn}"
        ]
      }
    }
  POLICY
}