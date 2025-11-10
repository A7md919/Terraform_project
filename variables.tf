variable "aws_region" {
  type    = string
  default = "us-east-1"
}

variable "key_name" {
  type = string
}

variable "public_key_path" {
  type = string
}

variable "project_name" {
  type    = string
  default = "secure-webapp"
}

variable "instance_type" {
  type    = string
  default = "t3.micro"
}

variable "tags" {
  type = map(string)
  default = {
    Environment = "dev"
  }
}

