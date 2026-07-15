provider "aws" {
  alias = "TFC-523045131764"
  region              = "us-east-1"
  allowed_account_ids = ["523045131764"]
  assume_role {
    role_arn     = "arn:aws:iam::523045131764:role/TFC"
    session_name = "svc-terraform-cloud-TFC"
  }
}

module "cloud_health_role_523045131764" {

  source = "../../modules/cross-account-role"
  providers = {
    aws = aws.TFC-523045131764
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
  alias = "TerraformCloudExecutionRole-668134750218"
  region              = "us-east-1"
  allowed_account_ids = ["668134750218"]
  assume_role {
    role_arn     = "arn:aws:iam::668134750218:role/TerraformCloudExecutionRole"
    session_name = "svc-terraform-cloud-TerraformCloudExecutionRole"
  }
}

module "cloud_health_role_668134750218" {

  source = "../../modules/cross-account-role"
  providers = {
    aws = aws.TerraformCloudExecutionRole-668134750218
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
  alias = "TFC-558224281434"
  region              = "us-east-1"
  allowed_account_ids = ["558224281434"]
  assume_role {
    role_arn     = "arn:aws:iam::558224281434:role/TFC"
    session_name = "svc-terraform-cloud-TFC"
  }
}

module "cloud_health_role_558224281434" {

  source = "../../modules/cross-account-role"
  providers = {
    aws = aws.TFC-558224281434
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
  alias = "TerraformCloudExecutionRole-712690437286"
  region              = "us-east-1"
  allowed_account_ids = ["712690437286"]
  assume_role {
    role_arn     = "arn:aws:iam::712690437286:role/TerraformCloudExecutionRole"
    session_name = "svc-terraform-cloud-TerraformCloudExecutionRole"
  }
}

module "cloud_health_role_712690437286" {

  source = "../../modules/cross-account-role"
  providers = {
    aws = aws.TerraformCloudExecutionRole-712690437286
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
  alias = "TerraformCloudExecutionRole-696972039301"
  region              = "us-east-1"
  allowed_account_ids = ["696972039301"]
  assume_role {
    role_arn     = "arn:aws:iam::696972039301:role/TerraformCloudExecutionRole"
    session_name = "svc-terraform-cloud-TerraformCloudExecutionRole"
  }
}

module "cloud_health_role_696972039301" {

  source = "../../modules/cross-account-role"
  providers = {
    aws = aws.TerraformCloudExecutionRole-696972039301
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
  alias = "TerraformCloudExecutionRole-256785994672"
  region              = "us-east-1"
  allowed_account_ids = ["256785994672"]
  assume_role {
    role_arn     = "arn:aws:iam::256785994672:role/TerraformCloudExecutionRole"
    session_name = "svc-terraform-cloud-TerraformCloudExecutionRole"
  }
}

module "cloud_health_role_256785994672" {

  source = "../../modules/cross-account-role"
  providers = {
    aws = aws.TerraformCloudExecutionRole-256785994672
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
  alias = "TerraformCloudExecutionRole-093770558507"
  region              = "us-east-1"
  allowed_account_ids = ["093770558507"]
  assume_role {
    role_arn     = "arn:aws:iam::093770558507:role/TerraformCloudExecutionRole"
    session_name = "svc-terraform-cloud-TerraformCloudExecutionRole"
  }
}

module "cloud_health_role_093770558507" {

  source = "../../modules/cross-account-role"
  providers = {
    aws = aws.TerraformCloudExecutionRole-093770558507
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
  alias = "TFC-Prod-746885600131"
  region              = "us-east-1"
  allowed_account_ids = ["746885600131"]
  assume_role {
    role_arn     = "arn:aws:iam::746885600131:role/TFC-Prod"
    session_name = "svc-terraform-cloud-TFC-Prod"
  }
}

module "cloud_health_role_746885600131" {

  source = "../../modules/cross-account-role"
  providers = {
    aws = aws.TFC-Prod-746885600131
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
  alias = "TFC-Prod-115460861271"
  region              = "us-east-1"
  allowed_account_ids = ["115460861271"]
  assume_role {
    role_arn     = "arn:aws:iam::115460861271:role/TFC-Prod"
    session_name = "svc-terraform-cloud-TFC-Prod"
  }
}

module "cloud_health_role_115460861271" {

