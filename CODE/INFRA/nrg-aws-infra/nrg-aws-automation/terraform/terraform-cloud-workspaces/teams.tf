resource "tfe_team" "nrg_terraform_teams" {
  for_each = toset(local.terraform_teams)

  name         = each.key
  organization = local.terraform_organization
}