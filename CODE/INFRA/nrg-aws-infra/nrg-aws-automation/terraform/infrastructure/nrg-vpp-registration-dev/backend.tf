# TODO: Change the name according to the account name
terraform {
  backend "remote" {
    hostname     = "app.terraform.io"
    organization = "nrg-digital"

    workspaces {
      name = "infrastructure-nrg-vpp-registration-dev"
    }  
  }
}
