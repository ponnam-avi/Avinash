module "homeprotection_stage" {
  source = "../../modules/account-assignment"
  account_id = "729259867350"
  groups_permissions = {

    AWS-SSO-DIGITAL-HOMEPROTECTION-TECHLEAD-SG: "NRG-Lead-Developer-Role"
   
  }
}


module "homeprotection_prod" {
  source = "../../modules/account-assignment"
  account_id = "484809419074"
  groups_permissions = {
    AWS-SSO-DIGITAL-HOMEPROTECTION-TECHLEAD-SG: "NRG-Lead-Developer-Role"
  }
}

