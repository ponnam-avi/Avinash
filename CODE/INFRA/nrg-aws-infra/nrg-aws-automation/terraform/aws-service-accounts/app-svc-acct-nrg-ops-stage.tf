####################
# Get Terraform State from nrg-aem-stage Workspace
####################
data "terraform_remote_state" "nrg_stage_aem_pb" {
  backend = "remote"
  config = {
    organization = "nrg-digital"
    workspaces = {
      name = "nrg-aem-stage"
    }
  }
}

####################
# Get Terraform State from nrg-mb-aem-stage Workspace
####################
data "terraform_remote_state" "nrg_stage_aem_mb" {
  backend = "remote"
  config = {
    organization = "nrg-digital"
    workspaces = {
      name = "nrg-mb-aem-stage"
    }
  }
}

####################
# Get Terraform State from de-canada-stage Workspace
####################
data "terraform_remote_state" "de-canada-stage" {
  backend = "remote"
  config = {
    organization = "nrg-digital"
    workspaces = {
      name = "de-canada-stage"
    }
  }
}

####################
# Get Terraform State from de-stage Workspace
####################
data "terraform_remote_state" "de_stage" {
  backend = "remote"
  config = {
    organization = "nrg-digital"
    workspaces = {
      name = "de-stage"
    }
  }
}

####################
# Get Terraform State from gme-stage Workspace
####################
data "terraform_remote_state" "gme_stage" {
  backend = "remote"
  config = {
    organization = "nrg-digital"
    workspaces = {
      name = "gme-stage"
    }
  }
}

####################
# Create Project specific IAM Policy for Ops s3 buckets 
####################
data "aws_iam_policy_document" "nrg_stage_ops_s3_read_write_policy" {
  version = "2012-10-17"

  statement {
    sid     = "ListObjectsInBucket"
    effect  = "Allow"
    actions = ["s3:ListBucket"]
    resources = [
      "arn:aws:s3:::${data.terraform_remote_state.nrg_stage_aem_pb.outputs.s3_nrg_stage_digital_ops_assets_bucket_id}",
      "arn:aws:s3:::${data.terraform_remote_state.nrg_stage_aem_mb.outputs.s3_nrg_stage_digital_ops_assets_bucket_id}"
    ]
    condition {
      test     = "StringLike"
      variable = "s3:prefix"
      values = [
        "*/stage/*",
      ]
    }
  }

  statement {
    sid     = "S3WriteAccess"
    effect  = "Allow"
    actions = ["s3:*Object"]
    resources = [
      "arn:aws:s3:::${data.terraform_remote_state.nrg_stage_aem_pb.outputs.s3_nrg_stage_digital_ops_assets_bucket_id}/*/stage/*",
      "arn:aws:s3:::${data.terraform_remote_state.nrg_stage_aem_mb.outputs.s3_nrg_stage_digital_ops_assets_bucket_id}/*/stage/*"
    ]
  }
}

####################
# Create Project specific IAM Policy for Ops s3 buckets 
####################
data "aws_iam_policy_document" "de_canada_stage_ops_s3_read_write_bucket_policy" {
  version = "2012-10-17"

  statement {
    sid     = "ListObjectsInBucket"
    effect  = "Allow"
    actions = ["s3:ListBucket"]
    resources = [
      "arn:aws:s3:::${data.terraform_remote_state.de-canada-stage.outputs.s3_de_canada_stage_digital_ops_assets_bucket_id}" 
    ]
    condition {
      test     = "StringLike"
      variable = "s3:prefix"
      values = [
        "*/stage/*"
      ]
    }
  }

  statement {
    sid     = "S3WriteAccess"
    effect  = "Allow"
    actions = ["s3:*Object"]
    resources = [
      "arn:aws:s3:::${data.terraform_remote_state.de-canada-stage.outputs.s3_de_canada_stage_digital_ops_assets_bucket_id}/*/stage/*"
    ]
  }
}


####################
# Create Project specific IAM Policy for Ops s3 buckets for de-stage account
####################
data "aws_iam_policy_document" "de_stage_ops_s3_read_write_bucket_policy" {
  version = "2012-10-17"

  statement {
    sid     = "ListObjectsInBucket"
    effect  = "Allow"
    actions = ["s3:ListBucket"]
    resources = [
      "arn:aws:s3:::${data.terraform_remote_state.de_stage.outputs.s3_ops_bucket_id}" 
    ]
    condition {
      test     = "StringLike"
      variable = "s3:prefix"
      values = [
        "*/stage/*"
      ]
    }
  }

  statement {
    sid     = "S3WriteAccess"
    effect  = "Allow"
    actions = ["s3:*Object"]
    resources = [
      "arn:aws:s3:::${data.terraform_remote_state.de_stage.outputs.s3_ops_bucket_id}/*/stage/*"
    ]
  }
}


