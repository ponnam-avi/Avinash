terraform {
  required_providers {
    aws = {
      source = "hashicorp/aws"
      version = "3.69.0"      
    }

    time = {
      source = "hashicorp/time"
    }
  }
  required_version = ">= 0.14"

}