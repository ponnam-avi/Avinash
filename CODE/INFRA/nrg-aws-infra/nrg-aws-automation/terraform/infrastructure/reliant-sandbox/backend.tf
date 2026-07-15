terraform {
  backend "remote" {
    hostname     = "app.terraform.io"
    organization = "nrg-digital"

    workspaces {
      name = "reliant-sandbox-infrastructure"
    }
  }
}
