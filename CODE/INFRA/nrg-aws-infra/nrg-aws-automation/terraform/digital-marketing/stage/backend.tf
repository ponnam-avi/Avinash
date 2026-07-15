terraform {
  backend "remote" {
    hostname     = "app.terraform.io"
    organization = "nrg-digital"

    workspaces {
      name = "nrg-digital-marketing-stage"
    }
  }
}

