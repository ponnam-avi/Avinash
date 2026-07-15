
provider "aws" {
  alias = "TFC-Dev-883240998200"
  region              = "us-east-1"
  allowed_account_ids = ["883240998200"]
  assume_role {
    role_arn     = "arn:aws:iam::883240998200:role/TFC-Dev"
    session_name = "svc-terraform-cloud-TFC-Dev"
  }
}

module "cloud_health_role_883240998200" {

  source = "../../modules/cross-account-role"
  providers = {
    aws = aws.TFC-Dev-883240998200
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
  alias = "TFC-304290274547"
  region              = "us-east-1"
  allowed_account_ids = ["304290274547"]
  assume_role {
    role_arn     = "arn:aws:iam::304290274547:role/TFC"
    session_name = "svc-terraform-cloud-TFC"
  }
}

module "cloud_health_role_304290274547" {

  source = "../../modules/cross-account-role"
  providers = {
    aws = aws.TFC-304290274547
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
  alias = "TFC-516766560851"
  region              = "us-east-1"
  allowed_account_ids = ["516766560851"]
  assume_role {
    role_arn     = "arn:aws:iam::516766560851:role/TFC"
    session_name = "svc-terraform-cloud-TFC"
  }
}

module "cloud_health_role_516766560851" {

  source = "../../modules/cross-account-role"
  providers = {
    aws = aws.TFC-516766560851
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
  alias = "TerraformCloudExecutionRole-238455410366"
  region              = "us-east-1"
  allowed_account_ids = ["238455410366"]
  assume_role {
    role_arn     = "arn:aws:iam::238455410366:role/TerraformCloudExecutionRole"
    session_name = "svc-terraform-cloud-TerraformCloudExecutionRole"
  }
}

module "cloud_health_role_238455410366" {

  source = "../../modules/cross-account-role"
  providers = {
    aws = aws.TerraformCloudExecutionRole-238455410366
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
  alias = "TFC-750089980934"
  region              = "us-east-1"
  allowed_account_ids = ["750089980934"]
  assume_role {
    role_arn     = "arn:aws:iam::750089980934:role/TFC"
    session_name = "svc-terraform-cloud-TFC"
  }
}

module "cloud_health_role_750089980934" {

  source = "../../modules/cross-account-role"
  providers = {
    aws = aws.TFC-750089980934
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
  alias = "TerraformCloudExecutionRole-869161966180"
  region              = "us-east-1"
  allowed_account_ids = ["869161966180"]
  assume_role {
    role_arn     = "arn:aws:iam::869161966180:role/TerraformCloudExecutionRole"
    session_name = "svc-terraform-cloud-TerraformCloudExecutionRole"
  }
}

module "cloud_health_role_869161966180" {

  source = "../../modules/cross-account-role"
  providers = {
    aws = aws.TerraformCloudExecutionRole-869161966180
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
  alias = "TerraformCloudExecutionRole-637526694717"
  region              = "us-east-1"
  allowed_account_ids = ["637526694717"]
  assume_role {
    role_arn     = "arn:aws:iam::637526694717:role/TerraformCloudExecutionRole"
    session_name = "svc-terraform-cloud-TerraformCloudExecutionRole"
  }
}

module "cloud_health_role_637526694717" {

  source = "../../modules/cross-account-role"
  providers = {
    aws = aws.TerraformCloudExecutionRole-637526694717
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
  alias = "TerraformCloudExecutionRole-584304440172"
  region              = "us-east-1"
  allowed_account_ids = ["584304440172"]
  assume_role {
    role_arn     = "arn:aws:iam::584304440172:role/TerraformCloudExecutionRole"
    session_name = "svc-terraform-cloud-TerraformCloudExecutionRole"
  }
}

module "cloud_health_role_584304440172" {

  source = "../../modules/cross-account-role"
  providers = {
    aws = aws.TerraformCloudExecutionRole-584304440172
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
  alias = "TFC-125501863445"
  region              = "us-east-1"
  allowed_account_ids = ["125501863445"]
  assume_role {
    role_arn     = "arn:aws:iam::125501863445:role/TFC"
    session_name = "svc-terraform-cloud-TFC"
  }
}

module "cloud_health_role_125501863445" {

