# Block One will outline the provider
terraform {
  required_providers {
    aws = {
        source = "hashicorp/aws"
        version = "~> 6.0"
    }
  }
}
# Block Two will outline the settings for the provider
provider "aws" {
    region = "eu-west-2"
    default_tags {
      tags = {
      Project = var.project
      Environment = var.environment
      Owner = "mohamed"
      ManagedBy = "terraform"
      Repo = "space-cadet-1/aws-foundation"
      }
    }
}