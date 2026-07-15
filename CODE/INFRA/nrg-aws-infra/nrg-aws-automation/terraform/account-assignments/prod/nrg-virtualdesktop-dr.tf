module "nrg-virtualdesktop-dr" {
  source = "../../modules/account-assignment"
  account_id = "787205648225"
  groups_permissions = {
    AWS-SSO-GLOBAL-INFRA-SVRADMIN-SG: "EC2FullAccess"
  }
}