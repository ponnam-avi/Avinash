provider "aws" {
  region              = local.aws_region
  allowed_account_ids = [local.aws_account_id.nrg_api_prelive]
  assume_role {
    role_arn     = "arn:aws:iam::${local.aws_account_id.nrg_api_prelive}:role/TFC-PreLive"
    session_name = "svc-terraform-cloud-prelive"
  }
  default_tags {
    tags = {
      "nrg:CostCenter" = "275057"
      "nrg:CompanyCode" = "1315"
      "nrg:Environment" = "PreLive"
      "nrg:DataPriority" = "private"
      "nrg:BusinessApp" = "brokerapi"
      "nrg:Component" = "api"
    }
  }
}
