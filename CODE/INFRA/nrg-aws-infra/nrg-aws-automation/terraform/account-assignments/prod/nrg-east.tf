module "nrg_east_prelive" {
  source = "../../modules/account-assignment"
  account_id = "093917372856"
  groups_permissions = {
    AWS-SSO-DIGITAL-DEVELOPER-SG: "NRG-Read-Only-Role"
    AWS-SSO-DIGITAL-LEAD-SG: "NRG-Lead-Developer-Role"
    AWS-SSO-NRG-DIGITAL-DEVOPS-SG: "NRG-Read-Only-Role"
    AWS-SSO-NRG-DIGITAL-DEVOPSADMIN-SG: "NRG-Lead-Developer-Role"
    AWS-SSO-NRG-DIGITAL-PLATFORM-SG: "NRG-Lead-Developer-Role"
    AWS-SSO-NRG-DIGITAL-SUPPORT-SG: "NRG-Developer-Role"
    AWS-SSO-NRG-DIGITAL-SUPPORTADMIN-SG: "NRG-Lead-Developer-Role"
    AWS-SSO-NRG-DIGITAL-PLATFORMADMIN-SG: "NRG-Power-User-Role"
    AWS-SSO-EXT-GLOBAL-CLOUDOPS-SG: "NRG-Network-Admin"
  }
}


module "nrg_east_prod" {
  source = "../../modules/account-assignment"
  account_id = "329470834093"
  groups_permissions = {
    AWS-SSO-DIGITAL-DEVELOPER-SG: "AWSReadOnlyAccess"
    AWS-SSO-DIGITAL-LEAD-SG: "NRG-Read-Only-Role"
    AWS-SSO-NRG-DIGITAL-DEVOPS-SG: "NRG-Read-Only-Role"
    AWS-SSO-NRG-DIGITAL-DEVOPSADMIN-SG: "NRG-Read-Only-Role"
    AWS-SSO-NRG-DIGITAL-PLATFORM-SG: "NRG-Read-Only-Role"
    AWS-SSO-GLOBAL-ONCALL-SG: "NRG-OnCall-Role"
    AWS-SSO-NRG-DIGITAL-SUPPORT-SG: "NRG-Read-Only-Role"
    AWS-SSO-NRG-DIGITAL-SUPPORTADMIN-SG: "NRG-Lead-Developer-Role"
    AWS-SSO-NRG-DIGITAL-PLATFORMADMIN-SG: "NRG-Power-User-Role"
    AWS-SSO-EXT-GLOBAL-CLOUDOPS-SG: "NRG-Network-Admin"
  }
}

