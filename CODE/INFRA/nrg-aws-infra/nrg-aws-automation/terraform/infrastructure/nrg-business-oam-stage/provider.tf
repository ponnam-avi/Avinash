provider "aws" {
  region              = local.aws_region

  allowed_account_ids = [local.aws_account_id.nrg_business_oam_stage]
  assume_role {
    role_arn     = "arn:aws:iam::${local.aws_account_id.nrg_business_oam_stage}:role/TFC-Stage"
    session_name = "svc-terraform-cloud-stage"
  }
 default_tags {
    tags = {
      "nrg:CostCenter" = "204255"
      "nrg:CompanyCode" = "2604"
      "nrg:Environment" = "stage"
      "nrg:DataPriority" = "private"
      "nrg:BusinessApp" = "oam"
      "nrg:Component" = "Backend"
    }
  }
}
