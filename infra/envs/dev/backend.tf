terraform {
  backend "s3" {
    bucket = "750811792583-tfstate-euw2"
    key = "foundation/dev/terraform.tfstate"
    region = "eu-west-2"
    use_lockfile = true
    encrypt = true
    
  }
}