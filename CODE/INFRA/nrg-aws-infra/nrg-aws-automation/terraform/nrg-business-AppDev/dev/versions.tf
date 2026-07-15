terraform {
  required_providers {
    aws = {
      source = "hashicorp/aws"
      version = ">= 5.56.1"
    }
    time = {
      source = "hashicorp/time"
      version = "~> 0.9"
    }
    archive = {
      source = "hashicorp/archive"
      version = "~> 2.2"
    }
  }
  required_version = ">= 0.14"
}