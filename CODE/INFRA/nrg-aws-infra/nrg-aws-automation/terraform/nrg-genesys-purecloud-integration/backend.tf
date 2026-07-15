terraform {
  backend "remote" {
    hostname     = "app.terraform.io"
    organization = "nrg-digital"

    workspaces {
      name = "nrg-genesys-purecloud-integration"
    }
  }
}