  source = "../../modules/cross-account-role"
  providers = {
    aws = aws.TFC-125501863445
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
  alias = "TFC-688747297709"
  region              = "us-east-1"
  allowed_account_ids = ["688747297709"]
  assume_role {
    role_arn     = "arn:aws:iam::688747297709:role/TFC"
    session_name = "svc-terraform-cloud-TFC"
  }
}

module "cloud_health_role_688747297709" {

  source = "../../modules/cross-account-role"
  providers = {
    aws = aws.TFC-688747297709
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
  alias = "TFC-Dev-389410116134"
  region              = "us-east-1"
  allowed_account_ids = ["389410116134"]
  assume_role {
    role_arn     = "arn:aws:iam::389410116134:role/TFC-Dev"
    session_name = "svc-terraform-cloud-TFC-Dev"
  }
}

module "cloud_health_role_389410116134" {

  source = "../../modules/cross-account-role"
  providers = {
    aws = aws.TFC-Dev-389410116134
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
  alias = "TFC-Dev-411441956033"
  region              = "us-east-1"
  allowed_account_ids = ["411441956033"]
  assume_role {
    role_arn     = "arn:aws:iam::411441956033:role/TFC-Dev"
    session_name = "svc-terraform-cloud-TFC-Dev"
  }
}

module "cloud_health_role_411441956033" {

  source = "../../modules/cross-account-role"
  providers = {
    aws = aws.TFC-Dev-411441956033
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
  alias = "TFC-Dev-490244157609"
  region              = "us-east-1"
  allowed_account_ids = ["490244157609"]
  assume_role {
    role_arn     = "arn:aws:iam::490244157609:role/TFC-Dev"
    session_name = "svc-terraform-cloud-TFC-Dev"
  }
}

module "cloud_health_role_490244157609" {

  source = "../../modules/cross-account-role"
  providers = {
    aws = aws.TFC-Dev-490244157609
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
  alias = "TFC-Dev-193241385549"
  region              = "us-east-1"
  allowed_account_ids = ["193241385549"]
  assume_role {
    role_arn     = "arn:aws:iam::193241385549:role/TFC-Dev"
    session_name = "svc-terraform-cloud-TFC-Dev"
  }
}

module "cloud_health_role_193241385549" {

  source = "../../modules/cross-account-role"
  providers = {
    aws = aws.TFC-Dev-193241385549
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
  alias = "TFC-Dev-265357431303"
  region              = "us-east-1"
  allowed_account_ids = ["265357431303"]
  assume_role {
    role_arn     = "arn:aws:iam::265357431303:role/TFC-Dev"
    session_name = "svc-terraform-cloud-TFC-Dev"
  }
}

module "cloud_health_role_265357431303" {

  source = "../../modules/cross-account-role"
  providers = {
    aws = aws.TFC-Dev-265357431303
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
  alias = "TFC-Dev-555145400920"
  region              = "us-east-1"
  allowed_account_ids = ["555145400920"]
  assume_role {
    role_arn     = "arn:aws:iam::555145400920:role/TFC-Dev"
    session_name = "svc-terraform-cloud-TFC-Dev"
  }
}

module "cloud_health_role_555145400920" {

  source = "../../modules/cross-account-role"
  providers = {
    aws = aws.TFC-Dev-555145400920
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
  alias = "TFC-Dev-993641892324"
  region              = "us-east-1"
  allowed_account_ids = ["993641892324"]
  assume_role {
    role_arn     = "arn:aws:iam::993641892324:role/TFC-Dev"
    session_name = "svc-terraform-cloud-TFC-Dev"
  }
}

module "cloud_health_role_993641892324" {

  source = "../../modules/cross-account-role"
  providers = {
    aws = aws.TFC-Dev-993641892324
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
  alias = "TFC-Dev-132995725112"
  region              = "us-east-1"
  allowed_account_ids = ["132995725112"]
  assume_role {
    role_arn     = "arn:aws:iam::132995725112:role/TFC-Dev"
    session_name = "svc-terraform-cloud-TFC-Dev"
  }
}

module "cloud_health_role_132995725112" {

  source = "../../modules/cross-account-role"
  providers = {
    aws = aws.TFC-Dev-132995725112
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
  alias = "TFC-Dev-883342541022"
  region              = "us-east-1"
  allowed_account_ids = ["883342541022"]
  assume_role {
    role_arn     = "arn:aws:iam::883342541022:role/TFC-Dev"
    session_name = "svc-terraform-cloud-TFC-Dev"
  }
}

module "cloud_health_role_883342541022" {

