provider "aws" {
  region              = local.aws_region
  allowed_account_ids = [local.aws_account_id.nrg_vpp_registration_dev]
  assume_role {
    role_arn     = "arn:aws:iam::${local.aws_account_id.nrg_vpp_registration_dev}:role/TFC-Dev"
    session_name = "svc-terraform-cloud-dev"
  }
  default_tags {
    tags = {
      "nrg:CostCenter" = "241518"
     "nrg:CompanyCode" = "2604"
     "nrg:Environment" = "dev"
     "nrg:DataPriority" = "private"
     "nrg:BusinessApp" = "registrationapi"
     "nrg:Component" = "api"
      }
  }
}

