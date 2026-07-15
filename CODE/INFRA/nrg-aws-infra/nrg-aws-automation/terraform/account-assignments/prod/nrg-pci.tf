module "nrg_pci_dev" {
  source = "../../modules/account-assignment"
  account_id = "132995725112"
  groups_permissions = {
    AWS-SSO-DIGITAL-LEAD-SG: "NRG-Power-User-Role"
    AWS-SSO-NRG-DIGITAL-PLATFORM-SG: "NRG-Power-User-Role"
  }
}


module "nrg_pci_stage" {
  source = "../../modules/account-assignment"
  account_id = "014981965549"
  groups_permissions = {
    AWS-SSO-DIGITAL-LEAD-SG: "NRG-Lead-Developer-Role"
    AWS-SSO-NRG-DIGITAL-PLATFORM-SG: "NRG-Power-User-Role"
  }
}

module "nrg_pci_prelive" {
  source = "../../modules/account-assignment"
  account_id = "273221498527"
  groups_permissions = {
    AWS-SSO-DIGITAL-LEAD-SG: "NRG-Lead-Developer-Role"
    AWS-SSO-NRG-DIGITAL-PLATFORM-SG: "NRG-Lead-Developer-Role"
  }
}


module "nrg_pci_prod" {
  source = "../../modules/account-assignment"
  account_id = "523045131764"
  groups_permissions = {
    AWS-SSO-DIGITAL-LEAD-SG: "NRG-Read-Only-Role"
    AWS-SSO-NRG-DIGITAL-PLATFORM-SG: "NRG-Read-Only-Role"
  }
}


