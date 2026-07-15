provider "aws" {
  alias = "TFC-Stage-130766781326"
  region              = "us-east-1"
  allowed_account_ids = ["130766781326"]
  assume_role {
    role_arn     = "arn:aws:iam::130766781326:role/TFC-Stage"
    session_name = "svc-terraform-cloud-TFC-Stage"
  }
}

module "cloud_health_role_130766781326" {

  source = "../../modules/cross-account-role"
  providers = {
    aws = aws.TFC-Stage-130766781326
  }
  role_name        = "TF_CloudHealth_Role"
  trusted_arns = [
    "arn:aws:iam::454464851268:root"
  ]
  policy_type          = "AWS"
  managed_policy_names = []
  inline_policies = {
    "TF_CloudHealth_Policy" = data.aws_iam_policy_document.cloudhealth.json
  }
}


provider "aws" {
  alias = "TFC-800960598020"
  region              = "us-east-1"
  allowed_account_ids = ["800960598020"]
  assume_role {
    role_arn     = "arn:aws:iam::800960598020:role/TFC"
    session_name = "svc-terraform-cloud-TFC"
  }
}

module "cloud_health_role_800960598020" {

  source = "../../modules/cross-account-role"
  providers = {
    aws = aws.TFC-800960598020
  }
  role_name        = "TF_CloudHealth_Role"
  trusted_arns = [
    "arn:aws:iam::454464851268:root"
  ]
  policy_type          = "AWS"
  managed_policy_names = []
  inline_policies = {
    "TF_CloudHealth_Policy" = data.aws_iam_policy_document.cloudhealth.json
  }
}


provider "aws" {
  alias = "TerraformCloudExecutionRole-193192731455"
  region              = "us-east-1"
  allowed_account_ids = ["193192731455"]
  assume_role {
    role_arn     = "arn:aws:iam::193192731455:role/TerraformCloudExecutionRole"
    session_name = "svc-terraform-cloud-TerraformCloudExecutionRole"
  }
}

module "cloud_health_role_193192731455" {

  source = "../../modules/cross-account-role"
  providers = {
    aws = aws.TerraformCloudExecutionRole-193192731455
  }
  role_name        = "TF_CloudHealth_Role"
  trusted_arns = [
    "arn:aws:iam::454464851268:root"
  ]
  policy_type          = "AWS"
  managed_policy_names = []
  inline_policies = {
    "TF_CloudHealth_Policy" = data.aws_iam_policy_document.cloudhealth.json
  }
}


provider "aws" {
  alias = "TFC-954395512151"
  region              = "us-east-1"
  allowed_account_ids = ["954395512151"]
  assume_role {
    role_arn     = "arn:aws:iam::954395512151:role/TFC"
    session_name = "svc-terraform-cloud-TFC"
  }
}

module "cloud_health_role_954395512151" {

  source = "../../modules/cross-account-role"
  providers = {
    aws = aws.TFC-954395512151
  }
  role_name        = "TF_CloudHealth_Role"
  trusted_arns = [
    "arn:aws:iam::454464851268:root"
  ]
  policy_type          = "AWS"
  managed_policy_names = []
  inline_policies = {
    "TF_CloudHealth_Policy" = data.aws_iam_policy_document.cloudhealth.json
  }
}


provider "aws" {
  alias = "TerraformCloudExecutionRole-630148108362"
  region              = "us-east-1"
  allowed_account_ids = ["630148108362"]
  assume_role {
    role_arn     = "arn:aws:iam::630148108362:role/TerraformCloudExecutionRole"
    session_name = "svc-terraform-cloud-TerraformCloudExecutionRole"
  }
}

module "cloud_health_role_630148108362" {

  source = "../../modules/cross-account-role"
  providers = {
    aws = aws.TerraformCloudExecutionRole-630148108362
  }
  role_name        = "TF_CloudHealth_Role"
  trusted_arns = [
    "arn:aws:iam::454464851268:root"
  ]
  policy_type          = "AWS"
  managed_policy_names = []
  inline_policies = {
    "TF_CloudHealth_Policy" = data.aws_iam_policy_document.cloudhealth.json
  }
}


provider "aws" {
  alias = "TerraformCloudExecutionRole-225754802699"
  region              = "us-east-1"
  allowed_account_ids = ["225754802699"]
  assume_role {
    role_arn     = "arn:aws:iam::225754802699:role/TerraformCloudExecutionRole"
    session_name = "svc-terraform-cloud-TerraformCloudExecutionRole"
  }
}

module "cloud_health_role_225754802699" {

  source = "../../modules/cross-account-role"
  providers = {
    aws = aws.TerraformCloudExecutionRole-225754802699
  }
  role_name        = "TF_CloudHealth_Role"
  trusted_arns = [
    "arn:aws:iam::454464851268:root"
  ]
  policy_type          = "AWS"
  managed_policy_names = []
  inline_policies = {
    "TF_CloudHealth_Policy" = data.aws_iam_policy_document.cloudhealth.json
  }
}


