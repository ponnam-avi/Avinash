provider "aws" {
  alias = "TerraformCloudExecutionRole-064447660393"
  region              = "us-east-1"
  allowed_account_ids = ["064447660393"]
  assume_role {
    role_arn     = "arn:aws:iam::064447660393:role/TerraformCloudExecutionRole"
    session_name = "svc-terraform-cloud-TerraformCloudExecutionRole"
  }
}

module "cloud_health_role_064447660393" {

  source = "../../modules/cross-account-role"
  providers = {
    aws = aws.TerraformCloudExecutionRole-064447660393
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
  alias = "TerraformCloudExecutionRole-769962010353"
  region              = "us-east-1"
  allowed_account_ids = ["769962010353"]
  assume_role {
    role_arn     = "arn:aws:iam::769962010353:role/TerraformCloudExecutionRole"
    session_name = "svc-terraform-cloud-TerraformCloudExecutionRole"
  }
}

module "cloud_health_role_769962010353" {

  source = "../../modules/cross-account-role"
  providers = {
    aws = aws.TerraformCloudExecutionRole-769962010353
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
  alias = "TerraformCloudExecutionRole-095335634914"
  region              = "us-east-1"
  allowed_account_ids = ["095335634914"]
  assume_role {
    role_arn     = "arn:aws:iam::095335634914:role/TerraformCloudExecutionRole"
    session_name = "svc-terraform-cloud-TerraformCloudExecutionRole"
  }
}

module "cloud_health_role_095335634914" {

  source = "../../modules/cross-account-role"
  providers = {
    aws = aws.TerraformCloudExecutionRole-095335634914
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
  alias = "TerraformCloudExecutionRole-957172867324"
  region              = "us-east-1"
  allowed_account_ids = ["957172867324"]
  assume_role {
    role_arn     = "arn:aws:iam::957172867324:role/TerraformCloudExecutionRole"
    session_name = "svc-terraform-cloud-TerraformCloudExecutionRole"
  }
}

module "cloud_health_role_957172867324" {

  source = "../../modules/cross-account-role"
  providers = {
    aws = aws.TerraformCloudExecutionRole-957172867324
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
  alias = "TerraformCloudExecutionRole-554569679915"
  region              = "us-east-1"
  allowed_account_ids = ["554569679915"]
  assume_role {
    role_arn     = "arn:aws:iam::554569679915:role/TerraformCloudExecutionRole"
    session_name = "svc-terraform-cloud-TerraformCloudExecutionRole"
  }
}

module "cloud_health_role_554569679915" {

  source = "../../modules/cross-account-role"
  providers = {
    aws = aws.TerraformCloudExecutionRole-554569679915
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
  alias = "TFC-787205648225"
  region              = "us-east-1"
  allowed_account_ids = ["787205648225"]
  assume_role {
    role_arn     = "arn:aws:iam::787205648225:role/TFC"
    session_name = "svc-terraform-cloud-TFC"
  }
}

module "cloud_health_role_787205648225" {

  source = "../../modules/cross-account-role"
  providers = {
    aws = aws.TFC-787205648225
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
  alias = "TFC-626199284241"
  region              = "us-east-1"
  allowed_account_ids = ["626199284241"]
  assume_role {
    role_arn     = "arn:aws:iam::626199284241:role/TFC"
    session_name = "svc-terraform-cloud-TFC"
  }
}

module "cloud_health_role_626199284241" {

  source = "../../modules/cross-account-role"
  providers = {
    aws = aws.TFC-626199284241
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
  alias = "TFC-270022030881"
  region              = "us-east-1"
  allowed_account_ids = ["270022030881"]
  assume_role {
    role_arn     = "arn:aws:iam::270022030881:role/TFC"
    session_name = "svc-terraform-cloud-TFC"
  }
}

module "cloud_health_role_270022030881" {

  source = "../../modules/cross-account-role"
  providers = {
    aws = aws.TFC-270022030881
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
  alias = "TFC-PreLive-576696469393"
  region              = "us-east-1"
  allowed_account_ids = ["576696469393"]
  assume_role {
    role_arn     = "arn:aws:iam::576696469393:role/TFC-PreLive"
    session_name = "svc-terraform-cloud-TFC-PreLive"
  }
}

module "cloud_health_role_576696469393" {

