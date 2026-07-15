provider "aws" {
  region              = local.aws_region

  allowed_account_ids = [local.aws_account_id.nrg_business_oam_prod]
  assume_role {
    role_arn     = "arn:aws:iam::${local.aws_account_id.nrg_business_oam_prod}:role/TFC-Prod"
    session_name = "svc-terraform-cloud-prod"
  }
 default_tags {
    tags = {
      "nrg:CostCenter" = "204255"
      "nrg:CompanyCode" = "2604"
      "nrg:Environment" = "prod"
      "nrg:DataPriority" = "private"
      "nrg:BusinessApp" = "oam"
      "nrg:Component" = "Backend"
    }
  }
}
