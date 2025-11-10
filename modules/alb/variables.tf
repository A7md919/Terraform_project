variable "vpc_id" {
  type = string
}

variable "public_subnets" {
  type = list(string)
}

variable "private_subnets" {
  type = list(string)
}

variable "public_sg_id" {
  type = string
}

variable "internal_sg_id" {
  type = string
}

variable "project_name" {
  type = string
}

variable "tags" {
  type = map(string)
}