  source = "../../modules/cross-account-role"
  providers = {
    aws = aws.TFC-Dev-883342541022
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
  alias = "TFC-Dev-631825484016"
  region              = "us-east-1"
  allowed_account_ids = ["631825484016"]
  assume_role {
    role_arn     = "arn:aws:iam::631825484016:role/TFC-Dev"
    session_name = "svc-terraform-cloud-TFC-Dev"
  }
}

module "cloud_health_role_631825484016" {

  source = "../../modules/cross-account-role"
  providers = {
    aws = aws.TFC-Dev-631825484016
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
  alias = "TFC-Dev-683617076577"
  region              = "us-east-1"
  allowed_account_ids = ["683617076577"]
  assume_role {
    role_arn     = "arn:aws:iam::683617076577:role/TFC-Dev"
    session_name = "svc-terraform-cloud-TFC-Dev"
  }
}

module "cloud_health_role_683617076577" {

  source = "../../modules/cross-account-role"
  providers = {
    aws = aws.TFC-Dev-683617076577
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
  alias = "TFC-Dev-538706154049"
  region              = "us-east-1"
  allowed_account_ids = ["538706154049"]
  assume_role {
    role_arn     = "arn:aws:iam::538706154049:role/TFC-Dev"
    session_name = "svc-terraform-cloud-TFC-Dev"
  }
}

module "cloud_health_role_538706154049" {

  source = "../../modules/cross-account-role"
  providers = {
    aws = aws.TFC-Dev-538706154049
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
  alias = "TFC-672768401590"
  region              = "us-east-1"
  allowed_account_ids = ["672768401590"]
  assume_role {
    role_arn     = "arn:aws:iam::672768401590:role/TFC"
    session_name = "svc-terraform-cloud-TFC"
  }
}

module "cloud_health_role_672768401590" {

  source = "../../modules/cross-account-role"
  providers = {
    aws = aws.TFC-672768401590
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
  alias = "TFC-959756808972"
  region              = "us-east-1"
  allowed_account_ids = ["959756808972"]
  assume_role {
    role_arn     = "arn:aws:iam::959756808972:role/TFC"
    session_name = "svc-terraform-cloud-TFC"
  }
}

module "cloud_health_role_959756808972" {

  source = "../../modules/cross-account-role"
  providers = {
    aws = aws.TFC-959756808972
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
  alias = "TFC-Dev-336507940372"
  region              = "us-east-1"
  allowed_account_ids = ["336507940372"]
  assume_role {
    role_arn     = "arn:aws:iam::336507940372:role/TFC-Dev"
    session_name = "svc-terraform-cloud-TFC-Dev"
  }
}

module "cloud_health_role_336507940372" {

  source = "../../modules/cross-account-role"
  providers = {
    aws = aws.TFC-Dev-336507940372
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
  alias = "TFC-Dev-083837808427"
  region              = "us-east-1"
  allowed_account_ids = ["083837808427"]
  assume_role {
    role_arn     = "arn:aws:iam::083837808427:role/TFC-Dev"
    session_name = "svc-terraform-cloud-TFC-Dev"
  }
}

module "cloud_health_role_083837808427" {

  source = "../../modules/cross-account-role"
  providers = {
    aws = aws.TFC-Dev-083837808427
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
  alias = "TFC-Dev-943878440428"
  region              = "us-east-1"
  allowed_account_ids = ["943878440428"]
  assume_role {
    role_arn     = "arn:aws:iam::943878440428:role/TFC-Dev"
    session_name = "svc-terraform-cloud-TFC-Dev"
  }
}

module "cloud_health_role_943878440428" {

  source = "../../modules/cross-account-role"
  providers = {
    aws = aws.TFC-Dev-943878440428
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
  alias = "TFC-Dev-027165054099"
  region              = "us-east-1"
  allowed_account_ids = ["027165054099"]
  assume_role {
    role_arn     = "arn:aws:iam::027165054099:role/TFC-Dev"
    session_name = "svc-terraform-cloud-TFC-Dev"
  }
}

module "cloud_health_role_027165054099" {