  source = "../../modules/cross-account-role"
  providers = {
    aws = aws.TFC-Prod-115460861271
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
  alias = "TFC-Prod-491492812201"
  region              = "us-east-1"
  allowed_account_ids = ["491492812201"]
  assume_role {
    role_arn     = "arn:aws:iam::491492812201:role/TFC-Prod"
    session_name = "svc-terraform-cloud-TFC-Prod"
  }
}

module "cloud_health_role_491492812201" {

  source = "../../modules/cross-account-role"
  providers = {
    aws = aws.TFC-Prod-491492812201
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
  alias = "TFC-Prod-883476370907"
  region              = "us-east-1"
  allowed_account_ids = ["883476370907"]
  assume_role {
    role_arn     = "arn:aws:iam::883476370907:role/TFC-Prod"
    session_name = "svc-terraform-cloud-TFC-Prod"
  }
}

module "cloud_health_role_883476370907" {

  source = "../../modules/cross-account-role"
  providers = {
    aws = aws.TFC-Prod-883476370907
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
  alias = "TFC-Prod-516897679176"
  region              = "us-east-1"
  allowed_account_ids = ["516897679176"]
  assume_role {
    role_arn     = "arn:aws:iam::516897679176:role/TFC-Prod"
    session_name = "svc-terraform-cloud-TFC-Prod"
  }
}

module "cloud_health_role_516897679176" {

  source = "../../modules/cross-account-role"
  providers = {
    aws = aws.TFC-Prod-516897679176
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
  alias = "TFC-Prod-484809419074"
  region              = "us-east-1"
  allowed_account_ids = ["484809419074"]
  assume_role {
    role_arn     = "arn:aws:iam::484809419074:role/TFC-Prod"
    session_name = "svc-terraform-cloud-TFC-Prod"
  }
}

module "cloud_health_role_484809419074" {

  source = "../../modules/cross-account-role"
  providers = {
    aws = aws.TFC-Prod-484809419074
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
  alias = "TFC-Prod-512713925502"
  region              = "us-east-1"
  allowed_account_ids = ["512713925502"]
  assume_role {
    role_arn     = "arn:aws:iam::512713925502:role/TFC-Prod"
    session_name = "svc-terraform-cloud-TFC-Prod"
  }
}

module "cloud_health_role_512713925502" {

  source = "../../modules/cross-account-role"
  providers = {
    aws = aws.TFC-Prod-512713925502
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
  alias = "TFC-Prod-378089717335"
  region              = "us-east-1"
  allowed_account_ids = ["378089717335"]
  assume_role {
    role_arn     = "arn:aws:iam::378089717335:role/TFC-Prod"
    session_name = "svc-terraform-cloud-TFC-Prod"
  }
}

module "cloud_health_role_378089717335" {

  source = "../../modules/cross-account-role"
  providers = {
    aws = aws.TFC-Prod-378089717335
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
  alias = "TFC-Prod-623893955691"
  region              = "us-east-1"
  allowed_account_ids = ["623893955691"]
  assume_role {
    role_arn     = "arn:aws:iam::623893955691:role/TFC-Prod"
    session_name = "svc-terraform-cloud-TFC-Prod"
  }
}

module "cloud_health_role_623893955691" {

  source = "../../modules/cross-account-role"
  providers = {
    aws = aws.TFC-Prod-623893955691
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
  alias = "TFC-Prod-329470834093"
  region              = "us-east-1"
  allowed_account_ids = ["329470834093"]
  assume_role {
    role_arn     = "arn:aws:iam::329470834093:role/TFC-Prod"
    session_name = "svc-terraform-cloud-TFC-Prod"
  }
}

module "cloud_health_role_329470834093" {

