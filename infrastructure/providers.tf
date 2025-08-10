
terraform {
  required_version = "~> 1.11"
  required_providers {
    aws = {
      source  = "hashicorp/aws"
      version = "~> 6.7"
    }
  }
  backend "s3" {
    bucket         = "concoursecicd-tf-state-bucket"
    key            = "dev/statefile"
    region         = "us-east-1"
    dynamodb_table = "concoursecicd-terraform-lock"
    encrypt        = true
  }
}


provider "aws" {
  region = var.region
}