  source = "../../modules/cross-account-role"
  providers = {
    aws = aws.TFC-Dev-027165054099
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
  alias = "TFC-Dev-618135416362"
  region              = "us-east-1"
  allowed_account_ids = ["618135416362"]
  assume_role {
    role_arn     = "arn:aws:iam::618135416362:role/TFC-Dev"
    session_name = "svc-terraform-cloud-TFC-Dev"
  }
}

module "cloud_health_role_618135416362" {

  source = "../../modules/cross-account-role"
  providers = {
    aws = aws.TFC-Dev-618135416362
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
  alias = "TFC-Dev-314133538955"
  region              = "us-east-1"
  allowed_account_ids = ["314133538955"]
  assume_role {
    role_arn     = "arn:aws:iam::314133538955:role/TFC-Dev"
    session_name = "svc-terraform-cloud-TFC-Dev"
  }
}

module "cloud_health_role_314133538955" {

  source = "../../modules/cross-account-role"
  providers = {
    aws = aws.TFC-Dev-314133538955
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
  alias = "TFC-Dev-229218735471"
  region              = "us-east-1"
  allowed_account_ids = ["229218735471"]
  assume_role {
    role_arn     = "arn:aws:iam::229218735471:role/TFC-Dev"
    session_name = "svc-terraform-cloud-TFC-Dev"
  }
}

module "cloud_health_role_229218735471" {

  source = "../../modules/cross-account-role"
  providers = {
    aws = aws.TFC-Dev-229218735471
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
  alias = "TFC-Dev-588152590930"
  region              = "us-east-1"
  allowed_account_ids = ["588152590930"]
  assume_role {
    role_arn     = "arn:aws:iam::588152590930:role/TFC-Dev"
    session_name = "svc-terraform-cloud-TFC-Dev"
  }
}

module "cloud_health_role_588152590930" {

  source = "../../modules/cross-account-role"
  providers = {
    aws = aws.TFC-Dev-588152590930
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
  alias = "TFC-Dev-017232460287"
  region              = "us-east-1"
  allowed_account_ids = ["017232460287"]
  assume_role {
    role_arn     = "arn:aws:iam::017232460287:role/TFC-Dev"
    session_name = "svc-terraform-cloud-TFC-Dev"
  }
}

module "cloud_health_role_017232460287" {

  source = "../../modules/cross-account-role"
  providers = {
    aws = aws.TFC-Dev-017232460287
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
  alias = "TFC-Dev-199404539977"
  region              = "us-east-1"
  allowed_account_ids = ["199404539977"]
  assume_role {
    role_arn     = "arn:aws:iam::199404539977:role/TFC-Dev"
    session_name = "svc-terraform-cloud-TFC-Dev"
  }
}

module "cloud_health_role_199404539977" {

  source = "../../modules/cross-account-role"
  providers = {
    aws = aws.TFC-Dev-199404539977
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
  alias = "TFC-Dev-041144007849"
  region              = "us-east-1"
  allowed_account_ids = ["041144007849"]
  assume_role {
    role_arn     = "arn:aws:iam::041144007849:role/TFC-Dev"
    session_name = "svc-terraform-cloud-TFC-Dev"
  }
}

module "cloud_health_role_041144007849" {

  source = "../../modules/cross-account-role"
  providers = {
    aws = aws.TFC-Dev-041144007849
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
  alias = "TFC-Dev-344593649500"
  region              = "us-east-1"
  allowed_account_ids = ["344593649500"]
  assume_role {
    role_arn     = "arn:aws:iam::344593649500:role/TFC-Dev"
    session_name = "svc-terraform-cloud-TFC-Dev"
  }
}

module "cloud_health_role_344593649500" {

  source = "../../modules/cross-account-role"
  providers = {
    aws = aws.TFC-Dev-344593649500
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
  alias = "TFC-Dev-626528079077"
  region              = "us-east-1"
  allowed_account_ids = ["626528079077"]
  assume_role {
    role_arn     = "arn:aws:iam::626528079077:role/TFC-Dev"
    session_name = "svc-terraform-cloud-TFC-Dev"
  }
}

module "cloud_health_role_626528079077" {

  source = "../../modules/cross-account-role"
  providers = {
    aws = aws.TFC-Dev-626528079077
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

