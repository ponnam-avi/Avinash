terraform {
  backend "remote" {
    hostname     = "app.terraform.io"
    organization = "nrg-digital"

    workspaces {
      name = "infrastructure-nrg-shared-tooling-prod"
    }  
  }
}
