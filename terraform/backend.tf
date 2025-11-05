terraform {
  backend "s3" {
    bucket = "mymernapp0001"
    key = "terraform.tfstate"
    region = "eu-north-1"
    encrypt = true
  }
}