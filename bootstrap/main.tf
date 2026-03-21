# main.tf - Bootstrap folder

terraform {
  required_version = ">= 1.5.0"
  required_providers {
    aws = {
      source  = "hashicorp/aws"
      version = ">= 5.0.0"
    }
  }
}

# AWS Provider
provider "aws" {
  region = var.aws_region
}

# Include resources from other files
# s3.tf and dynamodb.tf are automatically loaded by Terraform in the same folder
# No need to explicitly "import" them