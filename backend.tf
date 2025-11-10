terraform {
  backend "s3" {
    bucket         = "terraform-state-bucket-ahmed-2025"
    key            = "secure-webapp/dev/terraform.tfstate"
    region         = "us-east-1"
    dynamodb_table = "terraform-locks"
    encrypt        = true
  }
}