provider "aws" {
  alias = "TFC-330491591159"
  region              = "us-east-1"
  allowed_account_ids = ["330491591159"]
  assume_role {
    role_arn     = "arn:aws:iam::330491591159:role/TFC"
    session_name = "svc-terraform-cloud-TFC"
  }
}

module "cloud_health_role_330491591159" {

  source = "../../modules/cross-account-role"
  providers = {
    aws = aws.TFC-330491591159
  }
  role_name        = "TF_CloudHealth_Role"
  trusted_arns = [
    "arn:aws:iam::454464851268:root"
  ]
  policy_type          = "AWS"
  managed_policy_names = []
  inline_policies = {
    "TF_CloudHealth_Policy" = data.aws_iam_policy_document.cloudhealth.json
  }
}


provider "aws" {
  alias = "TFC-Stage-709159888633"
  region              = "us-east-1"
  allowed_account_ids = ["709159888633"]
  assume_role {
    role_arn     = "arn:aws:iam::709159888633:role/TFC-Stage"
    session_name = "svc-terraform-cloud-TFC-Stage"
  }
}

module "cloud_health_role_709159888633" {

  source = "../../modules/cross-account-role"
  providers = {
    aws = aws.TFC-Stage-709159888633
  }
  role_name        = "TF_CloudHealth_Role"
  trusted_arns = [
    "arn:aws:iam::454464851268:root"
  ]
  policy_type          = "AWS"
  managed_policy_names = []
  inline_policies = {
    "TF_CloudHealth_Policy" = data.aws_iam_policy_document.cloudhealth.json
  }
}


provider "aws" {
  alias = "TFC-Stage-729259867350"
  region              = "us-east-1"
  allowed_account_ids = ["729259867350"]
  assume_role {
    role_arn     = "arn:aws:iam::729259867350:role/TFC-Stage"
    session_name = "svc-terraform-cloud-TFC-Stage"
  }
}

module "cloud_health_role_729259867350" {

  source = "../../modules/cross-account-role"
  providers = {
    aws = aws.TFC-Stage-729259867350
  }
  role_name        = "TF_CloudHealth_Role"
  trusted_arns = [
    "arn:aws:iam::454464851268:root"
  ]
  policy_type          = "AWS"
  managed_policy_names = []
  inline_policies = {
    "TF_CloudHealth_Policy" = data.aws_iam_policy_document.cloudhealth.json
  }
}


provider "aws" {
  alias = "TFC-Stage-988316026609"
  region              = "us-east-1"
  allowed_account_ids = ["988316026609"]
  assume_role {
    role_arn     = "arn:aws:iam::988316026609:role/TFC-Stage"
    session_name = "svc-terraform-cloud-TFC-Stage"
  }
}

module "cloud_health_role_988316026609" {

  source = "../../modules/cross-account-role"
  providers = {
    aws = aws.TFC-Stage-988316026609
  }
  role_name        = "TF_CloudHealth_Role"
  trusted_arns = [
    "arn:aws:iam::454464851268:root"
  ]
  policy_type          = "AWS"
  managed_policy_names = []
  inline_policies = {
    "TF_CloudHealth_Policy" = data.aws_iam_policy_document.cloudhealth.json
  }
}


provider "aws" {
  alias = "TFC-Stage-520547606145"
  region              = "us-east-1"
  allowed_account_ids = ["520547606145"]
  assume_role {
    role_arn     = "arn:aws:iam::520547606145:role/TFC-Stage"
    session_name = "svc-terraform-cloud-TFC-Stage"
  }
}

module "cloud_health_role_520547606145" {

  source = "../../modules/cross-account-role"
  providers = {
    aws = aws.TFC-Stage-520547606145
  }
  role_name        = "TF_CloudHealth_Role"
  trusted_arns = [
    "arn:aws:iam::454464851268:root"
  ]
  policy_type          = "AWS"
  managed_policy_names = []
  inline_policies = {
    "TF_CloudHealth_Policy" = data.aws_iam_policy_document.cloudhealth.json
  }
}


provider "aws" {
  alias = "TFC-Stage-262262043861"
  region              = "us-east-1"
  allowed_account_ids = ["262262043861"]
  assume_role {
    role_arn     = "arn:aws:iam::262262043861:role/TFC-Stage"
    session_name = "svc-terraform-cloud-TFC-Stage"
  }
}

module "cloud_health_role_262262043861" {

  source = "../../modules/cross-account-role"
  providers = {
    aws = aws.TFC-Stage-262262043861
  }
  role_name        = "TF_CloudHealth_Role"
  trusted_arns = [
    "arn:aws:iam::454464851268:root"
  ]
  policy_type          = "AWS"
  managed_policy_names = []
  inline_policies = {
    "TF_CloudHealth_Policy" = data.aws_iam_policy_document.cloudhealth.json
  }
}


