####################
# Get Terraform State from nrg-aem-prelive Workspace
####################
data "terraform_remote_state" "nrg_prelive_aem_pb" {
  backend = "remote"
  config = {
    organization = "nrg-digital"
    workspaces = {
      name = "nrg-aem-prod"
    }
  }
}

####################
# Get Terraform State from nrg-mb-aem-prelive Workspace
####################
data "terraform_remote_state" "nrg_prelive_aem_mb" {
  backend = "remote"
  config = {
    organization = "nrg-digital"
    workspaces = {
      name = "nrg-mb-aem-prod"
    }
  }
}

####################
# Get Terraform State from de-canada-prelive Workspace
####################
data "terraform_remote_state" "de-canada-prelive" {
  backend = "remote"
  config = {
    organization = "nrg-digital"
    workspaces = {
      name = "de-canada-prelive"
    }
  }
}

####################
# Get Terraform State from de-prelive Workspace
####################
data "terraform_remote_state" "de_prelive" {
  backend = "remote"
  config = {
    organization = "nrg-digital"
    workspaces = {
      name = "de-prelive"
    }
  }
}

####################
# Get Terraform State from gme-prelive Workspace
####################
data "terraform_remote_state" "gme_prelive" {
  backend = "remote"
  config = {
    organization = "nrg-digital"
    workspaces = {
      name = "gme-prelive"
    }
  }
}

####################
# Create Project specific IAM Policy for Ops s3 buckets 
####################
data "aws_iam_policy_document" "nrg_prelive_ops_s3_read_write_policy" {
  version = "2012-10-17"

  statement {
    sid     = "ListObjectsInBucket"
    effect  = "Allow"
    actions = ["s3:ListBucket"]
    resources = [
      "arn:aws:s3:::${data.terraform_remote_state.nrg_prelive_aem_pb.outputs.s3_nrg_prod_digital_ops_assets_bucket_id}",
      "arn:aws:s3:::${data.terraform_remote_state.nrg_prelive_aem_mb.outputs.s3_nrg_prod_digital_ops_assets_bucket_id}"
    ]
    condition {
      test     = "StringLike"
      variable = "s3:prefix"
      values = [
        "*/prelive/*",
      ]
    }
  }

  statement {
    sid     = "S3WriteAccess"
    effect  = "Allow"
    actions = ["s3:*Object"]
    resources = [
      "arn:aws:s3:::${data.terraform_remote_state.nrg_prelive_aem_pb.outputs.s3_nrg_prod_digital_ops_assets_bucket_id}/*/prelive/*",
      "arn:aws:s3:::${data.terraform_remote_state.nrg_prelive_aem_mb.outputs.s3_nrg_prod_digital_ops_assets_bucket_id}/*/prelive/*"
    ]
  }

}

####################
# Create Project specific IAM Policy for Ops s3 buckets 
####################
data "aws_iam_policy_document" "de_canada_prelive_ops_s3_read_write_bucket_policy" {
  version = "2012-10-17"

  statement {
    sid     = "ListObjectsInBucket"
    effect  = "Allow"
    actions = ["s3:ListBucket"]
    resources = [
      "arn:aws:s3:::${data.terraform_remote_state.de-canada-prelive.outputs.s3_de_canada_prelive_digital_ops_assets_bucket_id}" 
    ]
    condition {
      test     = "StringLike"
      variable = "s3:prefix"
      values = [
        "*/prelive/*"
      ]
    }
  }

  statement {
    sid     = "S3WriteAccess"
    effect  = "Allow"
    actions = ["s3:*Object"]
    resources = [
      "arn:aws:s3:::${data.terraform_remote_state.de-canada-prelive.outputs.s3_de_canada_prelive_digital_ops_assets_bucket_id}/*/prelive/*"
    ]
  }
}


####################
# Create Project specific IAM Policy for Ops s3 buckets for de-prelive account
####################
data "aws_iam_policy_document" "de_prelive_ops_s3_read_write_bucket_policy" {
  version = "2012-10-17"

  statement {
    sid     = "ListObjectsInBucket"
    effect  = "Allow"
    actions = ["s3:ListBucket"]
    resources = [
      "arn:aws:s3:::${data.terraform_remote_state.de_prelive.outputs.s3_ops_bucket_id}" 
    ]
    condition {
      test     = "StringLike"
      variable = "s3:prefix"
      values = [
        "*/prelive/*"
      ]
    }
  }

  statement {
    sid     = "S3WriteAccess"
    effect  = "Allow"
    actions = ["s3:*Object"]
    resources = [
      "arn:aws:s3:::${data.terraform_remote_state.de_prelive.outputs.s3_ops_bucket_id}/*/prelive/*"
    ]
  }
}