  source = "../../modules/cross-account-role"
  providers = {
    aws = aws.TFC-Prod-329470834093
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
  alias = "TFC-Prod-680359174418"
  region              = "us-east-1"
  allowed_account_ids = ["680359174418"]
  assume_role {
    role_arn     = "arn:aws:iam::680359174418:role/TFC-Prod"
    session_name = "svc-terraform-cloud-TFC-Prod"
  }
}

module "cloud_health_role_680359174418" {

  source = "../../modules/cross-account-role"
  providers = {
    aws = aws.TFC-Prod-680359174418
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
  alias = "TFC-Prod-816353946394"
  region              = "us-east-1"
  allowed_account_ids = ["816353946394"]
  assume_role {
    role_arn     = "arn:aws:iam::816353946394:role/TFC-Prod"
    session_name = "svc-terraform-cloud-TFC-Prod"
  }
}

module "cloud_health_role_816353946394" {

  source = "../../modules/cross-account-role"
  providers = {
    aws = aws.TFC-Prod-816353946394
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
  alias = "TFC-Prod-093085101558"
  region              = "us-east-1"
  allowed_account_ids = ["093085101558"]
  assume_role {
    role_arn     = "arn:aws:iam::093085101558:role/TFC-Prod"
    session_name = "svc-terraform-cloud-TFC-Prod"
  }
}

module "cloud_health_role_093085101558" {

  source = "../../modules/cross-account-role"
  providers = {
    aws = aws.TFC-Prod-093085101558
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
  alias = "TFC-Prod-216250514325"
  region              = "us-east-1"
  allowed_account_ids = ["216250514325"]
  assume_role {
    role_arn     = "arn:aws:iam::216250514325:role/TFC-Prod"
    session_name = "svc-terraform-cloud-TFC-Prod"
  }
}

module "cloud_health_role_216250514325" {

  source = "../../modules/cross-account-role"
  providers = {
    aws = aws.TFC-Prod-216250514325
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
  alias = "TFC-Prod-972062586902"
  region              = "us-east-1"
  allowed_account_ids = ["972062586902"]
  assume_role {
    role_arn     = "arn:aws:iam::972062586902:role/TFC-Prod"
    session_name = "svc-terraform-cloud-TFC-Prod"
  }
}

module "cloud_health_role_972062586902" {

  source = "../../modules/cross-account-role"
  providers = {
    aws = aws.TFC-Prod-972062586902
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
  alias = "TFC-Prod-029088704968"
  region              = "us-east-1"
  allowed_account_ids = ["029088704968"]
  assume_role {
    role_arn     = "arn:aws:iam::029088704968:role/TFC-Prod"
    session_name = "svc-terraform-cloud-TFC-Prod"
  }
}

module "cloud_health_role_029088704968" {

  source = "../../modules/cross-account-role"
  providers = {
    aws = aws.TFC-Prod-029088704968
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
  alias = "TFC-Prod-426235489678"
  region              = "us-east-1"
  allowed_account_ids = ["426235489678"]
  assume_role {
    role_arn     = "arn:aws:iam::426235489678:role/TFC-Prod"
    session_name = "svc-terraform-cloud-TFC-Prod"
  }
}

module "cloud_health_role_426235489678" {

  source = "../../modules/cross-account-role"
  providers = {
    aws = aws.TFC-Prod-426235489678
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
  alias = "TFC-Prod-637217324376"
  region              = "us-east-1"
  allowed_account_ids = ["637217324376"]
  assume_role {
    role_arn     = "arn:aws:iam::637217324376:role/TFC-Prod"
    session_name = "svc-terraform-cloud-TFC-Prod"
  }
}

module "cloud_health_role_637217324376" {

  source = "../../modules/cross-account-role"
  providers = {
    aws = aws.TFC-Prod-637217324376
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
  alias = "TFC-Prod-062160495254"
  region              = "us-east-1"
  allowed_account_ids = ["062160495254"]
  assume_role {
    role_arn     = "arn:aws:iam::062160495254:role/TFC-Prod"
    session_name = "svc-terraform-cloud-TFC-Prod"
  }
}

module "cloud_health_role_062160495254" {

