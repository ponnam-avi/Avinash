####################
# This defines the terraform backend workspace associated with Hawkeye Prod account
####################
terraform {
  backend "remote" {
    hostname     = "app.terraform.io"
    organization = "nrg-digital"

    workspaces {
      name = "hawkeye-prod"
    }
  }
}