terraform {
  required_providers {
    aws = {
      source = "hashicorp/aws"
    }
    databricks = {
      source = "databrickslabs/databricks"
    }
  }
  required_version = ">= 0.13"
}