provider "aws" {
  alias = "TFC-Stage-995485478168"
  region              = "us-east-1"
  allowed_account_ids = ["995485478168"]
  assume_role {
    role_arn     = "arn:aws:iam::995485478168:role/TFC-Stage"
    session_name = "svc-terraform-cloud-TFC-Stage"
  }
}

module "cloud_health_role_995485478168" {

  source = "../../modules/cross-account-role"
  providers = {
    aws = aws.TFC-Stage-995485478168
  }
  role_name        = "TF_CloudHealth_Role"
  trusted_arns = [
    "arn:aws:iam::454464851268:root"
  ]
  policy_type          = "AWS"
  managed_policy_names = []
  inline_policies = {
    "TF_CloudHealth_Policy" = data.aws_iam_policy_document.cloudhealth.json
  }
}


provider "aws" {
  alias = "TFC-Stage-014981965549"
  region              = "us-east-1"
  allowed_account_ids = ["014981965549"]
  assume_role {
    role_arn     = "arn:aws:iam::014981965549:role/TFC-Stage"
    session_name = "svc-terraform-cloud-TFC-Stage"
  }
}

module "cloud_health_role_014981965549" {

  source = "../../modules/cross-account-role"
  providers = {
    aws = aws.TFC-Stage-014981965549
  }
  role_name        = "TF_CloudHealth_Role"
  trusted_arns = [
    "arn:aws:iam::454464851268:root"
  ]
  policy_type          = "AWS"
  managed_policy_names = []
  inline_policies = {
    "TF_CloudHealth_Policy" = data.aws_iam_policy_document.cloudhealth.json
  }
}


provider "aws" {
  alias = "TFC-Stage-013386291780"
  region              = "us-east-1"
  allowed_account_ids = ["013386291780"]
  assume_role {
    role_arn     = "arn:aws:iam::013386291780:role/TFC-Stage"
    session_name = "svc-terraform-cloud-TFC-Stage"
  }
}

module "cloud_health_role_013386291780" {

  source = "../../modules/cross-account-role"
  providers = {
    aws = aws.TFC-Stage-013386291780
  }
  role_name        = "TF_CloudHealth_Role"
  trusted_arns = [
    "arn:aws:iam::454464851268:root"
  ]
  policy_type          = "AWS"
  managed_policy_names = []
  inline_policies = {
    "TF_CloudHealth_Policy" = data.aws_iam_policy_document.cloudhealth.json
  }
}


provider "aws" {
  alias = "TFC-Stage-428915472314"
  region              = "us-east-1"
  allowed_account_ids = ["428915472314"]
  assume_role {
    role_arn     = "arn:aws:iam::428915472314:role/TFC-Stage"
    session_name = "svc-terraform-cloud-TFC-Stage"
  }
}

module "cloud_health_role_428915472314" {

  source = "../../modules/cross-account-role"
  providers = {
    aws = aws.TFC-Stage-428915472314
  }
  role_name        = "TF_CloudHealth_Role"
  trusted_arns = [
    "arn:aws:iam::454464851268:root"
  ]
  policy_type          = "AWS"
  managed_policy_names = []
  inline_policies = {
    "TF_CloudHealth_Policy" = data.aws_iam_policy_document.cloudhealth.json
  }
}


provider "aws" {
  alias = "TFC-Stage-048010989249"
  region              = "us-east-1"
  allowed_account_ids = ["048010989249"]
  assume_role {
    role_arn     = "arn:aws:iam::048010989249:role/TFC-Stage"
    session_name = "svc-terraform-cloud-TFC-Stage"
  }
}

module "cloud_health_role_048010989249" {

  source = "../../modules/cross-account-role"
  providers = {
    aws = aws.TFC-Stage-048010989249
  }
  role_name        = "TF_CloudHealth_Role"
  trusted_arns = [
    "arn:aws:iam::454464851268:root"
  ]
  policy_type          = "AWS"
  managed_policy_names = []
  inline_policies = {
    "TF_CloudHealth_Policy" = data.aws_iam_policy_document.cloudhealth.json
  }
}


provider "aws" {
  alias = "TFC-Stage-678658412915"
  region              = "us-east-1"
  allowed_account_ids = ["678658412915"]
  assume_role {
    role_arn     = "arn:aws:iam::678658412915:role/TFC-Stage"
    session_name = "svc-terraform-cloud-TFC-Stage"
  }
}

module "cloud_health_role_678658412915" {

  source = "../../modules/cross-account-role"
  providers = {
    aws = aws.TFC-Stage-678658412915
  }
  role_name        = "TF_CloudHealth_Role"
  trusted_arns = [
    "arn:aws:iam::454464851268:root"
  ]
  policy_type          = "AWS"
  managed_policy_names = []
  inline_policies = {
    "TF_CloudHealth_Policy" = data.aws_iam_policy_document.cloudhealth.json
  }
}

