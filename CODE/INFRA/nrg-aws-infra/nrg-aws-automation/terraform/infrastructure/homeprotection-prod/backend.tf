
####################
# Backend Info
####################

terraform {
  backend "remote" {
    hostname     = "app.terraform.io"
    organization = "nrg-digital"

    workspaces {
      name = "infrastructure-homeprotection-prod"
    }  
  }
}