####################
# Create Project specific IAM Policy for Ops s3 buckets for gme-prelive account
####################
data "aws_iam_policy_document" "gme_prelive_ops_s3_read_write_bucket_policy" {
  version = "2012-10-17"

  statement {
    sid     = "ListObjectsInBucket"
    effect  = "Allow"
    actions = ["s3:ListBucket"]
    resources = [
      "arn:aws:s3:::${data.terraform_remote_state.gme_prelive.outputs.s3_ops_bucket_id}" 
    ]
    condition {
      test     = "StringLike"
      variable = "s3:prefix"
      values = [
        "*/prelive/*"
      ]
    }
  }

  statement {
    sid     = "S3WriteAccess"
    effect  = "Allow"
    actions = ["s3:*Object"]
    resources = [
      "arn:aws:s3:::${data.terraform_remote_state.gme_prelive.outputs.s3_ops_bucket_id}/*/prelive/*"
    ]
  }
}



####################
# Setup App Service Account for allowing uploads/updates to file on Ops s3 bucket
####################
resource "aws_iam_user" "app_svc_acct_nrg_ops_prelive_user" {
  name = "svc-app-acct-nrg-ops-prelive"
}

module "terraform_cloud_app_svc_acct_nrg_ops_prelive" {
  source = "app.terraform.io/nrg-digital/cloudops-crossaccount-role/aws"
  providers = {
    aws = aws.nrg_prod
  }

  role_name            = "svc-app-acct-nrg-ops-prelive"
  role_description     = "Cross-account Role for Access to Ops s3 Bucket for NRG prelive account"
  max_session_duration = 43200

  trusted_arns         = [aws_iam_user.app_svc_acct_nrg_ops_prelive_user.arn]
  policy_type          = local.policy_type
  managed_policy_names = []
  inline_policies = {
    NRG_Prelive_OPS_S3_Access = data.aws_iam_policy_document.nrg_prelive_ops_s3_read_write_policy.json
  }
}

####################
# Setup DE CA cross account role  to allow uploads/updates to file on Ops s3 bucket
####################
module "terraform_cloud_app_svc_acct_de_canada_ops_prelive" {
  source = "app.terraform.io/nrg-digital/cloudops-crossaccount-role/aws"
  providers = {
    aws = aws.de_canada_prelive
  }

  role_name            = "svc-app-acct-de-canada-ops-prelive"
  role_description     = "Cross-account Role for Access to Ops s3 Bucket for DE Canada Prelive account"
  max_session_duration = 43200

  trusted_arns         = [aws_iam_user.app_svc_acct_nrg_ops_prelive_user.arn]
  policy_type          = local.policy_type
  managed_policy_names = []
  inline_policies = {
    DE_CA_Prelive_OPS_S3_Access = data.aws_iam_policy_document.de_canada_prelive_ops_s3_read_write_bucket_policy.json
  }
}

####################
# Setup DE PRELIVE cross account role  to allow uploads/updates to file on Ops s3 bucket
####################
module "terraform_cloud_app_svc_acct_de_ops_prelive" {
  source = "app.terraform.io/nrg-digital/cloudops-crossaccount-role/aws"
  providers = {
    aws = aws.de_prelive
  }

  role_name            = "svc-app-acct-de-ops-prelive"
  role_description     = "Cross-account Role for Access to Ops s3 Bucket for DE PRELIVE account"
  max_session_duration = 43200

  trusted_arns         = [aws_iam_user.app_svc_acct_nrg_ops_prelive_user.arn]
  policy_type          = local.policy_type
  managed_policy_names = []
  inline_policies = {
    DE_Prelive_OPS_S3_Access = data.aws_iam_policy_document.de_prelive_ops_s3_read_write_bucket_policy.json
  }
}

####################
# Setup GME PRELIVE cross account role  to allow uploads/updates to file on Ops s3 bucket
####################
module "terraform_cloud_app_svc_acct_gme_ops_prelive" {
  source = "app.terraform.io/nrg-digital/cloudops-crossaccount-role/aws"
  providers = {
    aws = aws.gme_prelive
  }

  role_name            = "svc-app-acct-gme-ops-prelive"
  role_description     = "Cross-account Role for Access to Ops s3 Bucket for GME PRELIVE account"
  max_session_duration = 43200

  trusted_arns         = [aws_iam_user.app_svc_acct_nrg_ops_prelive_user.arn]
  policy_type          = local.policy_type
  managed_policy_names = []
  inline_policies = {
    GME_Prelive_OPS_S3_Access = data.aws_iam_policy_document.gme_prelive_ops_s3_read_write_bucket_policy.json
  }
}


resource "aws_iam_user_policy" "app_svc_acct_nrg_ops_prelive_user_assume_role_policy" {
  user = aws_iam_user.app_svc_acct_nrg_ops_prelive_user.id
  name = "CrossAccountRoles"

  policy = <<-POLICY
    {
      "Version": "2012-10-17",
      "Statement": {
        "Effect": "Allow",
        "Action": "sts:AssumeRole",
        "Resource": [
          "${module.terraform_cloud_app_svc_acct_nrg_ops_prelive.role_arn}",
          "${module.terraform_cloud_app_svc_acct_de_canada_ops_prelive.role_arn}",
          "${module.terraform_cloud_app_svc_acct_de_ops_prelive.role_arn}",
          "${module.terraform_cloud_app_svc_acct_gme_ops_prelive.role_arn}"
        ]
      }
    }
  POLICY
}
