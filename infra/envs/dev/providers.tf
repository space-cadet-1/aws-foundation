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
  
}