####################
# Create Project specific IAM Policy for Ops s3 buckets for gme-stage account
####################
data "aws_iam_policy_document" "gme_stage_ops_s3_read_write_bucket_policy" {
  version = "2012-10-17"

  statement {
    sid     = "ListObjectsInBucket"
    effect  = "Allow"
    actions = ["s3:ListBucket"]
    resources = [
      "arn:aws:s3:::${data.terraform_remote_state.gme_stage.outputs.s3_ops_bucket_id}" 
    ]
    condition {
      test     = "StringLike"
      variable = "s3:prefix"
      values = [
        "*/stage/*"
      ]
    }
  }

  statement {
    sid     = "S3WriteAccess"
    effect  = "Allow"
    actions = ["s3:*Object"]
    resources = [
      "arn:aws:s3:::${data.terraform_remote_state.gme_stage.outputs.s3_ops_bucket_id}/*/stage/*"
    ]
  }
}





####################
# Setup App Service Account for allowing uploads/updates to file on Ops s3 bucket
####################
resource "aws_iam_user" "app_svc_acct_nrg_ops_stage_user" {
  name = "svc-app-acct-nrg-ops-stage"
}

module "terraform_cloud_app_svc_acct_nrg_ops_stage" {
  source = "app.terraform.io/nrg-digital/cloudops-crossaccount-role/aws"
  providers = {
    aws = aws.nrg_stage
  }

  role_name            = "svc-app-acct-nrg-ops-stage"
  role_description     = "Cross-account Role for Access to Ops s3 Bucket for NRG stage account"
  max_session_duration = 43200

  trusted_arns         = [aws_iam_user.app_svc_acct_nrg_ops_stage_user.arn]
  policy_type          = local.policy_type
  managed_policy_names = []
  inline_policies = {
    NRG_Stage_OPS_S3_Access = data.aws_iam_policy_document.nrg_stage_ops_s3_read_write_policy.json
  }
}

####################
# Setup DE CA cross account role  to allow uploads/updates to file on Ops s3 bucket
####################
module "terraform_cloud_app_svc_acct_de_canada_ops_stage" {
  source = "app.terraform.io/nrg-digital/cloudops-crossaccount-role/aws"
  providers = {
    aws = aws.de_canada_stage
  }

  role_name            = "svc-app-acct-de-canada-ops-stage"
  role_description     = "Cross-account Role for Access to Ops s3 Bucket for DE Canada Stage account"
  max_session_duration = 43200

  trusted_arns         = [aws_iam_user.app_svc_acct_nrg_ops_stage_user.arn]
  policy_type          = local.policy_type
  managed_policy_names = []
  inline_policies = {
    DE_CA_Stage_OPS_S3_Access = data.aws_iam_policy_document.de_canada_stage_ops_s3_read_write_bucket_policy.json
  }
}

####################
# Setup DE STAGE cross account role  to allow uploads/updates to file on Ops s3 bucket
####################
module "terraform_cloud_app_svc_acct_de_ops_stage" {
  source = "app.terraform.io/nrg-digital/cloudops-crossaccount-role/aws"
  providers = {
    aws = aws.de_stage
  }

  role_name            = "svc-app-acct-de-ops-stage"
  role_description     = "Cross-account Role for Access to Ops s3 Bucket for DE STAGE account"
  max_session_duration = 43200

  trusted_arns         = [aws_iam_user.app_svc_acct_nrg_ops_stage_user.arn]
  policy_type          = local.policy_type
  managed_policy_names = []
  inline_policies = {
    DE_Stage_OPS_S3_Access = data.aws_iam_policy_document.de_stage_ops_s3_read_write_bucket_policy.json
  }
}

####################
# Setup GME STAGE cross account role  to allow uploads/updates to file on Ops s3 bucket
####################
module "terraform_cloud_app_svc_acct_gme_ops_stage" {
  source = "app.terraform.io/nrg-digital/cloudops-crossaccount-role/aws"
  providers = {
    aws = aws.gme_stage
  }

  role_name            = "svc-app-acct-gme-ops-stage"
  role_description     = "Cross-account Role for Access to Ops s3 Bucket for GME STAGE account"
  max_session_duration = 43200

  trusted_arns         = [aws_iam_user.app_svc_acct_nrg_ops_stage_user.arn]
  policy_type          = local.policy_type
  managed_policy_names = []
  inline_policies = {
    GME_Stage_OPS_S3_Access = data.aws_iam_policy_document.gme_stage_ops_s3_read_write_bucket_policy.json
  }
}


resource "aws_iam_user_policy" "app_svc_acct_nrg_ops_stage_user_assume_role_policy" {
  user = aws_iam_user.app_svc_acct_nrg_ops_stage_user.id
  name = "CrossAccountRoles"

  policy = <<-POLICY
    {
      "Version": "2012-10-17",
      "Statement": {
        "Effect": "Allow",
        "Action": "sts:AssumeRole",
        "Resource": [
          "${module.terraform_cloud_app_svc_acct_nrg_ops_stage.role_arn}",
          "${module.terraform_cloud_app_svc_acct_de_canada_ops_stage.role_arn}",
          "${module.terraform_cloud_app_svc_acct_de_ops_stage.role_arn}",
          "${module.terraform_cloud_app_svc_acct_gme_ops_stage.role_arn}"
        ]
      }
    }
  POLICY
}
