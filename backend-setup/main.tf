provider "aws" {
  region = "us-east-1"
}

module "remote_backend" {
  source              = "/home/ec2-user/terraform-secure-webapp/modules/remote_backend"
  bucket_name         = "terraform-state-bucket"
  dynamodb_table_name = "terraform-locks"
  tags = {
    Project     = "secure-webapp"
    Environment = "dev"
  }
}
