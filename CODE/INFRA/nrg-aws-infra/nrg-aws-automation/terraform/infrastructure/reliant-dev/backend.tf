terraform {
  backend "remote" {
    hostname     = "app.terraform.io"
    organization = "nrg-digital"

    workspaces {
    #  name = "reliant-dev-infrastructure"
       name = "infrastructure-reliant-dev"
    }
  }
}