  source = "../../modules/cross-account-role"
  providers = {
    aws = aws.TFC-Prod-062160495254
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
  alias = "TFC-Prod-046794939989"
  region              = "us-east-1"
  allowed_account_ids = ["046794939989"]
  assume_role {
    role_arn     = "arn:aws:iam::046794939989:role/TFC-Prod"
    session_name = "svc-terraform-cloud-TFC-Prod"
  }
}

module "cloud_health_role_046794939989" {

  source = "../../modules/cross-account-role"
  providers = {
    aws = aws.TFC-Prod-046794939989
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
  alias = "TFC-Prod-511401002636"
  region              = "us-east-1"
  allowed_account_ids = ["511401002636"]
  assume_role {
    role_arn     = "arn:aws:iam::511401002636:role/TFC-Prod"
    session_name = "svc-terraform-cloud-TFC-Prod"
  }
}

module "cloud_health_role_511401002636" {

  source = "../../modules/cross-account-role"
  providers = {
    aws = aws.TFC-Prod-511401002636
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
  alias = "TFC-Prod-413383542235"
  region              = "us-east-1"
  allowed_account_ids = ["413383542235"]
  assume_role {
    role_arn     = "arn:aws:iam::413383542235:role/TFC-Prod"
    session_name = "svc-terraform-cloud-TFC-Prod"
  }
}

module "cloud_health_role_413383542235" {

  source = "../../modules/cross-account-role"
  providers = {
    aws = aws.TFC-Prod-413383542235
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
  alias = "TFC-Prod-040341551200"
  region              = "us-east-1"
  allowed_account_ids = ["040341551200"]
  assume_role {
    role_arn     = "arn:aws:iam::040341551200:role/TFC-Prod"
    session_name = "svc-terraform-cloud-TFC-Prod"
  }
}

module "cloud_health_role_040341551200" {

  source = "../../modules/cross-account-role"
  providers = {
    aws = aws.TFC-Prod-040341551200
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
  alias = "TFC-Prod-643821092485"
  region              = "us-east-1"
  allowed_account_ids = ["643821092485"]
  assume_role {
    role_arn     = "arn:aws:iam::643821092485:role/TFC-Prod"
    session_name = "svc-terraform-cloud-TFC-Prod"
  }
}

module "cloud_health_role_643821092485" {

  source = "../../modules/cross-account-role"
  providers = {
    aws = aws.TFC-Prod-643821092485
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
  alias = "TFC-Prod-842386384324"
  region              = "us-east-1"
  allowed_account_ids = ["842386384324"]
  assume_role {
    role_arn     = "arn:aws:iam::842386384324:role/TFC-Prod"
    session_name = "svc-terraform-cloud-TFC-Prod"
  }
}

module "cloud_health_role_842386384324" {

  source = "../../modules/cross-account-role"
  providers = {
    aws = aws.TFC-Prod-842386384324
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
  alias = "TFC-Prod-011337023230"
  region              = "us-east-1"
  allowed_account_ids = ["011337023230"]
  assume_role {
    role_arn     = "arn:aws:iam::011337023230:role/TFC-Prod"
    session_name = "svc-terraform-cloud-TFC-Prod"
  }
}

module "cloud_health_role_011337023230" {

  source = "../../modules/cross-account-role"
  providers = {
    aws = aws.TFC-Prod-011337023230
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
  alias = "TFC-Prod-457289674159"
  region              = "us-east-1"
  allowed_account_ids = ["457289674159"]
  assume_role {
    role_arn     = "arn:aws:iam::457289674159:role/TFC-Prod"
    session_name = "svc-terraform-cloud-TFC-Prod"
  }
}

module "cloud_health_role_457289674159" {

  source = "../../modules/cross-account-role"
  providers = {
    aws = aws.TFC-Prod-457289674159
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
  alias = "TFC-Prod-808872007112"
  region              = "us-east-1"
  allowed_account_ids = ["808872007112"]
  assume_role {
    role_arn     = "arn:aws:iam::808872007112:role/TFC-Prod"
    session_name = "svc-terraform-cloud-TFC-Prod"
  }
}

module "cloud_health_role_808872007112" {

  source = "../../modules/cross-account-role"
  providers = {
    aws = aws.TFC-Prod-808872007112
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