  source = "../../modules/cross-account-role"
  providers = {
    aws = aws.TFC-PreLive-576696469393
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
  alias = "TerraformCloudExecutionRole-906035210033"
  region              = "us-east-1"
  allowed_account_ids = ["906035210033"]
  assume_role {
    role_arn     = "arn:aws:iam::906035210033:role/TerraformCloudExecutionRole"
    session_name = "svc-terraform-cloud-TerraformCloudExecutionRole"
  }
}

module "cloud_health_role_906035210033" {

  source = "../../modules/cross-account-role"
  providers = {
    aws = aws.TerraformCloudExecutionRole-906035210033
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
  alias = "TerraformCloudExecutionRole-388794519493"
  region              = "us-east-1"
  allowed_account_ids = ["388794519493"]
  assume_role {
    role_arn     = "arn:aws:iam::388794519493:role/TerraformCloudExecutionRole"
    session_name = "svc-terraform-cloud-TerraformCloudExecutionRole"
  }
}

module "cloud_health_role_388794519493" {

  source = "../../modules/cross-account-role"
  providers = {
    aws = aws.TerraformCloudExecutionRole-388794519493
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
  alias = "TFC-PreLive-627895539472"
  region              = "us-east-1"
  allowed_account_ids = ["627895539472"]
  assume_role {
    role_arn     = "arn:aws:iam::627895539472:role/TFC-PreLive"
    session_name = "svc-terraform-cloud-TFC-PreLive"
  }
}

module "cloud_health_role_627895539472" {

  source = "../../modules/cross-account-role"
  providers = {
    aws = aws.TFC-PreLive-627895539472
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
  alias = "TFC-PreLive-834019731457"
  region              = "us-east-1"
  allowed_account_ids = ["834019731457"]
  assume_role {
    role_arn     = "arn:aws:iam::834019731457:role/TFC-PreLive"
    session_name = "svc-terraform-cloud-TFC-PreLive"
  }
}

module "cloud_health_role_834019731457" {

  source = "../../modules/cross-account-role"
  providers = {
    aws = aws.TFC-PreLive-834019731457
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
  alias = "TFC-PreLive-093917372856"
  region              = "us-east-1"
  allowed_account_ids = ["093917372856"]
  assume_role {
    role_arn     = "arn:aws:iam::093917372856:role/TFC-PreLive"
    session_name = "svc-terraform-cloud-TFC-PreLive"
  }
}

module "cloud_health_role_093917372856" {

  source = "../../modules/cross-account-role"
  providers = {
    aws = aws.TFC-PreLive-093917372856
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
  alias = "TFC-PreLive-273221498527"
  region              = "us-east-1"
  allowed_account_ids = ["273221498527"]
  assume_role {
    role_arn     = "arn:aws:iam::273221498527:role/TFC-PreLive"
    session_name = "svc-terraform-cloud-TFC-PreLive"
  }
}

module "cloud_health_role_273221498527" {

  source = "../../modules/cross-account-role"
  providers = {
    aws = aws.TFC-PreLive-273221498527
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
  alias = "TFC-PreLive-478349164252"
  region              = "us-east-1"
  allowed_account_ids = ["478349164252"]
  assume_role {
    role_arn     = "arn:aws:iam::478349164252:role/TFC-PreLive"
    session_name = "svc-terraform-cloud-TFC-PreLive"
  }
}

module "cloud_health_role_478349164252" {

  source = "../../modules/cross-account-role"
  providers = {
    aws = aws.TFC-PreLive-478349164252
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
  alias = "TFC-PreLive-224622384650"
  region              = "us-east-1"
  allowed_account_ids = ["224622384650"]
  assume_role {
    role_arn     = "arn:aws:iam::224622384650:role/TFC-PreLive"
    session_name = "svc-terraform-cloud-TFC-PreLive"
  }
}

module "cloud_health_role_224622384650" {

  source = "../../modules/cross-account-role"
  providers = {
    aws = aws.TFC-PreLive-224622384650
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

